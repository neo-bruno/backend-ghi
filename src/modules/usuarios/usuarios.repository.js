const { pool } = require("../../config/database");

const obtenerRolesActivos = async (cliente, codigos) => {
	const resultado = await cliente.query(
		`
		SELECT
			rol_id,
			codigo,
			nombre
		FROM comun.rol
		WHERE codigo = ANY($1::varchar[])
		  AND activo = TRUE
		ORDER BY rol_id
		`,
		[codigos],
	);

	return resultado.rows;
};
const buscarPorUsername = async (cliente, username, usuarioId = null) => {
	const resultado = await cliente.query(
		`
		SELECT usuario_id
		FROM comun.usuario
		WHERE LOWER(username) = LOWER($1)
		  AND ($2::integer IS NULL OR usuario_id <> $2)
		LIMIT 1
		`,
		[username, usuarioId],
	);

	return resultado.rows[0] || null;
};
const crearPersona = async (cliente, datos) => {
	const resultado = await cliente.query(
		`
		INSERT INTO comun.persona (
			nombres,
			apellidos
		)
		VALUES ($1, $2)
		RETURNING persona_id
		`,
		[datos.nombres, datos.apellidos],
	);

	return resultado.rows[0];
};
const crearUsuario = async (cliente, datos) => {
	const resultado = await cliente.query(
		`
		INSERT INTO comun.usuario (
			persona_id,
			username,
			password,
			activo
		)
		VALUES ($1, $2, $3, TRUE)
		RETURNING
			usuario_id,
			persona_id,
			username,
			activo
		`,
		[datos.persona_id, datos.username, datos.password],
	);

	return resultado.rows[0];
};
const asignarRol = async (cliente, usuarioId, rolId) => {
	const resultado = await cliente.query(
		`
		INSERT INTO comun.usuario_rol (
			usuario_id,
			rol_id
		)
		VALUES ($1, $2)
		RETURNING usuario_rol_id
		`,
		[usuarioId, rolId],
	);

	return resultado.rows[0];
};

const listarUsuarios = async () => {
	const resultado = await pool.query(
		`
		SELECT
			u.usuario_id,
			u.persona_id,
			u.username,
			u.activo,
			u.created_at,
			p.nombres,
			p.apellidos,
			COALESCE(
				JSON_AGG(
					JSON_BUILD_OBJECT(
						'rol_id', r.rol_id,
						'codigo', r.codigo,
						'nombre', r.nombre
					)
				) FILTER (WHERE r.rol_id IS NOT NULL),
				'[]'::json
			) AS roles
		FROM comun.usuario u
		INNER JOIN comun.persona p
			ON p.persona_id = u.persona_id
		LEFT JOIN comun.usuario_rol ur
			ON ur.usuario_id = u.usuario_id
		LEFT JOIN comun.rol r
			ON r.rol_id = ur.rol_id
		GROUP BY
			u.usuario_id,
			u.persona_id,
			u.username,
			u.activo,
			u.created_at,
			p.nombres,
			p.apellidos
		ORDER BY u.usuario_id
		`,
	);

	return resultado.rows;
};

const buscarRolesPorIds = async (cliente, rolIds) => {
	const resultado = await cliente.query(
		`
		SELECT rol_id, codigo, nombre
		FROM comun.rol
		WHERE rol_id = ANY($1::integer[])
		  AND activo = TRUE
		ORDER BY rol_id
		`,
		[rolIds],
	);

	return resultado.rows;
};
const buscarUsuarioPorId = async (cliente, usuarioId) => {
	const resultado = await cliente.query(
		`
		SELECT
			u.usuario_id,
			u.persona_id,
			u.username,
			u.activo,
			p.nombres,
			p.apellidos
		FROM comun.usuario u
		INNER JOIN comun.persona p
			ON p.persona_id = u.persona_id
		WHERE u.usuario_id = $1
		LIMIT 1
		`,
		[usuarioId],
	);

	return resultado.rows[0] || null;
};
const editarPersona = async (cliente, personaId, datos) => {
	const resultado = await cliente.query(
		`
		UPDATE comun.persona
		SET
			nombres = $1,
			apellidos = $2
		WHERE persona_id = $3
		RETURNING persona_id
		`,
		[datos.nombres, datos.apellidos, personaId],
	);

	return resultado.rows[0] || null;
};
const editarUsuario = async (cliente, usuarioId, username) => {
	const resultado = await cliente.query(
		`
		UPDATE comun.usuario
		SET
			username = $1,
			updated_at = NOW()
		WHERE usuario_id = $2
		RETURNING
			usuario_id,
			persona_id,
			username,
			activo
		`,
		[username, usuarioId],
	);

	return resultado.rows[0] || null;
};
const cambiarEstadoUsuario = async (cliente, usuarioId, activo) => {
	const resultado = await cliente.query(
		`
		UPDATE comun.usuario
		SET
			activo = $1,
			updated_at = NOW()
		WHERE usuario_id = $2
		RETURNING
			usuario_id,
			persona_id,
			username,
			activo
		`,
		[activo, usuarioId],
	);

	return resultado.rows[0] || null;
};
const retirarRol = async (cliente, usuarioId, rolId) => {
	const resultado = await cliente.query(
		`
		DELETE FROM comun.usuario_rol
		WHERE usuario_id = $1
		  AND rol_id = $2
		RETURNING usuario_rol_id
		`,
		[usuarioId, rolId],
	);

	return resultado.rows[0] || null;
};
const contarAdministradoresActivos = async (cliente, excluirUsuarioId) => {
	const resultado = await cliente.query(
		`
		SELECT COUNT(DISTINCT u.usuario_id)::integer AS total
		FROM comun.usuario u
		INNER JOIN comun.usuario_rol ur
			ON ur.usuario_id = u.usuario_id
		INNER JOIN comun.rol r
			ON r.rol_id = ur.rol_id
		WHERE u.activo = TRUE
		  AND r.activo = TRUE
		  AND r.codigo = 'ADMINISTRADOR'
		  AND u.usuario_id <> $1
		`,
		[excluirUsuarioId],
	);

	return resultado.rows[0].total;
};
const tieneRolAdministrador = async (cliente, usuarioId) => {
	const resultado = await cliente.query(
		`
		SELECT EXISTS (
			SELECT 1
			FROM comun.usuario_rol ur
			INNER JOIN comun.rol r
				ON r.rol_id = ur.rol_id
			WHERE ur.usuario_id = $1
			  AND r.codigo = 'ADMINISTRADOR'
			  AND r.activo = TRUE
		) AS tiene_rol
		`,
		[usuarioId],
	);

	return resultado.rows[0].tiene_rol;
};
const buscarAsignacionRol = async (cliente, usuarioId, rolId) => {
	const resultado = await cliente.query(
		`
		SELECT r.codigo
		FROM comun.usuario_rol ur
		INNER JOIN comun.rol r
			ON r.rol_id = ur.rol_id
		WHERE ur.usuario_id = $1
		  AND ur.rol_id = $2
		LIMIT 1
		`,
		[usuarioId, rolId],
	);

	return resultado.rows[0] || null;
};

module.exports = {
	obtenerRolesActivos,
	buscarRolesPorIds,
	buscarPorUsername,
	buscarUsuarioPorId,
	crearPersona,
	crearUsuario,
	editarPersona,
	editarUsuario,
	cambiarEstadoUsuario,
	asignarRol,
	retirarRol,
	listarUsuarios,
	contarAdministradoresActivos,
	tieneRolAdministrador,
	buscarAsignacionRol,
};

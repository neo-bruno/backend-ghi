const { pool } = require("../../config/database");

// ==========================================
// CONSULTAR ROLES
// ==========================================

const listarRoles = async () => {
	const resultado = await pool.query(`
		SELECT
			r.rol_id,
			r.codigo,
			r.nombre,
			r.descripcion,
			r.activo,
			COUNT(DISTINCT rp.permiso_id)::INTEGER AS total_permisos
		FROM comun.rol r
		LEFT JOIN comun.rol_permiso rp ON rp.rol_id = r.rol_id
		GROUP BY r.rol_id, r.codigo, r.nombre, r.descripcion, r.activo
		ORDER BY r.rol_id
	`);
	return resultado.rows;
};

// ==========================================
// BUSCAR ROL POR ID / CÓDIGO
// ==========================================

const buscarRolPorId = async (cliente, rolId) => {
	const resultado = await cliente.query(
		`
		SELECT rol_id, codigo, nombre, descripcion, activo
		FROM comun.rol
		WHERE rol_id = $1
		LIMIT 1
	`,
		[rolId],
	);
	return resultado.rows[0] || null;
};

const buscarRolPorCodigo = async (cliente, codigo) => {
	const resultado = await cliente.query(
		`
		SELECT rol_id, codigo, nombre, activo
		FROM comun.rol
		WHERE codigo = $1
		LIMIT 1
	`,
		[codigo],
	);
	return resultado.rows[0] || null;
};

// ==========================================
// CREAR / EDITAR / CAMBIAR ESTADO DE ROL
// ==========================================

const crearRol = async (cliente, datos) => {
	const resultado = await cliente.query(
		`
		INSERT INTO comun.rol (codigo, nombre, descripcion, activo)
		VALUES ($1, $2, $3, TRUE)
		RETURNING rol_id, codigo, nombre, descripcion, activo
	`,
		[datos.codigo, datos.nombre, datos.descripcion],
	);
	return resultado.rows[0];
};

const editarRol = async (cliente, rolId, datos) => {
	const resultado = await cliente.query(
		`
		UPDATE comun.rol
		SET nombre = $2, descripcion = $3
		WHERE rol_id = $1
		RETURNING rol_id, codigo, nombre, descripcion, activo
	`,
		[rolId, datos.nombre, datos.descripcion],
	);
	return resultado.rows[0] || null;
};

const cambiarEstadoRol = async (cliente, rolId, activo) => {
	const resultado = await cliente.query(
		`
		UPDATE comun.rol
		SET activo = $2
		WHERE rol_id = $1
		RETURNING rol_id, codigo, nombre, activo
	`,
		[rolId, activo],
	);
	return resultado.rows[0] || null;
};

// ==========================================
// CATÁLOGO COMPLETO DE PERMISOS
// ==========================================

const listarPermisos = async () => {
	const resultado = await pool.query(`
		SELECT permiso_id, codigo, nombre, modulo, descripcion, estado
		FROM comun.permiso
		ORDER BY modulo, codigo
	`);
	return resultado.rows;
};

const buscarPermisoPorCodigo = async (cliente, codigo) => {
	const resultado = await cliente.query(
		`
		SELECT permiso_id, codigo, nombre, modulo, descripcion, estado
		FROM comun.permiso
		WHERE codigo = $1
		LIMIT 1
	`,
		[codigo],
	);
	return resultado.rows[0] || null;
};

const buscarPermisoPorId = async (cliente, permisoId) => {
	const resultado = await cliente.query(
		`
		SELECT permiso_id, codigo, nombre, modulo, descripcion, estado
		FROM comun.permiso
		WHERE permiso_id = $1
		LIMIT 1
	`,
		[permisoId],
	);
	return resultado.rows[0] || null;
};

// ==========================================
// CREAR / EDITAR / CAMBIAR ESTADO PERMISO
// ==========================================

const crearPermiso = async (cliente, datos) => {
	const resultado = await cliente.query(
		`
		INSERT INTO comun.permiso (
			codigo, nombre, modulo, descripcion, estado
		)
		VALUES ($1, $2, $3, $4, 'ACTIVO')
		RETURNING permiso_id, codigo, nombre, modulo, descripcion, estado
	`,
		[datos.codigo, datos.nombre, datos.modulo, datos.descripcion],
	);
	return resultado.rows[0];
};

const editarPermiso = async (cliente, permisoId, datos) => {
	const resultado = await cliente.query(
		`
		UPDATE comun.permiso
		SET nombre = $2,
		    modulo = $3,
		    descripcion = $4,
		    updated_at = NOW()
		WHERE permiso_id = $1
		RETURNING permiso_id, codigo, nombre, modulo, descripcion, estado
	`,
		[permisoId, datos.nombre, datos.modulo, datos.descripcion],
	);
	return resultado.rows[0] || null;
};

const cambiarEstadoPermiso = async (cliente, permisoId, estado) => {
	const resultado = await cliente.query(
		`
		UPDATE comun.permiso
		SET estado = $2,
		    updated_at = NOW()
		WHERE permiso_id = $1
		RETURNING permiso_id, codigo, nombre, modulo, descripcion, estado
	`,
		[permisoId, estado],
	);
	return resultado.rows[0] || null;
};

// ==========================================
// ASIGNACIÓN DE PERMISOS
// ==========================================

const buscarPermisosPorIds = async (cliente, permisoIds) => {
	const resultado = await cliente.query(
		`
		SELECT permiso_id, codigo, nombre, modulo
		FROM comun.permiso
		WHERE permiso_id = ANY($1::INTEGER[])
		  AND estado = 'ACTIVO'
		ORDER BY permiso_id
	`,
		[permisoIds],
	);
	return resultado.rows;
};

const asignarPermiso = async (cliente, rolId, permisoId) => {
	const resultado = await cliente.query(
		`
		INSERT INTO comun.rol_permiso (rol_id, permiso_id)
		VALUES ($1, $2)
		ON CONFLICT (rol_id, permiso_id) DO NOTHING
		RETURNING rol_permiso_id
	`,
		[rolId, permisoId],
	);
	return resultado.rows[0] || null;
};

const retirarPermiso = async (cliente, rolId, permisoId) => {
	const resultado = await cliente.query(
		`
		DELETE FROM comun.rol_permiso
		WHERE rol_id = $1 AND permiso_id = $2
		RETURNING rol_permiso_id
	`,
		[rolId, permisoId],
	);
	return resultado.rows[0] || null;
};

const listarPermisosPorRol = async (rolId) => {
	const resultado = await pool.query(
		`
		SELECT
			p.permiso_id,
			p.codigo,
			p.nombre,
			p.modulo,
			p.descripcion,
			p.estado
		FROM comun.rol_permiso rp
		INNER JOIN comun.permiso p ON p.permiso_id = rp.permiso_id
		WHERE rp.rol_id = $1
		ORDER BY p.modulo, p.codigo
	`,
		[rolId],
	);
	return resultado.rows;
};

module.exports = {
	listarRoles,
	buscarRolPorId,
	buscarRolPorCodigo,
	crearRol,
	editarRol,
	cambiarEstadoRol,
	listarPermisos,
	buscarPermisoPorCodigo,
	buscarPermisoPorId,
	crearPermiso,
	editarPermiso,
	cambiarEstadoPermiso,
	buscarPermisosPorIds,
	asignarPermiso,
	retirarPermiso,
	listarPermisosPorRol,
};

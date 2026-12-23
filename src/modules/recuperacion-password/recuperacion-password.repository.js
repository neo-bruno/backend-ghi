const { pool } = require("../../config/database");

// Buscar usuario mediante el correo registrado en comun.persona.
const buscarUsuarioPorCorreo = async (correo, cliente = pool) => {
	const consulta = await cliente.query(
		`
        SELECT
            u.usuario_id,
            u.persona_id,
            u.username,
            u.activo,
            p.email
        FROM comun.usuario u
        INNER JOIN comun.persona p
            ON p.persona_id = u.persona_id
        WHERE LOWER(TRIM(p.email)) = LOWER(TRIM($1))
          AND u.activo = TRUE
        LIMIT 1
        `,
		[correo],
	);

	return consulta.rows[0] || null;
};

// Revocar solicitudes de recuperación anteriores que sigan vigentes.
const revocarRecuperacionesAnteriores = async (usuarioId, cliente = pool) => {
	await cliente.query(
		`
        UPDATE comun.recuperacion_password
        SET revocado_en = NOW()
        WHERE usuario_id = $1
          AND utilizado_en IS NULL
          AND revocado_en IS NULL
        `,
		[usuarioId],
	);
};

// Registrar una nueva solicitud de recuperación.
const crearRecuperacion = async (
	usuarioId,
	tokenHash,
	fechaExpiracion,
	cliente = pool,
) => {
	const consulta = await cliente.query(
		`
        INSERT INTO comun.recuperacion_password (
            usuario_id,
            token_hash,
            fecha_expiracion
        )
        VALUES ($1, $2, $3)
        RETURNING
            recuperacion_password_id,
            usuario_id,
            fecha_expiracion
        `,
		[usuarioId, tokenHash, fechaExpiracion],
	);

	return consulta.rows[0];
};

// Buscar una recuperación mediante el hash del token.
const buscarRecuperacionPorToken = async (tokenHash, cliente = pool) => {
	const consulta = await cliente.query(
		`
        SELECT
            rp.recuperacion_password_id,
            rp.usuario_id,
            rp.fecha_expiracion,
            rp.utilizado_en,
            rp.revocado_en,
            u.activo
        FROM comun.recuperacion_password rp
        INNER JOIN comun.usuario u
            ON u.usuario_id = rp.usuario_id
        WHERE rp.token_hash = $1
          AND rp.fecha_expiracion > NOW()
          AND rp.utilizado_en IS NULL
          AND rp.revocado_en IS NULL
          AND u.activo = TRUE
        LIMIT 1
          FOR UPDATE
        `,
		[tokenHash],
	);

	return consulta.rows[0] || null;
};

// Actualizar la contraseña del usuario.
const actualizarPassword = async (usuarioId, passwordHash, cliente = pool) => {
	const consulta = await cliente.query(
		`
        UPDATE comun.usuario
        SET password = $1,
            updated_at = NOW()
        WHERE usuario_id = $2
          AND activo = TRUE
        RETURNING usuario_id
        `,
		[passwordHash, usuarioId],
	);

	return consulta.rows[0] || null;
};

// Marcar el token como utilizado.
const marcarRecuperacionUtilizada = async (recuperacionId, cliente = pool) => {
	await cliente.query(
		`
        UPDATE comun.recuperacion_password
        SET utilizado_en = NOW()
        WHERE recuperacion_password_id = $1
          AND utilizado_en IS NULL
          AND revocado_en IS NULL
        `,
		[recuperacionId],
	);
};

// Revocar las sesiones activas del usuario.
const revocarSesionesUsuario = async (usuarioId, cliente = pool) => {
	await cliente.query(
		`
        UPDATE comun.sesion_usuario
        SET revocado_en = NOW()
        WHERE usuario_id = $1
          AND revocado_en IS NULL
        `,
		[usuarioId],
	);
};

module.exports = {
	buscarUsuarioPorCorreo,
	revocarRecuperacionesAnteriores,
	crearRecuperacion,
	buscarRecuperacionPorToken,
	actualizarPassword,
	marcarRecuperacionUtilizada,
	revocarSesionesUsuario,
};

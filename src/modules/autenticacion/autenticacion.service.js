const crypto = require("crypto");
const bcrypt = require("bcrypt");
const { pool } = require("../../config/database");

const DURACION_SESION_HORAS = Number(process.env.SESSION_DURATION_HOURS || 8);

const iniciarSesion = async ({ username, password, dispositivo }) => {
	const cliente = await pool.connect();

	try {
		// 1. Buscar al usuario activo.
		const resultado = await cliente.query(
			`
            SELECT
                usuario_id,
                persona_id,
                username,
                password,
                activo
            FROM comun.usuario
            WHERE username = $1
              AND activo = TRUE
            LIMIT 1
        `,
			[username],
		);

		if (resultado.rowCount === 0) {
			const error = new Error("Usuario o contraseña incorrectos");
			error.status = 401;
			throw error;
		}

		const usuario = resultado.rows[0];

		// 2. Verificar la contraseña.
		if (!usuario.password) {
			const error = new Error("Usuario o contraseña incorrectos");
			error.status = 401;
			throw error;
		}

		const passwordValido = await bcrypt.compare(password, usuario.password);

		if (!passwordValido) {
			const error = new Error("Usuario o contraseña incorrectos");
			error.status = 401;
			throw error;
		}

		// 3. Generar un token seguro.
		const token = crypto.randomBytes(32).toString("hex");

		// 4. Calcular el hash del token.
		const tokenHash = crypto.createHash("sha256").update(token).digest("hex");

		// 5. Calcular la expiración.
		const fechaExpiracion = new Date(
			Date.now() + DURACION_SESION_HORAS * 60 * 60 * 1000,
		);

		// 6. Iniciar transacción.
		await cliente.query("BEGIN");

		// 7. Revocar las sesiones anteriores.
		await cliente.query(
			`
        UPDATE comun.sesion_usuario
        SET
            revocado_en = NOW(),
            motivo_revocacion = 'Nuevo inicio de sesión'
        WHERE usuario_id = $1
          AND revocado_en IS NULL
      `,
			[usuario.usuario_id],
		);

		// 3. Obtener los roles activos del usuario.
		const resultadoRoles = await cliente.query(
			`
    SELECT
        r.rol_id,
        r.codigo,
        r.nombre
    FROM comun.usuario_rol ur
    INNER JOIN comun.rol r
        ON r.rol_id = ur.rol_id
    WHERE ur.usuario_id = $1
      AND r.activo = TRUE
    ORDER BY r.rol_id
    `,
			[usuario.usuario_id],
		);

		const roles = resultadoRoles.rows.map((rol) => rol.codigo);

		if (roles.length === 0) {
			const error = new Error("El usuario no tiene roles asignados");
			error.status = 403;
			throw error;
		}

		// 8. Registrar la nueva sesión.
		const sesion = await cliente.query(
			`
            INSERT INTO comun.sesion_usuario (
                usuario_id,
                token_hash,
                dispositivo,
                fecha_expiracion
            )
            VALUES ($1, $2, $3, $4)
            RETURNING sesion_id
        `,
			[usuario.usuario_id, tokenHash, dispositivo || null, fechaExpiracion],
		);

		// 9. Confirmar transacción.
		await cliente.query("COMMIT");

		// 10. Devolver información al controlador.
		return {
			usuario: {
				usuario_id: usuario.usuario_id,
				persona_id: usuario.persona_id,
				username: usuario.username,
				roles,
			},
			sesion_id: sesion.rows[0].sesion_id,
			token,
			fecha_expiracion: fechaExpiracion,
		};
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

module.exports = {
	iniciarSesion,
};

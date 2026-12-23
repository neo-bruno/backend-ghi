const crypto = require("crypto");
const { pool } = require("../config/database");

const autenticar = async (req, res, next) => {
	try {
		const authorization = req.headers.authorization;

		if (!authorization || !authorization.startsWith("Bearer ")) {
			return res.status(401).json({
				success: false,
				message: "No se proporcionó un token de autenticación",
			});
		}

		const token = authorization.substring(7).trim();

		if (!token) {
			return res.status(401).json({
				success: false,
				message: "Token de autenticación inválido",
			});
		}

		const tokenHash = crypto.createHash("sha256").update(token).digest("hex");

		const consulta = await pool.query(
			`
        SELECT
            u.usuario_id,
            u.persona_id,
            u.username,
            u.activo,
            s.sesion_id
        FROM comun.sesion_usuario s
        INNER JOIN comun.usuario u
            ON u.usuario_id = s.usuario_id
        WHERE s.token_hash = $1
          AND s.fecha_expiracion > NOW()
          AND s.revocado_en IS NULL
          AND u.activo = TRUE
        LIMIT 1
      `,
			[tokenHash],
		);

		if (consulta.rowCount === 0) {
			return res.status(401).json({
				success: false,
				message: "La sesión no es válida o ha expirado",
			});
		}

		const usuario = consulta.rows[0];

		req.usuario = {
			usuario_id: usuario.usuario_id,
			persona_id: usuario.persona_id,
			username: usuario.username,
			sesion_id: usuario.sesion_id,
		};

		next();
	} catch (error) {
		next(error);
	}
};

module.exports = autenticar;

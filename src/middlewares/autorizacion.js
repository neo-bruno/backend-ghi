const { pool } = require("../config/database");

const autorizar = (codigoPermiso) => {
	return async (req, res, next) => {
		try {
			// Comprobar que el usuario esté autenticado.
			if (!req.usuario || !req.usuario.usuario_id) {
				return res.status(401).json({
					success: false,
					message: "Se requiere autenticación",
				});
			}

			// Comprobar que se haya indicado un permiso.
			if (!codigoPermiso) {
				return res.status(500).json({
					success: false,
					message: "No se configuró el permiso de acceso",
				});
			}

			const consulta = await pool.query(
				`
                SELECT 1
                FROM comun.usuario_rol ur
                INNER JOIN comun.rol r
                    ON r.rol_id = ur.rol_id
                INNER JOIN comun.rol_permiso rp
                    ON rp.rol_id = r.rol_id
                INNER JOIN comun.permiso p
                    ON p.permiso_id = rp.permiso_id
                WHERE ur.usuario_id = $1
                  AND p.codigo = $2
                  AND r.activo = TRUE
                  AND p.estado = 'ACTIVO'
                LIMIT 1
            `,
				[req.usuario.usuario_id, codigoPermiso],
			);
      console.log("USUARIO AUTENTICADO:", req.usuario);
      console.log("PERMISO SOLICITADO:", codigoPermiso);
      console.log("RESULTADO AUTORIZACIÓN:", consulta.rows);

			if (consulta.rowCount === 0) {
				return res.status(403).json({
					success: false,
					message: "No tienes autorización para realizar esta operación",
				});
			}

			next();
		} catch (error) {
			next(error);
		}
	};
};

module.exports = autorizar;

const { pool } = require("../../../config/database");

const listarMetodosPago = async () => {
	const query = `
        SELECT
            metodo_pago_id,
            codigo,
            nombre,
            requiere_referencia
        FROM recepcion.metodo_pago
        WHERE estado = 'ACTIVO'
          AND codigo IN ('EFECTIVO', 'QR')
        ORDER BY metodo_pago_id;
    `;

	const { rows } = await pool.query(query);

	return rows;
};

module.exports = {
	listarMetodosPago,
};

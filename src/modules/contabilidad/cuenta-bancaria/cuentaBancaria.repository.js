const { pool } = require("../../../config/database");

// ============================================================
// REPOSITORY: CUENTAS BANCARIAS
// GHI - Gestión Hotelera Itzel
// ============================================================

const listarCuentasBancarias = async () => {
	const query = `
		SELECT
			cb.cuenta_bancaria_id,
			cb.cuenta_tesoreria_id,
			cb.banco,
			cb.numero_cuenta,
			cb.titular,
			cb.tipo_cuenta,
			cb.moneda,
			cb.activo AS cuenta_activa,
			ct.nombre AS cuenta_tesoreria,
			ct.tipo AS tipo_tesoreria
		FROM contabilidad.cuenta_bancaria cb
		INNER JOIN contabilidad.cuenta_tesoreria ct
			ON ct.cuenta_tesoreria_id = cb.cuenta_tesoreria_id
		WHERE cb.activo = TRUE
			AND ct.activo = TRUE
			AND ct.tipo = 'BANCO'
			AND cb.moneda = 'BOB'
		ORDER BY cb.banco ASC, cb.numero_cuenta ASC
	`;

	const { rows } = await pool.query(query);

	return rows;
};

module.exports = {
	listarCuentasBancarias,
};

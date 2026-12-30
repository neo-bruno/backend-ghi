const cuentaBancariaRepository = require("./cuentaBancaria.repository");

// ============================================================
// SERVICE: CUENTAS BANCARIAS
// ============================================================

const listarCuentasBancarias = async () => {
	return await cuentaBancariaRepository.listarCuentasBancarias();
};

module.exports = {
	listarCuentasBancarias,
};

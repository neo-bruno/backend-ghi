const cuentaBancariaService = require("./cuentaBancaria.service");

// ============================================================
// CONTROLLER: CUENTAS BANCARIAS
// ============================================================

const listarCuentasBancarias = async (req, res) => {
	try {
		const cuentas = await cuentaBancariaService.listarCuentasBancarias();

		return res.status(200).json({
			exito: true,
			data: cuentas,
		});
	} catch (error) {
		console.error("Error al consultar cuentas bancarias:", error);

		return res.status(500).json({
			exito: false,
			mensaje: "No fue posible consultar las cuentas bancarias.",
		});
	}
};

module.exports = {
	listarCuentasBancarias,
};

const metodoPagoService = require("./metodoPago.service");

const listarMetodosPago = async (req, res, next) => {
	try {
		const metodos = await metodoPagoService.listarMetodosPago();

		return res.status(200).json({
			success: true,
			data: metodos,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarMetodosPago,
};

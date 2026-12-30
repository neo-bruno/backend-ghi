const metodoPagoRepository = require("./metodoPago.repository");

const listarMetodosPago = async () => {
	return await metodoPagoRepository.listarMetodosPago();
};

module.exports = {
	listarMetodosPago,
};

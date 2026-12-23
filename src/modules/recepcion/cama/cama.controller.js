const service = require("./cama.service");

const listarCamas = async (req, res, next) => {
	try {
		const data = await service.listarCamas();

		res.status(200).json({
			success: true,
			message: "Camas consultadas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const crearCama = async (req, res, next) => {
	try {
		const data = await service.crearCama(req.body);

		res.status(201).json({
			success: true,
			message: "Cama registrada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const editarCama = async (req, res, next) => {
	try {
		const data = await service.editarCama(req.params.camaId, req.body);

		res.status(200).json({
			success: true,
			message: "Cama actualizada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const cambiarEstadoCama = async (req, res, next) => {
	try {
		const data = await service.cambiarEstadoCama(
			req.params.camaId,
			req.body.estado,
		);

		res.status(200).json({
			success: true,
			message: "Estado de la cama actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarCamas,
	crearCama,
	editarCama,
	cambiarEstadoCama,
};

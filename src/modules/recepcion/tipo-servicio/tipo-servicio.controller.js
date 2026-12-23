const service = require("./tipo-servicio.service");

const listarTiposServicio = async (req, res, next) => {
	try {
		const data = await service.listarTiposServicio();

		res.status(200).json({
			success: true,
			message: "Tipos de servicio consultados correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const crearTipoServicio = async (req, res, next) => {
	try {
		const data = await service.crearTipoServicio(req.body);

		res.status(201).json({
			success: true,
			message: "Tipo de servicio registrado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const editarTipoServicio = async (req, res, next) => {
	try {
		const data = await service.editarTipoServicio(
			req.params.tipoServicioId,
			req.body,
		);

		res.status(200).json({
			success: true,
			message: "Tipo de servicio actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const cambiarEstadoTipoServicio = async (req, res, next) => {
	try {
		const data = await service.cambiarEstadoTipoServicio(
			req.params.tipoServicioId,
			req.body.estado,
		);

		res.status(200).json({
			success: true,
			message: "Estado del tipo de servicio actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarTiposServicio,
	crearTipoServicio,
	editarTipoServicio,
	cambiarEstadoTipoServicio,
};

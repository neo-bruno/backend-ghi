const service = require("./reservas.service");

const consultarDisponibilidad = async (req, res, next) => {
	try {
		const data = await service.consultarDisponibilidad(req.query);

		res.status(200).json({
			success: true,
			message: "Disponibilidad de habitaciones consultada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const registrarReserva = async (req, res, next) => {
	try {
		// El middleware de autenticación debe proporcionar el usuario autenticado.
		const usuarioId =
			req.usuario?.usuario_id ?? req.user?.usuario_id ?? req.usuario_id;

		if (!usuarioId) {
			const error = new Error("No se pudo identificar al usuario autenticado.");
			error.status = 401;
			throw error;
		}

		const data = await service.registrarReserva(req.body, usuarioId);

		res.status(201).json({
			success: true,
			message: "Reserva registrada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const listarReservas = async (req, res, next) => {
	try {
		const data = await service.listarReservas(req.query);

		res.status(200).json({
			success: true,
			message: "Reservas consultadas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const obtenerReservaPorId = async (req, res, next) => {
	try {
		const { reservaId } = req.params;

		const data = await service.obtenerReservaPorId(reservaId);

		res.status(200).json({
			success: true,
			message: "Reserva consultada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	consultarDisponibilidad,
	registrarReserva,
	listarReservas,
	obtenerReservaPorId,
};

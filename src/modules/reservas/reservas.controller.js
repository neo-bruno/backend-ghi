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

const modificarPeriodoReserva = async (req, res, next) => {
	try {
		const { reservaId } = req.params;

		const data = await service.modificarPeriodoReserva(reservaId, req.body);

		res.status(200).json({
			success: true,
			message: "Período de hospedaje actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

// CAMBIAR HABITACIÓN Y TARIFA DE UNA RESERVA
const cambiarHabitacion = async (req, res, next) => {
	try {
		const { reservaId } = req.params;

		const { habitacion_id, precio_noche } = req.body;

		console.log("DATOS RECIBIDOS PARA CAMBIO:", {
			reservaId,
			habitacion_id,
			precio_noche,
			body: req.body,
		});

		const data = await service.cambiarHabitacion(reservaId, {
			habitacion_id,
			precio_noche,
		});

		res.status(200).json({
			success: true,
			message: "Habitación y tarifa actualizadas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

// CONSULTAR HABITACIONES DISPONIBLES PARA CAMBIAR UNA RESERVA
const consultarHabitacionesDisponibles = async (req, res, next) => {
	try {
		const { reservaId } = req.params;

		const data = await service.consultarHabitacionesDisponibles(reservaId);

		res.status(200).json({
			success: true,
			message: "Habitaciones disponibles consultadas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

// CAMBIAR ESTADO DE UNA RESERVA
const cambiarEstadoReserva = async (req, res, next) => {
	try {
		const { reservaId } = req.params;

		// Identificar al usuario autenticado
		const usuarioId =
			req.usuario?.usuario_id ?? req.user?.usuario_id ?? req.usuario_id;

		if (!usuarioId) {
			const error = new Error("No se pudo identificar al usuario autenticado.");
			error.status = 401;
			throw error;
		}

		const data = await service.cambiarEstadoReserva(
			reservaId,
			req.body,
			usuarioId,
		);

		res.status(200).json({
			success: true,
			message: "Estado de la reserva actualizado correctamente.",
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

	modificarPeriodoReserva,
	cambiarHabitacion,
	consultarHabitacionesDisponibles,
	cambiarEstadoReserva,
};

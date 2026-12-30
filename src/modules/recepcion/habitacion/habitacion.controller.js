const service = require("./habitacion.service");

const listarHabitaciones = async (req, res, next) => {
	try {
		const data = await service.listarHabitaciones();

		res.status(200).json({
			success: true,
			message: "Habitaciones consultadas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const crearHabitacion = async (req, res, next) => {
	try {
		const data = await service.crearHabitacion(req.body);

		res.status(201).json({
			success: true,
			message: "Habitación registrada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const editarHabitacion = async (req, res, next) => {
	try {
		const data = await service.editarHabitacion(
			req.params.habitacionId,
			req.body,
		);

		res.status(200).json({
			success: true,
			message: "Habitación actualizada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const cambiarEstadoHabitacion = async (req, res, next) => {
	try {
		const data = await service.cambiarEstadoHabitacion(
			req.params.habitacionId,
			req.body.estado,
		);

		res.status(200).json({
			success: true,
			message: "Estado operativo de la habitación actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const cambiarActivoHabitacion = async (req, res, next) => {
	try {
		const data = await service.cambiarActivoHabitacion(
			req.params.habitacionId,
			req.body.activo,
		);

		res.status(200).json({
			success: true,
			message:
				"Estado administrativo de la habitación actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

// ==========================================
// IMÁGENES DE HABITACIONES
// ==========================================
const listarImagenesHabitacion = async (req, res, next) => {
	try {
		const data = await service.listarImagenesHabitacion(
			req.params.habitacionId,
		);

		res.status(200).json({
			success: true,
			message: "Imágenes de la habitación consultadas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const subirImagenesHabitacion = async (req, res, next) => {
	try {
		const data = await service.subirImagenesHabitacion(
			req.params.habitacionId,
			req.files,
		);

		res.status(201).json({
			success: true,
			message: "Imágenes de la habitación registradas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const eliminarImagenHabitacion = async (req, res, next) => {
	try {
		const data = await service.eliminarImagenHabitacion(
			req.params.habitacionId,
			req.params.imagenHabitacionId,
		);

		res.status(200).json({
			success: true,
			message: "Imagen de la habitación eliminada correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

// ==========================================
// LISTAR HABITACIONES CON RESERVAS
// ==========================================
const listarHabitacionesConReservas = async (req, res, next) => {
	try {
		const data = await service.listarHabitacionesConReservas();

		res.status(200).json({
			success: true,
			message: "Habitaciones con reservas consultadas correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarHabitaciones,
	crearHabitacion,
	editarHabitacion,
	cambiarEstadoHabitacion,
	cambiarActivoHabitacion,

	// Imágenes
	listarImagenesHabitacion,
	subirImagenesHabitacion,
	eliminarImagenHabitacion,

	listarHabitacionesConReservas,
};

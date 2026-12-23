const {
	obtenerTiposServicioHabitacion,
	registrarTipoServicioHabitacion,
	retirarTipoServicioHabitacion,
} = require("./tipo-servicio-habitacion.service");

// GET: Listar relaciones
const listar = async (req, res, next) => {
	try {
		const relaciones = await obtenerTiposServicioHabitacion();

		return res.status(200).json({
			success: true,
			mensaje:
				"Relaciones de tipos de servicio y habitaciones obtenidas correctamente.",
			data: relaciones,
		});
	} catch (error) {
		next(error);
	}
};

// POST: Crear relación
const crear = async (req, res, next) => {
	try {
		const relacion = await registrarTipoServicioHabitacion(req.body);

		return res.status(201).json({
			success: true,
			mensaje: "Tipo de servicio asignado a la habitación correctamente.",
			data: relacion,
		});
	} catch (error) {
		next(error);
	}
};

// DELETE: Eliminar relación
const eliminar = async (req, res, next) => {
	try {
		const { id } = req.params;

		const resultado = await retirarTipoServicioHabitacion(id);

		return res.status(200).json({
			success: true,
			mensaje:
				"Relación de tipo de servicio y habitación eliminada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listar,
	crear,
	eliminar,
};

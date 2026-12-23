const service = require("./habitacion-cama.service");

// =====================================================
// LISTAR ASIGNACIONES
// =====================================================
const listarHabitacionesCamas = async (req, res, next) => {
	try {
		const resultado = await service.listarHabitacionesCamas();

		return res.status(200).json({
			success: true,
			message: "Asignaciones de camas consultadas correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CREAR ASIGNACIÓN
// =====================================================
const crearHabitacionCama = async (req, res, next) => {
	try {
		const resultado = await service.crearHabitacionCama(req.body);

		return res.status(201).json({
			success: true,
			message: "Cama asignada a la habitación correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR ASIGNACIÓN
// =====================================================
const editarHabitacionCama = async (req, res, next) => {
	try {
		const { habitacionCamaId } = req.params;

		const resultado = await service.editarHabitacionCama(
			habitacionCamaId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Asignación de cama actualizada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ELIMINAR ASIGNACIÓN
// =====================================================
const eliminarHabitacionCama = async (req, res, next) => {
	try {
		const { habitacionCamaId } = req.params;

		const resultado = await service.eliminarHabitacionCama(habitacionCamaId);

		return res.status(200).json({
			success: true,
			message: "Asignación de cama eliminada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarHabitacionesCamas,
	crearHabitacionCama,
	editarHabitacionCama,
	eliminarHabitacionCama,
};

const service = require("./habitacion-grupo.service");

// =====================================================
// GHI - MÓDULO HABITACIÓN GRUPO
// Capa: controller
// =====================================================

// =====================================================
// LISTAR ASIGNACIONES
// =====================================================

const listarHabitacionesGrupos = async (req, res, next) => {
	try {
		const resultado = await service.listarHabitacionesGrupos();

		return res.status(200).json({
			success: true,
			message: "Grupos asignados a habitaciones consultados correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CREAR ASIGNACIÓN
// =====================================================

const crearHabitacionGrupo = async (req, res, next) => {
	try {
		const resultado = await service.crearHabitacionGrupo(req.body);

		return res.status(201).json({
			success: true,
			message: "Grupo asignado a la habitación correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR ASIGNACIÓN
// =====================================================

const editarHabitacionGrupo = async (req, res, next) => {
	try {
		const { habitacionGrupoId } = req.params;

		const resultado = await service.editarHabitacionGrupo(
			habitacionGrupoId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Asignación de grupo actualizada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ELIMINAR ASIGNACIÓN
// =====================================================

const eliminarHabitacionGrupo = async (req, res, next) => {
	try {
		const { habitacionGrupoId } = req.params;

		const resultado = await service.eliminarHabitacionGrupo(habitacionGrupoId);

		return res.status(200).json({
			success: true,
			message: "Grupo retirado de la habitación correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EXPORTACIONES
// =====================================================

module.exports = {
	listarHabitacionesGrupos,
	crearHabitacionGrupo,
	editarHabitacionGrupo,
	eliminarHabitacionGrupo,
};

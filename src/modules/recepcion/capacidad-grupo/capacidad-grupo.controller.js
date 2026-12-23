const service = require("./capacidad-grupo.service");

// ============================================================
// GHI - MÓDULO CAPACIDAD GRUPO
// Capa: controller
// ============================================================

// ============================================================
// LISTAR CAPACIDADES DE GRUPOS
// ============================================================

const listarCapacidadesGrupo = async (req, res, next) => {
	try {
		const resultado = await service.listarCapacidadesGrupo();

		return res.status(200).json({
			success: true,
			message: "Capacidades de grupos consultadas correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// ============================================================
// REGISTRAR CAPACIDAD EN GRUPO
// ============================================================

const crearCapacidadGrupo = async (req, res, next) => {
	try {
		const resultado = await service.crearCapacidadGrupo(req.body);

		return res.status(201).json({
			success: true,
			message: "Capacidad registrada en el grupo correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// ============================================================
// EDITAR CAPACIDAD DE GRUPO
// ============================================================

const editarCapacidadGrupo = async (req, res, next) => {
	try {
		const { capacidadHabitacionId } = req.params;

		const resultado = await service.editarCapacidadGrupo(
			capacidadHabitacionId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Capacidad del grupo actualizada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	listarCapacidadesGrupo,
	crearCapacidadGrupo,
	editarCapacidadGrupo,
};

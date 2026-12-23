const capacidadService = require("./capacidad.service");

// =====================================================
// LISTAR CAPACIDADES
// =====================================================

const listarCapacidades = async (req, res, next) => {
	try {
		const capacidades = await capacidadService.listarCapacidades();

		return res.status(200).json({
			success: true,
			message: "Capacidades consultadas correctamente.",
			data: capacidades,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// REGISTRAR CAPACIDAD
// =====================================================

const registrarCapacidad = async (req, res, next) => {
	try {
		const capacidad = await capacidadService.registrarCapacidad(req.body);

		return res.status(201).json({
			success: true,
			message: "Capacidad registrada correctamente.",
			data: capacidad,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR CAPACIDAD
// =====================================================

const editarCapacidad = async (req, res, next) => {
	try {
		const capacidad = await capacidadService.editarCapacidad(
			req.params.capacidadId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Capacidad actualizada correctamente.",
			data: capacidad,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ACTIVAR / DESACTIVAR CAPACIDAD
// =====================================================

const cambiarEstadoCapacidad = async (req, res, next) => {
	try {
		const capacidad = await capacidadService.cambiarEstadoCapacidad(
			req.params.capacidadId,
			req.body.estado,
		);

		return res.status(200).json({
			success: true,
			message:
				capacidad.estado === "ACTIVO"
					? "Capacidad activada correctamente."
					: "Capacidad desactivada correctamente.",
			data: capacidad,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarCapacidades,
	registrarCapacidad,
	editarCapacidad,
	cambiarEstadoCapacidad,
};

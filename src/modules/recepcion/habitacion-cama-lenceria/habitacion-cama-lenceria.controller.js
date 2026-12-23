const service = require("./habitacion-cama-lenceria.service");

// =====================================================
// LISTAR CONFIGURACIONES
// =====================================================
const listarHabitacionesCamasLenceria = async (req, res, next) => {
	try {
		const resultado = await service.listarHabitacionesCamasLenceria();

		return res.status(200).json({
			success: true,
			message: "Configuraciones de lencería consultadas correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CREAR CONFIGURACIÓN
// =====================================================
const crearHabitacionCamaLenceria = async (req, res, next) => {
	try {
		const resultado = await service.crearHabitacionCamaLenceria(req.body);

		return res.status(201).json({
			success: true,
			message: "Lencería asignada a la cama correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ACTUALIZAR CONFIGURACIÓN
// =====================================================
const actualizarHabitacionCamaLenceria = async (req, res, next) => {
	try {
		const { habitacionCamaLenceriaId } = req.params;

		const resultado = await service.actualizarHabitacionCamaLenceria(
			habitacionCamaLenceriaId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Configuración de lencería actualizada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ELIMINAR CONFIGURACIÓN
// =====================================================
const eliminarHabitacionCamaLenceria = async (req, res, next) => {
	try {
		const { habitacionCamaLenceriaId } = req.params;

		const resultado = await service.eliminarHabitacionCamaLenceria(
			habitacionCamaLenceriaId,
		);

		return res.status(200).json({
			success: true,
			message: "Lencería retirada de la configuración de la cama.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarHabitacionesCamasLenceria,
	crearHabitacionCamaLenceria,
	actualizarHabitacionCamaLenceria,
	eliminarHabitacionCamaLenceria,
};

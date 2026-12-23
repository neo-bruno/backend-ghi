const service = require("./lenceria.service");

// =====================================================
// LISTAR LENCERÍA
// =====================================================
const listarLenceria = async (req, res, next) => {
	try {
		const resultado = await service.listarLenceria();

		return res.status(200).json({
			success: true,
			message: "Registros de lencería consultados correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CREAR LENCERÍA
// =====================================================
const crearLenceria = async (req, res, next) => {
	try {
		const resultado = await service.crearLenceria(req.body);

		return res.status(201).json({
			success: true,
			message: "Registro de lencería creado correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR LENCERÍA
// =====================================================
const editarLenceria = async (req, res, next) => {
	try {
		const { lenceriaId } = req.params;

		const resultado = await service.editarLenceria(lenceriaId, req.body);

		return res.status(200).json({
			success: true,
			message: "Registro de lencería actualizado correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CAMBIAR ESTADO GENERAL
// =====================================================
const cambiarEstadoLenceria = async (req, res, next) => {
	try {
		const { lenceriaId } = req.params;
		const { estado } = req.body;

		const resultado = await service.cambiarEstadoLenceria(lenceriaId, estado);

		return res.status(200).json({
			success: true,
			message: "Estado del registro de lencería actualizado correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarLenceria,
	crearLenceria,
	editarLenceria,
	cambiarEstadoLenceria,
};

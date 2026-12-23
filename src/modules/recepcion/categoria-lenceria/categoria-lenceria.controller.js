const service = require("./categoria-lenceria.service");

// =====================================================
// LISTAR CATEGORÍAS
// =====================================================
const listarCategoriasLenceria = async (req, res, next) => {
	try {
		const resultado = await service.listarCategoriasLenceria();

		return res.status(200).json({
			success: true,
			message: "Categorías de lencería consultadas correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CREAR CATEGORÍA
// =====================================================
const crearCategoriaLenceria = async (req, res, next) => {
	try {
		const resultado = await service.crearCategoriaLenceria(req.body);

		return res.status(201).json({
			success: true,
			message: "Categoría de lencería registrada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR CATEGORÍA
// =====================================================
const editarCategoriaLenceria = async (req, res, next) => {
	try {
		const { categoriaLenceriaId } = req.params;

		const resultado = await service.editarCategoriaLenceria(
			categoriaLenceriaId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Categoría de lencería actualizada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CAMBIAR ESTADO
// =====================================================
const cambiarEstadoCategoriaLenceria = async (req, res, next) => {
	try {
		const { categoriaLenceriaId } = req.params;

		const resultado = await service.cambiarEstadoCategoriaLenceria(
			categoriaLenceriaId,
			req.body.estado,
		);

		return res.status(200).json({
			success: true,
			message: "Estado de la categoría de lencería actualizado correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarCategoriasLenceria,
	crearCategoriaLenceria,
	editarCategoriaLenceria,
	cambiarEstadoCategoriaLenceria,
};

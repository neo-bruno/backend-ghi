const categoriaService = require("./categoria.service");

// =====================================================
// LISTAR CATEGORIAS
// =====================================================

const listarCategorias = async (req, res, next) => {
	try {
		const categorias = await categoriaService.listarCategorias();

		return res.status(200).json({
			success: true,
			message: "Categorías consultadas correctamente.",
			data: categorias,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// REGISTRAR CATEGORIA
// =====================================================

const registrarCategoria = async (req, res, next) => {
	try {
		const categoria = await categoriaService.registrarCategoria(req.body);

		return res.status(201).json({
			success: true,
			message: "Categoría registrada correctamente.",
			data: categoria,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR CATEGORIA
// =====================================================

const editarCategoria = async (req, res, next) => {
	try {
		const categoria = await categoriaService.editarCategoria(
			req.params.categoriaId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Categoría actualizada correctamente.",
			data: categoria,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ACTIVAR / DESACTIVAR CATEGORIA
// =====================================================

const cambiarEstadoCategoria = async (req, res, next) => {
	try {
		const categoria = await categoriaService.cambiarEstadoCategoria(
			req.params.categoriaId,
			req.body.estado,
		);

		return res.status(200).json({
			success: true,
			message:
				categoria.estado === "ACTIVO"
					? "Categoría activada correctamente."
					: "Categoría desactivada correctamente.",
			data: categoria,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarCategorias,
	registrarCategoria,
	editarCategoria,
	cambiarEstadoCategoria,
};

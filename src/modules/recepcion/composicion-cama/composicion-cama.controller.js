const service = require("./composicion-cama.service");

// =====================================================
// LISTAR COMPOSICIONES
// =====================================================
const listarComposicionesCama = async (req, res, next) => {
	try {
		const resultado = await service.listarComposicionesCama();

		return res.status(200).json({
			success: true,
			message: "Composiciones de cama consultadas correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// CREAR COMPOSICIÓN
// =====================================================
const crearComposicionCama = async (req, res, next) => {
	try {
		const resultado = await service.crearComposicionCama(req.body);

		return res.status(201).json({
			success: true,
			message: "Composición de cama registrada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR COMPOSICIÓN
// =====================================================
const editarComposicionCama = async (req, res, next) => {
	try {
		const { composicionCamaId } = req.params;

		const resultado = await service.editarComposicionCama(
			composicionCamaId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Composición de cama actualizada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ELIMINAR COMPOSICIÓN
// =====================================================
const eliminarComposicionCama = async (req, res, next) => {
	try {
		const { composicionCamaId } = req.params;

		const resultado = await service.eliminarComposicionCama(composicionCamaId);

		return res.status(200).json({
			success: true,
			message: "Composición de cama eliminada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarComposicionesCama,
	crearComposicionCama,
	editarComposicionCama,
	eliminarComposicionCama,
};

const nivelService = require("./nivel.service");

// =====================================================
// LISTAR NIVELES
// =====================================================
const listarNiveles = async (req, res, next) => {
	try {
		const niveles = await nivelService.listarNiveles();

		return res.status(200).json({
			success: true,
			message: "Niveles consultados correctamente.",
			data: niveles,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// REGISTRAR NIVEL
// =====================================================
const registrarNivel = async (req, res, next) => {
	try {
		const nivel = await nivelService.registrarNivel(req.body);

		return res.status(201).json({
			success: true,
			message: "Nivel registrado correctamente.",
			data: nivel,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR NIVEL
// =====================================================
const editarNivel = async (req, res, next) => {
	try {
		const nivel = await nivelService.editarNivel(req.params.nivelId, req.body);

		return res.status(200).json({
			success: true,
			message: "Nivel actualizado correctamente.",
			data: nivel,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ACTIVAR / DESACTIVAR NIVEL
// =====================================================
const cambiarEstadoNivel = async (req, res, next) => {
	try {
		const nivel = await nivelService.cambiarEstadoNivel(
			req.params.nivelId,
			req.body.estado,
		);

		return res.status(200).json({
			success: true,
			message:
				nivel.estado === "ACTIVO"
					? "Nivel activado correctamente."
					: "Nivel desactivado correctamente.",
			data: nivel,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listarNiveles,
	registrarNivel,
	editarNivel,
	cambiarEstadoNivel,
};

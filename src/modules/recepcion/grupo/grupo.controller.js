const service = require("./grupo.service");

// ============================================================
// GHI - MÓDULO GRUPO
// CAPA: CONTROLLER
// ============================================================

// ============================================================
// LISTAR GRUPOS CON SUS CAPACIDADES
// ============================================================

const listarGrupos = async (req, res, next) => {
	try {
		const resultado = await service.listarGrupos();

		return res.status(200).json({
			success: true,
			message: "Grupos consultados correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// ============================================================
// REGISTRAR GRUPO CON SUS CAPACIDADES
// ============================================================

const crearGrupo = async (req, res, next) => {
	try {
		const resultado = await service.crearGrupo(req.body);

		return res.status(201).json({
			success: true,
			message: "Grupo y sus capacidades registrados correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// ============================================================
// EDITAR GRUPO Y SUS CAPACIDADES
// ============================================================

const editarGrupo = async (req, res, next) => {
	try {
		const { grupoId } = req.params;

		const resultado = await service.editarGrupo(grupoId, req.body);

		return res.status(200).json({
			success: true,
			message: "Grupo y sus capacidades actualizados correctamente.",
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
	listarGrupos,
	crearGrupo,
	editarGrupo,
};

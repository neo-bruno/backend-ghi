const service = require("../services/planCuenta.service");

const responderError = (res, error) => {
	console.error("[PlanCuenta Controller]", error);

	return res.status(error.statusCode || 500).json({
		success: false,
		message: error.statusCode ? error.message : "Error interno del servidor.",
		details: error.details || undefined,
	});
};

// GET: Listar cuentas.
const getAll = async (req, res) => {
	try {
		const filtros = {
			busqueda: req.query.busqueda,
			tipoCuenta: req.query.tipo_cuenta,
		};

		if (req.query.activo !== undefined) {
			if (!["true", "false"].includes(req.query.activo)) {
				return res.status(400).json({
					success: false,
					message: "El filtro activo debe ser true o false.",
				});
			}

			filtros.activo = req.query.activo === "true";
		}

		const cuentas = await service.getAll(filtros);

		return res.status(200).json({
			success: true,
			total: cuentas.length,
			data: cuentas,
		});
	} catch (error) {
		return responderError(res, error);
	}
};

// GET: Consultar cuenta por ID.
const getById = async (req, res) => {
	try {
		const cuenta = await service.getById(req.params.id);

		return res.status(200).json({
			success: true,
			data: cuenta,
		});
	} catch (error) {
		return responderError(res, error);
	}
};

// GET: Consultar árbol jerárquico.
const getTree = async (req, res) => {
	try {
		const cuentas = await service.getTree();

		return res.status(200).json({
			success: true,
			data: cuentas,
		});
	} catch (error) {
		return responderError(res, error);
	}
};

// POST: Registrar cuenta.
const create = async (req, res) => {
	try {
		const cuenta = await service.create(req.body);

		return res.status(201).json({
			success: true,
			message: "Cuenta contable registrada correctamente.",
			data: cuenta,
		});
	} catch (error) {
		return responderError(res, error);
	}
};

// PUT: Modificar cuenta.
const update = async (req, res) => {
	try {
		const cuenta = await service.update(req.params.id, req.body);

		return res.status(200).json({
			success: true,
			message: "Cuenta contable actualizada correctamente.",
			data: cuenta,
		});
	} catch (error) {
		return responderError(res, error);
	}
};

// PATCH: Activar o desactivar cuenta.
const setActivo = async (req, res) => {
	try {
		const cuenta = await service.setActivo(req.params.id, req.body.activo);

		return res.status(200).json({
			success: true,
			message: req.body.activo
				? "Cuenta activada correctamente."
				: "Cuenta desactivada correctamente.",
			data: cuenta,
		});
	} catch (error) {
		return responderError(res, error);
	}
};

module.exports = {
	getAll,
	getById,
	getTree,
	create,
	update,
	setActivo,
};

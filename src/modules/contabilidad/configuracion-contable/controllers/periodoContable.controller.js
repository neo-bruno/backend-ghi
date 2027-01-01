const service = require("../services/periodoContable.service");

// GET: Consultar todos los periodos.
const getAll = async (req, res, next) => {
	try {
		const filtros = {
			anio: req.query.anio,
			estado: req.query.estado,
		};

		const periodos = await service.getAll(filtros);

		return res.status(200).json({
			success: true,
			total: periodos.length,
			data: periodos,
		});
	} catch (error) {
		next(error);
	}
};

// GET: Consultar periodo por ID.
const getById = async (req, res, next) => {
	try {
		const periodo = await service.getById(req.params.id);

		return res.status(200).json({
			success: true,
			data: periodo,
		});
	} catch (error) {
		next(error);
	}
};

const getDetalleById = async (req, res, next) => {
	try {
		const periodo = await service.getDetalleById(req.params.id);
		return res.status(200).json({ success: true, data: periodo });
	} catch (error) {
		next(error);
	}
};

// POST: Crear periodo.
const create = async (req, res, next) => {
	try {
		const periodo = await service.create(req.body);

		return res.status(201).json({
			success: true,
			message: "Periodo contable creado correctamente.",
			data: periodo,
		});
	} catch (error) {
		next(error);
	}
};

// PUT: Actualizar periodo.
const update = async (req, res, next) => {
	try {
		const periodo = await service.update(req.params.id, req.body);

		return res.status(200).json({
			success: true,
			message: "Periodo contable actualizado correctamente.",
			data: periodo,
		});
	} catch (error) {
		next(error);
	}
};

// PATCH: Cerrar periodo.
const cerrar = async (req, res, next) => {
	try {
		// El usuario de cierre se toma de la identidad verificada (token), nunca del body.
		const periodo = await service.cerrar(
			req.params.id,
			req.usuario?.usuario_id,
		);

		return res.status(200).json({
			success: true,
			message: "Periodo contable cerrado correctamente.",
			data: periodo,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	getAll,
	getById,
	getDetalleById,
	create,
	update,
	cerrar,
};

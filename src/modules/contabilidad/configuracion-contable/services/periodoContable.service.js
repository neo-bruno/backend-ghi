const repository = require("../repositories/periodoContable.repository");
const validator = require("../validators/periodoContable.validator");

const crearError = (mensaje, statusCode = 400) => {
	const error = new Error(mensaje);
	error.statusCode = statusCode;
	return error;
};

// Validar que las fechas correspondan al mes y año indicados.
const validarFechasPeriodo = (datos) => {
	const obtenerFechaTexto = (fecha) => {
		if (fecha instanceof Date) {
			return fecha.toISOString().slice(0, 10);
		}

		return String(fecha).slice(0, 10);
	};

	const fechaInicio = obtenerFechaTexto(datos.fecha_inicio);
	const fechaFin = obtenerFechaTexto(datos.fecha_fin);

	const [anioInicio, mesInicio, diaInicio] = fechaInicio.split("-").map(Number);

	const [anioFin, mesFin, diaFin] = fechaFin.split("-").map(Number);

	const ultimoDiaMes = new Date(
		Date.UTC(datos.anio, datos.mes, 0),
	).getUTCDate();

	if (
		anioInicio !== Number(datos.anio) ||
		mesInicio !== Number(datos.mes) ||
		diaInicio !== 1
	) {
		throw crearError(
			"La fecha de inicio debe ser el primer día del mes indicado.",
		);
	}

	if (
		anioFin !== Number(datos.anio) ||
		mesFin !== Number(datos.mes) ||
		diaFin !== ultimoDiaMes
	) {
		throw crearError(
			"La fecha de fin debe ser el último día del mes indicado.",
		);
	}
};

// Obtener todos los periodos.
const getAll = async (filtros = {}) => {
	return repository.getAll(filtros);
};

// Obtener un periodo por ID.
const getById = async (id) => {
	const periodo = await repository.getById(id);

	if (!periodo) {
		throw crearError("El periodo contable no existe.", 404);
	}

	return periodo;
};

const getDetalleById = async (id) => {
	const periodo = await repository.getDetalleById(id);
	if (!periodo) throw crearError("El periodo contable no existe.", 404);
	return periodo;
};

// Crear periodo contable.
const create = async (datos) => {
	const datosValidados = validator.validarCreacion(datos);

	validarFechasPeriodo(datosValidados);

	const existente = await repository.getByAnioMes(
		datosValidados.anio,
		datosValidados.mes,
	);

	if (existente) {
		throw crearError("Ya existe un periodo contable para ese año y mes.");
	}

	const superpuesto = await repository.existeSuperposicion(
		datosValidados.fecha_inicio,
		datosValidados.fecha_fin,
	);

	if (superpuesto) {
		throw crearError("Las fechas se superponen con otro periodo contable.");
	}

	return repository.create(datosValidados);
};

// Actualizar periodo contable.
const update = async (id, datos) => {
	const periodoActual = await repository.getById(id);

	if (!periodoActual) {
		throw crearError("El periodo contable no existe.", 404);
	}

	if (periodoActual.estado === "CERRADO") {
		throw crearError("No se puede modificar un periodo contable cerrado.");
	}

	const datosValidados = validator.validarActualizacion(datos);

	validarFechasPeriodo(datosValidados);

	const existente = await repository.getByAnioMes(
		datosValidados.anio,
		datosValidados.mes,
	);

	if (existente && existente.periodo_id !== Number(id)) {
		throw crearError("Ya existe otro periodo contable para ese año y mes.");
	}

	const superpuesto = await repository.existeSuperposicion(
		datosValidados.fecha_inicio,
		datosValidados.fecha_fin,
		id,
	);

	if (superpuesto) {
		throw crearError("Las fechas se superponen con otro periodo contable.");
	}

	return repository.update(id, datosValidados);
};

// Cerrar periodo contable.
const cerrar = async (id, usuarioCierreId) => {
	const periodo = await repository.getById(id);

	if (!periodo) {
		throw crearError("El periodo contable no existe.", 404);
	}

	if (periodo.estado === "CERRADO") {
		throw crearError("El periodo contable ya está cerrado.");
	}

	if (
		!Number.isInteger(Number(usuarioCierreId)) ||
		Number(usuarioCierreId) <= 0
	) {
		throw crearError("El usuario de cierre no es válido.");
	}

	// No se puede cerrar con asientos en BORRADOR: quedarían fuera de los reportes para siempre.
	const { pool } = require("../../../../config/database");
	const borradores = await pool.query(
		"SELECT COUNT(*)::int AS n FROM contabilidad.asiento_contable WHERE periodo_id=$1 AND estado='BORRADOR'",
		[id],
	);
	if (borradores.rows[0].n > 0) {
		throw crearError(
			`El periodo tiene ${borradores.rows[0].n} asiento(s) en BORRADOR. Contabilícelos o anúlelos antes de cerrar.`,
			409,
		);
	}

	const resultado = await repository.cerrar(id, Number(usuarioCierreId));

	if (!resultado) {
		throw crearError("No fue posible cerrar el periodo contable.");
	}

	return resultado;
};

module.exports = {
	getAll,
	getById,
	getDetalleById,
	create,
	update,
	cerrar,
};

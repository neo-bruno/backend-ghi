const { pool } = require("../../../../config/database");

const getAll = async (filtros = {}) => {
	const { anio, estado } = filtros;

	const condiciones = [];
	const valores = [];
	let posicion = 1;

	if (anio !== undefined) {
		condiciones.push(`anio = $${posicion++}`);
		valores.push(anio);
	}

	if (estado) {
		condiciones.push(`estado = $${posicion++}`);
		valores.push(estado);
	}

	const where = condiciones.length ? `WHERE ${condiciones.join(" AND ")}` : "";

	const query = `
		SELECT
			periodo_id,
			nombre,
			anio,
			mes,
			fecha_inicio,
			fecha_fin,
			estado,
			fecha_cierre,
			usuario_cierre_id,
			created_at,
			updated_at
		FROM contabilidad.periodo_contable
		${where}
		ORDER BY anio DESC, mes DESC
	`;

	const resultado = await pool.query(query, valores);
	return resultado.rows;
};

const getById = async (id) => {
	const query = `
		SELECT *
		FROM contabilidad.periodo_contable
		WHERE periodo_id = $1
	`;

	const resultado = await pool.query(query, [id]);
	return resultado.rows[0] || null;
};

const getByAnioMes = async (anio, mes) => {
	const query = `
		SELECT *
		FROM contabilidad.periodo_contable
		WHERE anio = $1 AND mes = $2
	`;

	const resultado = await pool.query(query, [anio, mes]);
	return resultado.rows[0] || null;
};

const existeSuperposicion = async (fechaInicio, fechaFin, excluirId = null) => {
	const query = `
		SELECT periodo_id
		FROM contabilidad.periodo_contable
		WHERE fecha_inicio <= $2
		  AND fecha_fin >= $1
		  AND ($3::integer IS NULL OR periodo_id <> $3)
		LIMIT 1
	`;

	const resultado = await pool.query(query, [fechaInicio, fechaFin, excluirId]);

	return resultado.rows.length > 0;
};

const create = async (datos) => {
	const query = `
		INSERT INTO contabilidad.periodo_contable (
			nombre,
			anio,
			mes,
			fecha_inicio,
			fecha_fin
		)
		VALUES ($1, $2, $3, $4, $5)
		RETURNING *
	`;

	const valores = [
		datos.nombre,
		datos.anio,
		datos.mes,
		datos.fecha_inicio,
		datos.fecha_fin,
	];

	const resultado = await pool.query(query, valores);
	return resultado.rows[0];
};

const update = async (id, datos) => {
	const query = `
		UPDATE contabilidad.periodo_contable
		SET
			nombre = $1,
			anio = $2,
			mes = $3,
			fecha_inicio = $4,
			fecha_fin = $5,
			updated_at = CURRENT_TIMESTAMP
		WHERE periodo_id = $6
		RETURNING *
	`;

	const valores = [
		datos.nombre,
		datos.anio,
		datos.mes,
		datos.fecha_inicio,
		datos.fecha_fin,
		id,
	];

	const resultado = await pool.query(query, valores);
	return resultado.rows[0] || null;
};

const cerrar = async (id, usuarioCierreId) => {
	const query = `
		UPDATE contabilidad.periodo_contable
		SET
			estado = 'CERRADO',
			fecha_cierre = CURRENT_TIMESTAMP,
			usuario_cierre_id = $1,
			updated_at = CURRENT_TIMESTAMP
		WHERE periodo_id = $2
		  AND estado = 'ABIERTO'
		RETURNING *
	`;

	const resultado = await pool.query(query, [usuarioCierreId, id]);

	return resultado.rows[0] || null;
};

module.exports = {
	getAll,
	getById,
	getByAnioMes,
	existeSuperposicion,
	create,
	update,
	cerrar,
};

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

// Devuelve encabezado, resumen financiero y asientos con sus líneas.
const getDetalleById = async (id) => {
	const periodo = await getById(id);
	if (!periodo) return null;

	// SUM sobre el JOIN de detalles multiplica el conteo de asientos; el conteo
	// usa DISTINCT y los importes se agrupan desde los detalles del período.
	const resumenCorregido = await pool.query(
		`
    SELECT
      (SELECT COUNT(*)::int FROM contabilidad.asiento_contable WHERE periodo_id=$1) AS total_asientos,
      (SELECT COUNT(*)::int FROM contabilidad.asiento_contable WHERE periodo_id=$1 AND estado='BORRADOR') AS asientos_borrador,
      (SELECT COUNT(*)::int FROM contabilidad.asiento_contable WHERE periodo_id=$1 AND estado='CONTABILIZADO') AS asientos_contabilizados,
      (SELECT COUNT(*)::int FROM contabilidad.asiento_contable WHERE periodo_id=$1 AND estado::text='ANULADO') AS asientos_anulados,
      COALESCE(SUM(d.debe),0)::numeric(14,2) AS total_debe,
      COALESCE(SUM(d.haber),0)::numeric(14,2) AS total_haber
    FROM contabilidad.asiento_contable a
    LEFT JOIN contabilidad.asiento_detalle d ON d.asiento_id=a.asiento_id
    WHERE a.periodo_id=$1
  `,
		[id],
	);

	const asientosResult = await pool.query(
		`
    SELECT
      a.asiento_id, a.numero_asiento, a.fecha_contable, a.fecha_origen,
      a.tipo_asiento, a.descripcion, a.estado, a.origen_tipo, a.origen_id,
      a.idempotency_key, a.created_at, a.fecha_contabilizacion,
      a.regla_id, a.regla_version, r.nombre AS regla_nombre,
      COALESCE(SUM(d.debe),0)::numeric(14,2) AS total_debe,
      COALESCE(SUM(d.haber),0)::numeric(14,2) AS total_haber,
      COUNT(d.asiento_detalle_id)::int AS total_lineas
    FROM contabilidad.asiento_contable a
    LEFT JOIN contabilidad.regla_contable r ON r.regla_id=a.regla_id
    LEFT JOIN contabilidad.asiento_detalle d ON d.asiento_id=a.asiento_id
    WHERE a.periodo_id=$1
    GROUP BY a.asiento_id, r.nombre
    ORDER BY a.fecha_contable DESC, a.numero_asiento DESC
  `,
		[id],
	);

	const lineasResult = await pool.query(
		`
    SELECT d.asiento_id, d.asiento_detalle_id, d.numero_linea,
           d.descripcion, d.debe, d.haber, d.centro_costo_id,
           c.codigo AS cuenta_codigo, c.nombre AS cuenta_nombre,
           cc.codigo AS centro_costo_codigo, cc.nombre AS centro_costo_nombre
    FROM contabilidad.asiento_detalle d
    JOIN contabilidad.asiento_contable a ON a.asiento_id=d.asiento_id
    JOIN contabilidad.plan_cuenta c ON c.cuenta_id=d.cuenta_id
    LEFT JOIN contabilidad.centro_costo cc ON cc.centro_costo_id=d.centro_costo_id
    WHERE a.periodo_id=$1
    ORDER BY a.fecha_contable DESC, a.numero_asiento DESC, d.numero_linea
  `,
		[id],
	);

	const lineasPorAsiento = new Map();
	for (const linea of lineasResult.rows) {
		if (!lineasPorAsiento.has(linea.asiento_id))
			lineasPorAsiento.set(linea.asiento_id, []);
		lineasPorAsiento.get(linea.asiento_id).push(linea);
	}

	return {
		...periodo,
		resumen: resumenCorregido.rows[0] || {
			total_asientos: 0,
			asientos_borrador: 0,
			asientos_contabilizados: 0,
			asientos_anulados: 0,
			total_debe: "0.00",
			total_haber: "0.00",
		},
		asientos: asientosResult.rows.map((asiento) => ({
			...asiento,
			lineas: lineasPorAsiento.get(asiento.asiento_id) || [],
		})),
	};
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
	getDetalleById,
	create,
	update,
	cerrar,
};

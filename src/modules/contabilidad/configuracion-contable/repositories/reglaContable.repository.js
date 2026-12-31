const { pool } = require("../../../../config/database");

const selectRule = `
  SELECT r.regla_id, r.codigo_evento, r.nombre, r.descripcion,
         r.tipo_operacion, r.version, r.activo, r.created_at, r.updated_at
  FROM contabilidad.regla_contable r`;

const detailSelect = `
  SELECT d.regla_detalle_id, d.regla_id, d.cuenta_id,
         c.codigo AS cuenta_codigo, c.nombre AS cuenta_nombre,
         d.lado, d.orden, d.base_calculo, d.porcentaje,
         d.condicion, d.descripcion, d.activo,
         d.created_at, d.updated_at
  FROM contabilidad.regla_contable_detalle d
  JOIN contabilidad.plan_cuenta c ON c.cuenta_id = d.cuenta_id`;

const withDetails = async (db, rule) => {
  if (!rule) return null;
  const result = await db.query(`${detailSelect} WHERE d.regla_id = $1 ORDER BY d.orden`, [rule.regla_id]);
  return { ...rule, detalles: result.rows };
};

const getAll = async ({ busqueda, tipo_operacion, activo } = {}) => {
  const values = [];
  const where = [];
  if (busqueda) {
    values.push(`%${busqueda}%`);
    where.push(`(r.codigo_evento ILIKE $${values.length} OR r.nombre ILIKE $${values.length})`);
  }
  if (tipo_operacion) { values.push(tipo_operacion); where.push(`r.tipo_operacion = $${values.length}`); }
  if (activo !== undefined) { values.push(activo); where.push(`r.activo = $${values.length}`); }
  const result = await pool.query(`${selectRule} ${where.length ? `WHERE ${where.join(" AND ")}` : ""} ORDER BY r.codigo_evento, r.version DESC`, values);
  const rows = [];
  for (const rule of result.rows) rows.push(await withDetails(pool, rule));
  return rows;
};

const getById = async (id, db = pool) => {
  const result = await db.query(`${selectRule} WHERE r.regla_id = $1`, [id]);
  return withDetails(db, result.rows[0] || null);
};

const getNextVersion = async (codigoEvento, db = pool) => {
  const result = await db.query("SELECT COALESCE(MAX(version), 0) + 1 AS version FROM contabilidad.regla_contable WHERE codigo_evento = $1", [codigoEvento]);
  return Number(result.rows[0].version);
};

const insertRule = async (db, data, version) => {
  const result = await db.query(`
    INSERT INTO contabilidad.regla_contable (codigo_evento, nombre, descripcion, tipo_operacion, version, activo)
    VALUES ($1, $2, $3, $4, $5, TRUE) RETURNING *`,
  [data.codigo_evento, data.nombre, data.descripcion, data.tipo_operacion, version]);
  return result.rows[0];
};

const insertDetails = async (db, reglaId, details) => {
  const inserted = [];
  for (const detail of details) {
    const result = await db.query(`
      INSERT INTO contabilidad.regla_contable_detalle
        (regla_id, cuenta_id, lado, orden, base_calculo, porcentaje, condicion, descripcion, activo)
      VALUES ($1, $2, $3, $4, $5, $6, $7::jsonb, $8, TRUE)
      RETURNING *`,
    [reglaId, detail.cuenta_id, detail.lado, detail.orden, detail.base_calculo,
      detail.porcentaje, detail.condicion == null ? null : JSON.stringify(detail.condicion), detail.descripcion]);
    inserted.push(result.rows[0]);
  }
  return inserted;
};

const create = async (data) => {
  const db = await pool.connect();
  try {
    await db.query("BEGIN");
    await db.query("SELECT pg_advisory_xact_lock(hashtext($1))", [data.codigo_evento]);
    const version = await getNextVersion(data.codigo_evento, db);
    await db.query("UPDATE contabilidad.regla_contable SET activo = FALSE, updated_at = CURRENT_TIMESTAMP WHERE codigo_evento = $1 AND activo = TRUE", [data.codigo_evento]);
    const rule = await insertRule(db, data, version);
    await insertDetails(db, rule.regla_id, data.detalles);
    const complete = await getById(rule.regla_id, db);
    await db.query("COMMIT");
    return complete;
  } catch (error) { await db.query("ROLLBACK"); throw error; }
  finally { db.release(); }
};

// La modificación genera una versión nueva; la versión anterior permanece intacta.
const createVersion = async (id, data) => {
  const db = await pool.connect();
  try {
    await db.query("BEGIN");
    // Primero se identifica el evento sin bloquear la fila. Después se toma
    // el advisory lock y recién entonces se bloquea la regla, siempre en el
    // mismo orden que create() y setActivo(), evitando ciclos de deadlock.
    const reference = await db.query("SELECT codigo_evento FROM contabilidad.regla_contable WHERE regla_id = $1", [id]);
    const codigoActual = reference.rows[0]?.codigo_evento;
    if (!codigoActual) { const error = new Error("REGLA_NOT_FOUND"); error.code = "REGLA_NOT_FOUND"; throw error; }
    await db.query("SELECT pg_advisory_xact_lock(hashtext($1))", [codigoActual]);
    const currentResult = await db.query("SELECT * FROM contabilidad.regla_contable WHERE regla_id = $1 FOR UPDATE", [id]);
    const current = currentResult.rows[0];
    if (!current) { const error = new Error("REGLA_NOT_FOUND"); error.code = "REGLA_NOT_FOUND"; throw error; }
    const version = await getNextVersion(data.codigo_evento, db);
    await db.query("UPDATE contabilidad.regla_contable SET activo = FALSE, updated_at = CURRENT_TIMESTAMP WHERE codigo_evento = $1 AND activo = TRUE", [data.codigo_evento]);
    const rule = await insertRule(db, data, version);
    await insertDetails(db, rule.regla_id, data.detalles);
    const complete = await getById(rule.regla_id, db);
    await db.query("COMMIT");
    return complete;
  } catch (error) { await db.query("ROLLBACK"); throw error; }
  finally { db.release(); }
};

const setActivo = async (id, activo) => {
  const db = await pool.connect();
  try {
    await db.query("BEGIN");
    const reference = await db.query("SELECT codigo_evento FROM contabilidad.regla_contable WHERE regla_id = $1", [id]);
    const codigoEvento = reference.rows[0]?.codigo_evento;
    if (!codigoEvento) { await db.query("ROLLBACK"); return null; }
    await db.query("SELECT pg_advisory_xact_lock(hashtext($1))", [codigoEvento]);
    const currentResult = await db.query("SELECT * FROM contabilidad.regla_contable WHERE regla_id = $1 FOR UPDATE", [id]);
    const current = currentResult.rows[0];
    if (!current) { await db.query("ROLLBACK"); return null; }
    if (activo) {
      await db.query("UPDATE contabilidad.regla_contable SET activo = FALSE, updated_at = CURRENT_TIMESTAMP WHERE codigo_evento = $1 AND regla_id <> $2 AND activo = TRUE", [current.codigo_evento, id]);
    }
    const result = await db.query("UPDATE contabilidad.regla_contable SET activo = $1, updated_at = CURRENT_TIMESTAMP WHERE regla_id = $2 RETURNING *", [activo, id]);
    const complete = await getById(result.rows[0].regla_id, db);
    await db.query("COMMIT");
    return complete;
  } catch (error) { await db.query("ROLLBACK"); throw error; }
  finally { db.release(); }
};

const getAccounts = async (ids) => {
  const result = await pool.query(`SELECT cuenta_id, codigo, nombre, activo, acepta_movimientos
    FROM contabilidad.plan_cuenta WHERE cuenta_id = ANY($1::int[])`, [ids]);
  return result.rows;
};

module.exports = { getAll, getById, create, createVersion, setActivo, getAccounts };

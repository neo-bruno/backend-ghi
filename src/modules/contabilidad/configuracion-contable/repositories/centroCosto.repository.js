const { pool } = require("../../../../config/database");

const getAll = async ({ busqueda, activo } = {}) => {
  const values = [];
  const where = [];
  if (busqueda) { values.push(`%${busqueda}%`); where.push(`(codigo ILIKE $${values.length} OR nombre ILIKE $${values.length})`); }
  if (activo !== undefined) { values.push(activo); where.push(`activo = $${values.length}`); }
  const result = await pool.query(`SELECT centro_costo_id, centro_padre_id, codigo, nombre, descripcion, activo, created_at, updated_at FROM contabilidad.centro_costo ${where.length ? `WHERE ${where.join(" AND ")}` : ""} ORDER BY codigo`, values);
  return result.rows;
};
const getById = async (id) => (await pool.query("SELECT * FROM contabilidad.centro_costo WHERE centro_costo_id = $1", [id])).rows[0] || null;
const getByCodigo = async (codigo) => (await pool.query("SELECT centro_costo_id FROM contabilidad.centro_costo WHERE codigo = $1", [codigo])).rows[0] || null;
const getChildren = async (id) => (await pool.query("SELECT centro_costo_id, activo FROM contabilidad.centro_costo WHERE centro_padre_id = $1", [id])).rows;
const create = async (d) => (await pool.query(`INSERT INTO contabilidad.centro_costo (centro_padre_id,codigo,nombre,descripcion,activo) VALUES ($1,$2,$3,$4,$5) RETURNING *`, [d.centro_padre_id ?? null,d.codigo,d.nombre,d.descripcion ?? null,d.activo ?? true])).rows[0];
const update = async (id,d) => (await pool.query(`UPDATE contabilidad.centro_costo SET centro_padre_id=$1,codigo=$2,nombre=$3,descripcion=$4,activo=$5,updated_at=CURRENT_TIMESTAMP WHERE centro_costo_id=$6 RETURNING *`, [d.centro_padre_id ?? null,d.codigo,d.nombre,d.descripcion ?? null,d.activo,id])).rows[0] || null;
const setActivo = async (id, activo) => (await pool.query("UPDATE contabilidad.centro_costo SET activo=$1, updated_at=CURRENT_TIMESTAMP WHERE centro_costo_id=$2 RETURNING *", [activo,id])).rows[0] || null;
module.exports = { getAll, getById, getByCodigo, getChildren, create, update, setActivo };

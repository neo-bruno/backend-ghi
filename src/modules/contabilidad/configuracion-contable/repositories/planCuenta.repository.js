const { pool } = require("../../../../config/database");

const getAll = async (filtros = {}) => {
	const { busqueda, tipoCuenta, activo } = filtros;

	const condiciones = [];
	const valores = [];
	let posicion = 1;

	if (busqueda) {
		condiciones.push(`
            (
                codigo ILIKE $${posicion}
                OR nombre ILIKE $${posicion}
            )
        `);
		valores.push(`%${busqueda}%`);
		posicion++;
	}

	if (tipoCuenta) {
		condiciones.push(`tipo_cuenta = $${posicion}`);
		valores.push(tipoCuenta);
		posicion++;
	}

	if (activo !== undefined) {
		condiciones.push(`activo = $${posicion}`);
		valores.push(activo);
		posicion++;
	}

	const where = condiciones.length ? `WHERE ${condiciones.join(" AND ")}` : "";

	const query = `
        SELECT
            cuenta_id,
            cuenta_padre_id,
            codigo,
            nombre,
            tipo_cuenta,
            naturaleza,
            nivel,
            acepta_movimientos,
            requiere_centro_costo,
            descripcion,
            activo,
            created_at,
            updated_at
        FROM contabilidad.plan_cuenta
        ${where}
        ORDER BY codigo ASC
    `;

	const resultado = await pool.query(query, valores);

	return resultado.rows;
};

const getById = async (cuentaId) => {
	const query = `
        SELECT *
        FROM contabilidad.plan_cuenta
        WHERE cuenta_id = $1
    `;

	const resultado = await pool.query(query, [cuentaId]);

	return resultado.rows[0] || null;
};

const getByCodigo = async (codigo) => {
	const query = `
        SELECT cuenta_id
        FROM contabilidad.plan_cuenta
        WHERE codigo = $1
    `;

	const resultado = await pool.query(query, [codigo]);

	return resultado.rows[0] || null;
};

const getChildren = async (cuentaId) => {
	const query = `
        SELECT cuenta_id
        FROM contabilidad.plan_cuenta
        WHERE cuenta_padre_id = $1
    `;

	const resultado = await pool.query(query, [cuentaId]);

	return resultado.rows;
};

const create = async (datos) => {
	const query = `
        INSERT INTO contabilidad.plan_cuenta (
            cuenta_padre_id,
            codigo,
            nombre,
            tipo_cuenta,
            naturaleza,
            nivel,
            acepta_movimientos,
            requiere_centro_costo,
            descripcion,
            activo
        )
        VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10)
        RETURNING *
    `;

	const valores = [
		datos.cuenta_padre_id ?? null,
		datos.codigo,
		datos.nombre,
		datos.tipo_cuenta,
		datos.naturaleza,
		datos.nivel,
		datos.acepta_movimientos ?? false,
		datos.requiere_centro_costo ?? false,
		datos.descripcion ?? null,
		datos.activo ?? true,
	];

	const resultado = await pool.query(query, valores);

	return resultado.rows[0];
};

const update = async (cuentaId, datos) => {
	const query = `
        UPDATE contabilidad.plan_cuenta
        SET
            cuenta_padre_id = $1,
            codigo = $2,
            nombre = $3,
            tipo_cuenta = $4,
            naturaleza = $5,
            nivel = $6,
            acepta_movimientos = $7,
            requiere_centro_costo = $8,
            descripcion = $9,
            activo = $10,
            updated_at = CURRENT_TIMESTAMP
        WHERE cuenta_id = $11
        RETURNING *
    `;

	const valores = [
		datos.cuenta_padre_id ?? null,
		datos.codigo,
		datos.nombre,
		datos.tipo_cuenta,
		datos.naturaleza,
		datos.nivel,
		datos.acepta_movimientos,
		datos.requiere_centro_costo,
		datos.descripcion ?? null,
		datos.activo,
		cuentaId,
	];

	const resultado = await pool.query(query, valores);

	return resultado.rows[0] || null;
};

const setActivo = async (cuentaId, activo) => {
	const query = `
        UPDATE contabilidad.plan_cuenta
        SET
            activo = $1,
            updated_at = CURRENT_TIMESTAMP
        WHERE cuenta_id = $2
        RETURNING *
    `;

	const resultado = await pool.query(query, [activo, cuentaId]);

	return resultado.rows[0] || null;
};

module.exports = {
	getAll,
	getById,
	getByCodigo,
	getChildren,
	create,
	update,
	setActivo,
};

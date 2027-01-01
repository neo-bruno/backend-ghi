const { pool } = require("../../../config/database");
const GhiModuleError = require("../../contabilidad/configuracion-contable/errors");

const listarCuentas = async ({ activo, tipo } = {}) => {
	const values = [];
	const where = [];
	if (activo !== undefined) {
		values.push(activo);
		where.push(`ct.activo = $${values.length}`);
	}
	if (tipo) {
		values.push(tipo);
		where.push(`ct.tipo = $${values.length}`);
	}
	const { rows } = await pool.query(
		`
    SELECT ct.cuenta_tesoreria_id, ct.cuenta_contable_id, pc.codigo AS cuenta_codigo,
      pc.nombre AS cuenta_contable, ct.nombre, ct.tipo, ct.moneda, ct.activo,
      ca.caja_id, ca.ubicacion, ca.fondo_referencia,
      cb.cuenta_bancaria_id, cb.banco, cb.numero_cuenta, cb.titular, cb.tipo_cuenta
    FROM contabilidad.cuenta_tesoreria ct
    JOIN contabilidad.plan_cuenta pc ON pc.cuenta_id = ct.cuenta_contable_id
    LEFT JOIN contabilidad.caja ca ON ca.cuenta_tesoreria_id = ct.cuenta_tesoreria_id
    LEFT JOIN contabilidad.cuenta_bancaria cb ON cb.cuenta_tesoreria_id = ct.cuenta_tesoreria_id
    ${where.length ? `WHERE ${where.join(" AND ")}` : ""}
    ORDER BY ct.tipo, ct.nombre`,
		values,
	);
	return rows;
};

const listarMetodosPago = async () => {
	const { rows } =
		await pool.query(`SELECT metodo_pago_id, codigo, nombre, descripcion, requiere_referencia
    FROM recepcion.metodo_pago WHERE estado = 'ACTIVO' ORDER BY nombre`);
	return rows;
};

const listarMovimientos = async ({
	cuenta_tesoreria_id,
	fecha_desde,
	fecha_hasta,
	tipo_movimiento,
	estado,
} = {}) => {
	const values = [];
	const where = [];
	const add = (sql, value) => {
		if (value !== undefined && value !== "") {
			values.push(value);
			where.push(sql.replace("?", `$${values.length}`));
		}
	};
	add("m.cuenta_tesoreria_id = ?", cuenta_tesoreria_id);
	add("m.fecha_movimiento::date >= ?", fecha_desde);
	add("m.fecha_movimiento::date <= ?", fecha_hasta);
	add("m.tipo_movimiento = ?", tipo_movimiento);
	add("m.estado = ?", estado);
	const { rows } = await pool.query(
		`SELECT m.*, ct.nombre AS cuenta_nombre, ct.tipo AS cuenta_tipo,
      mp.nombre AS metodo_pago, t.cuenta_origen_id, t.cuenta_destino_id
    FROM contabilidad.movimiento_tesoreria m
    JOIN contabilidad.cuenta_tesoreria ct USING (cuenta_tesoreria_id)
    LEFT JOIN recepcion.metodo_pago mp USING (metodo_pago_id)
    LEFT JOIN contabilidad.transferencia t USING (transferencia_id)
    ${where.length ? `WHERE ${where.join(" AND ")}` : ""}
    ORDER BY m.fecha_movimiento DESC, m.movimiento_id DESC`,
		values,
	);
	return rows;
};

const obtenerSaldo = async (db, cuentaId) => {
	const { rows } = await db.query(
		`SELECT
    COALESCE(SUM(CASE WHEN tipo_movimiento = 'INGRESO' THEN importe WHEN tipo_movimiento = 'EGRESO' THEN -importe ELSE 0 END),0) AS saldo
    FROM contabilidad.movimiento_tesoreria
    WHERE cuenta_tesoreria_id = $1 AND estado = 'CONFIRMADO'`,
		[cuentaId],
	);
	return Number(rows[0].saldo);
};

const registrarMovimientoManual = async (body, usuarioId) => {
	const db = await pool.connect();
	try {
		await db.query("BEGIN");
		const { rows: accounts } = await db.query(
			`SELECT * FROM contabilidad.cuenta_tesoreria
      WHERE cuenta_tesoreria_id = $1 AND activo = TRUE FOR UPDATE`,
			[body.cuenta_tesoreria_id],
		);
		const account = accounts[0];
		if (!account)
			throw new GhiModuleError(
				"La cuenta de tesorería no existe o está inactiva.",
				404,
				"TREASURY_ACCOUNT_NOT_FOUND",
			);

		let aperturaId = null;
		if (account.tipo === "CAJA") {
			const { rows } = await db.query(
				`SELECT ac.apertura_id FROM contabilidad.apertura_caja ac
        JOIN contabilidad.caja c USING (caja_id)
        WHERE c.cuenta_tesoreria_id = $1 AND ac.estado = 'ABIERTA' AND ac.fecha_cierre IS NULL
        ORDER BY ac.fecha_apertura DESC LIMIT 1 FOR UPDATE`,
				[account.cuenta_tesoreria_id],
			);
			if (!rows[0])
				throw new GhiModuleError(
					"La caja no tiene una apertura activa.",
					409,
					"CASH_REGISTER_NOT_OPEN",
				);
			aperturaId = rows[0].apertura_id;
		}

		const { rows: methods } = await db.query(
			`SELECT metodo_pago_id, requiere_referencia FROM recepcion.metodo_pago
      WHERE metodo_pago_id = $1 AND estado = 'ACTIVO'`,
			[body.metodo_pago_id],
		);
		if (!methods[0])
			throw new GhiModuleError(
				"El método de pago no existe o está inactivo.",
				404,
				"PAYMENT_METHOD_NOT_FOUND",
			);
		if (methods[0].requiere_referencia && !body.referencia)
			throw new GhiModuleError(
				"El método de pago requiere una referencia.",
				422,
				"PAYMENT_REFERENCE_REQUIRED",
			);

		if (body.tipo_movimiento === "EGRESO") {
			const saldo = await obtenerSaldo(db, account.cuenta_tesoreria_id);
			if (saldo + 0.000001 < Number(body.importe))
				throw new GhiModuleError(
					"Fondos insuficientes para realizar el egreso.",
					409,
					"INSUFFICIENT_TREASURY_FUNDS",
				);
		}
		const { rows } = await db.query(
			`INSERT INTO contabilidad.movimiento_tesoreria
      (cuenta_tesoreria_id, metodo_pago_id, apertura_id, tipo_movimiento, importe, referencia, descripcion, estado, usuario_id)
      VALUES ($1,$2,$3,$4,$5,$6,$7,'CONFIRMADO',$8) RETURNING *`,
			[
				account.cuenta_tesoreria_id,
				body.metodo_pago_id,
				aperturaId,
				body.tipo_movimiento,
				body.importe,
				body.referencia || null,
				body.descripcion,
				usuarioId,
			],
		);
		await db.query("COMMIT");
		return rows[0];
	} catch (error) {
		await db.query("ROLLBACK");
		throw error;
	} finally {
		db.release();
	}
};

const registrarTransferencia = async (body, usuarioId) => {
	const db = await pool.connect();
	try {
		await db.query("BEGIN");
		if (body.cuenta_origen_id === body.cuenta_destino_id)
			throw new GhiModuleError(
				"Las cuentas de origen y destino deben ser diferentes.",
				422,
				"SAME_TRANSFER_ACCOUNT",
			);
		const { rows: locked } = await db.query(
			`SELECT * FROM contabilidad.cuenta_tesoreria
      WHERE cuenta_tesoreria_id = ANY($1::int[]) ORDER BY cuenta_tesoreria_id FOR UPDATE`,
			[[body.cuenta_origen_id, body.cuenta_destino_id]],
		);
		if (locked.length !== 2 || locked.some((x) => !x.activo))
			throw new GhiModuleError(
				"Las cuentas de origen y destino deben existir y estar activas.",
				404,
				"TRANSFER_ACCOUNT_NOT_FOUND",
			);
		const origin = locked.find(
			(x) => x.cuenta_tesoreria_id === body.cuenta_origen_id,
		);
		const destination = locked.find(
			(x) => x.cuenta_tesoreria_id === body.cuenta_destino_id,
		);
		if (origin.moneda !== destination.moneda)
			throw new GhiModuleError(
				"No se permiten transferencias entre monedas diferentes.",
				422,
				"TRANSFER_CURRENCY_MISMATCH",
			);
		const saldo = await obtenerSaldo(db, origin.cuenta_tesoreria_id);
		if (saldo + 0.000001 < Number(body.importe))
			throw new GhiModuleError(
				"Fondos insuficientes en la cuenta de origen.",
				409,
				"INSUFFICIENT_TREASURY_FUNDS",
			);

		const aperturaDeCaja = async (account) => {
			if (account.tipo !== "CAJA") return null;
			const { rows } = await db.query(
				`SELECT ac.apertura_id FROM contabilidad.apertura_caja ac
        JOIN contabilidad.caja c USING (caja_id)
        WHERE c.cuenta_tesoreria_id = $1 AND ac.estado = 'ABIERTA' AND ac.fecha_cierre IS NULL
        ORDER BY ac.fecha_apertura DESC LIMIT 1 FOR UPDATE`,
				[account.cuenta_tesoreria_id],
			);
			if (!rows[0])
				throw new GhiModuleError(
					`La caja ${account.nombre} no tiene una apertura activa.`,
					409,
					"CASH_REGISTER_NOT_OPEN",
				);
			return rows[0].apertura_id;
		};
		const originApertura = await aperturaDeCaja(origin);
		const destinationApertura = await aperturaDeCaja(destination);
		const { rows: transfer } = await db.query(
			`INSERT INTO contabilidad.transferencia
      (cuenta_origen_id, cuenta_destino_id, importe, motivo, comprobante, estado, usuario_id, fecha_confirmacion)
      VALUES ($1,$2,$3,$4,$5,'CONFIRMADA',$6,CURRENT_TIMESTAMP) RETURNING *`,
			[
				origin.cuenta_tesoreria_id,
				destination.cuenta_tesoreria_id,
				body.importe,
				body.motivo,
				body.comprobante || null,
				usuarioId,
			],
		);
		const t = transfer[0];
		const { rows: movements } = await db.query(
			`INSERT INTO contabilidad.movimiento_tesoreria
      (cuenta_tesoreria_id, apertura_id, transferencia_id, tipo_movimiento, importe, referencia, descripcion, estado, usuario_id)
      VALUES ($1,$2,$3,'EGRESO',$4,$5,$6,'CONFIRMADO',$7),
             ($8,$9,$3,'INGRESO',$4,$5,$6,'CONFIRMADO',$7)
      RETURNING *`,
			[
				origin.cuenta_tesoreria_id,
				originApertura,
				t.transferencia_id,
				body.importe,
				body.comprobante || null,
				body.motivo,
				usuarioId,
				destination.cuenta_tesoreria_id,
				destinationApertura,
			],
		);
		await db.query("COMMIT");
		return { transferencia: t, movimientos };
	} catch (error) {
		await db.query("ROLLBACK");
		throw error;
	} finally {
		db.release();
	}
};

module.exports = {
	listarCuentas,
	listarMetodosPago,
	listarMovimientos,
	registrarMovimientoManual,
	registrarTransferencia,
};

const { pool } = require("../../../config/database");
const GhiModuleError = require("../../contabilidad/configuracion-contable/errors");

const fail = (
	message,
	status = 400,
	code = "CONTABILIZACION_INVALIDA",
	details,
) => {
	throw new GhiModuleError(message, status, code, details);
};
const money = (value, label) => {
	const n = Number(value ?? 0);
	if (!Number.isFinite(n) || n < 0 || n > 999999999999.99)
		fail(`${label} debe ser un importe no negativo válido.`);
	return Math.round((n + Number.EPSILON) * 100) / 100;
};
const date = (value) => {
	if (
		typeof value !== "string" ||
		!/^\d{4}-\d{2}-\d{2}$/.test(value) ||
		Number.isNaN(Date.parse(`${value}T00:00:00Z`)) ||
		new Date(`${value}T00:00:00Z`).toISOString().slice(0, 10) !== value
	)
		fail("fecha_contable debe tener formato YYYY-MM-DD y ser válida.");
	return value;
};
const matches = (condition, context) => {
	if (!condition) return true;
	if (typeof condition !== "object" || Array.isArray(condition))
		fail(
			"La condición de una regla contable no tiene formato válido.",
			422,
			"INVALID_RULE_CONDITION",
		);
	// Condiciones declarativas seguras: igualdad, pertenencia y existencia de campos.
	for (const [key, expected] of Object.entries(condition)) {
		if (key === "campo") continue;
		if (key.endsWith("_in")) {
			const field = key.slice(0, -3);
			const actual = context[field];
			if (
				!Array.isArray(expected) ||
				!(Array.isArray(actual)
					? actual.some((value) => expected.map(String).includes(String(value)))
					: expected.map(String).includes(String(actual)))
			)
				return false;
		} else if (key.endsWith("_exists")) {
			const field = key.slice(0, -7);
			if (
				Boolean(context[field] != null && context[field] !== "") !==
				Boolean(expected)
			)
				return false;
		} else if (key === "tesoreria") {
			const roles = context.tesoreria_roles || context.tesoreria;
			if (Array.isArray(roles) ? !roles.includes(expected) : roles !== expected)
				return false;
		} else if (context[key] !== expected) return false;
	}
	return true;
};
const calculate = (detail, amounts) => {
	switch (detail.base_calculo) {
		case "IMPORTE_TOTAL":
			return money(amounts.importe_total, "importe_total");
		case "IMPORTE_NETO":
			return money(amounts.importe_neto, "importe_neto");
		case "IMPUESTO":
			return money(amounts.impuesto, "impuesto");
		case "IMPORTE_ORIGEN":
			return money(amounts.importe_origen, "importe_origen");
		case "PORCENTAJE": {
			const base = money(amounts.importe_total, "importe_total");
			return money(
				(base * Number(detail.porcentaje)) / 100,
				"resultado porcentual",
			);
		}
		default:
			fail(
				`Base de cálculo no soportada: ${detail.base_calculo}.`,
				422,
				"UNSUPPORTED_CALCULATION_BASE",
			);
	}
};

/** Genera un asiento BORRADOR a partir de la versión activa de una regla. Nunca contabiliza por sí solo. */
const generarAsiento = async (data, transaction = null) => {
	const codigo = String(data.codigo_evento || "")
		.trim()
		.toUpperCase();
	const operacion = String(data.tipo_operacion || "")
		.trim()
		.toUpperCase();
	if (!/^[A-Z][A-Z0-9_]{1,49}$/.test(codigo))
		fail("codigo_evento es obligatorio y debe ser válido.");
	if (!operacion) fail("tipo_operacion es obligatorio.");
	const fechaContable = date(data.fecha_contable);
	const usuarioId = Number(data.usuario_id);
	if (!Number.isSafeInteger(usuarioId) || usuarioId <= 0)
		fail("Usuario autenticado no válido.");
	const origenTipo =
		data.origen_tipo == null ? null : String(data.origen_tipo).trim();
	const origenId =
		data.origen_id == null ? null : String(data.origen_id).trim();
	if ((origenTipo && !origenId) || (!origenTipo && origenId))
		fail("origen_tipo y origen_id deben enviarse juntos.");
	const key =
		data.idempotency_key == null ? null : String(data.idempotency_key).trim();
	const amounts = {
		importe_total: money(data.importe_total, "importe_total"),
		importe_neto: money(data.importe_neto, "importe_neto"),
		impuesto: money(data.impuesto, "impuesto"),
		importe_origen: money(data.importe_origen, "importe_origen"),
	};
	if (amounts.importe_total <= 0)
		fail("importe_total debe ser mayor que cero.");

	const ownsConnection = !transaction;
	const db = transaction || (await pool.connect());
	try {
		if (ownsConnection) await db.query("BEGIN");
		if (key) {
			const existing = await db.query(
				`SELECT asiento_id FROM contabilidad.asiento_contable WHERE idempotency_key=$1 FOR UPDATE`,
				[key],
			);
			if (existing.rowCount) {
				const asiento = await getAsiento(db, existing.rows[0].asiento_id);
				if (ownsConnection) await db.query("COMMIT");
				return { ...asiento, reutilizado: true };
			}
		}
		if (origenTipo && origenId) {
			const existing = await db.query(
				`SELECT asiento_id FROM contabilidad.asiento_contable WHERE origen_tipo=$1 AND origen_id=$2 FOR UPDATE`,
				[origenTipo, origenId],
			);
			if (existing.rowCount) {
				const asiento = await getAsiento(db, existing.rows[0].asiento_id);
				if (ownsConnection) await db.query("COMMIT");
				return { ...asiento, reutilizado: true };
			}
		}
		const ruleResult = await db.query(
			`
      SELECT regla_id,codigo_evento,nombre,tipo_operacion,version
      FROM contabilidad.regla_contable
      WHERE codigo_evento=$1 AND tipo_operacion=$2 AND activo=TRUE
      ORDER BY version DESC FOR SHARE`,
			[codigo, operacion],
		);
		if (!ruleResult.rowCount)
			fail(
				`No existe una regla activa para ${codigo} (${operacion}).`,
				422,
				"ACTIVE_RULE_NOT_FOUND",
			);
		if (ruleResult.rowCount > 1)
			fail(
				`Hay más de una versión activa para ${codigo}; debe quedar una sola versión activa.`,
				409,
				"MULTIPLE_ACTIVE_RULES",
			);
		const rule = ruleResult.rows[0];
		const detailsResult = await db.query(
			`
      SELECT d.regla_detalle_id,d.cuenta_id,d.lado,d.orden,d.base_calculo,d.porcentaje,d.condicion,d.descripcion,
             c.codigo AS cuenta_codigo,c.activo AS cuenta_activa,c.acepta_movimientos,c.requiere_centro_costo
      FROM contabilidad.regla_contable_detalle d JOIN contabilidad.plan_cuenta c ON c.cuenta_id=d.cuenta_id
      WHERE d.regla_id=$1 AND d.activo=TRUE ORDER BY d.orden`,
			[rule.regla_id],
		);
		const context = {
			...data,
			...amounts,
			tipo_operacion: operacion,
			codigo_evento: codigo,
		};
		const selected = detailsResult.rows.filter((d) =>
			matches(d.condicion, context),
		);
		if (
			selected.length < 2 ||
			!selected.some((d) => d.lado === "DEBE") ||
			!selected.some((d) => d.lado === "HABER")
		)
			fail(
				"La regla no produjo al menos una línea DEBE y otra HABER; revise sus condiciones.",
				422,
				"RULE_WITHOUT_BALANCED_SIDES",
			);
		const centroCosto =
			data.centro_costo_id == null || data.centro_costo_id === ""
				? null
				: Number(data.centro_costo_id);
		if (
			centroCosto != null &&
			(!Number.isSafeInteger(centroCosto) || centroCosto <= 0)
		)
			fail("centro_costo_id no válido.");
		let centerActive = true;
		if (centroCosto != null) {
			const center = await db.query(
				"SELECT activo FROM contabilidad.centro_costo WHERE centro_costo_id=$1",
				[centroCosto],
			);
			centerActive = center.rowCount > 0 && center.rows[0].activo;
			if (!centerActive)
				fail(
					"El centro de costo no existe o está inactivo.",
					422,
					"INVALID_COST_CENTER",
				);
		}
		const lines = [];
		for (const d of selected) {
			if (!d.cuenta_activa || !d.acepta_movimientos)
				fail(
					`La cuenta ${d.cuenta_codigo} está inactiva o no acepta movimientos.`,
					422,
					"INVALID_RULE_ACCOUNT",
				);
			if (d.requiere_centro_costo && centroCosto == null)
				fail(
					`La cuenta ${d.cuenta_codigo} requiere centro de costo.`,
					422,
					"COST_CENTER_REQUIRED",
				);
			const amount = calculate(d, amounts);
			if (amount <= 0) continue;
			let cuentaId = d.cuenta_id;
			if (
				d.condicion &&
				typeof d.condicion === "object" &&
				d.condicion.tesoreria
			) {
				const role = d.condicion.tesoreria;
				const mapped = data.cuentas_contables_por_rol?.[role];
				if (mapped != null) cuentaId = Number(mapped);
				else if (
					data.cuenta_contable_tesoreria_id != null &&
					["CAJA", "BANCO"].includes(role)
				)
					cuentaId = Number(data.cuenta_contable_tesoreria_id);
				else
					fail(
						`No se pudo resolver la cuenta de tesorería para el rol ${role}.`,
						422,
						"TREASURY_ACCOUNT_UNRESOLVED",
					);
				const validAccount = await db.query(
					"SELECT activo,acepta_movimientos,requiere_centro_costo,codigo FROM contabilidad.plan_cuenta WHERE cuenta_id=$1",
					[cuentaId],
				);
				if (
					!validAccount.rowCount ||
					!validAccount.rows[0].activo ||
					!validAccount.rows[0].acepta_movimientos
				)
					fail(
						`La cuenta de tesorería ${role} no existe, está inactiva o no acepta movimientos.`,
						422,
						"INVALID_TREASURY_ACCOUNT",
					);
				if (validAccount.rows[0].requiere_centro_costo && centroCosto == null)
					fail(
						`La cuenta ${validAccount.rows[0].codigo} requiere centro de costo.`,
						422,
						"COST_CENTER_REQUIRED",
					);
			}
			lines.push({
				cuenta_id: cuentaId,
				centro_costo_id: centroCosto,
				numero_linea: lines.length + 1,
				descripcion: d.descripcion || data.descripcion || rule.nombre,
				debe: d.lado === "DEBE" ? amount : 0,
				haber: d.lado === "HABER" ? amount : 0,
			});
		}
		if (lines.length < 2)
			fail(
				"Los importes calculados no generan líneas suficientes para el asiento.",
				422,
				"INSUFFICIENT_JOURNAL_LINES",
			);
		const totalDebe =
			Math.round(lines.reduce((s, x) => s + x.debe, 0) * 100) / 100;
		const totalHaber =
			Math.round(lines.reduce((s, x) => s + x.haber, 0) * 100) / 100;
		if (totalDebe <= 0 || totalDebe !== totalHaber)
			fail(
				`La regla genera un asiento descuadrado (DEBE ${totalDebe.toFixed(2)} / HABER ${totalHaber.toFixed(2)}).`,
				422,
				"UNBALANCED_GENERATED_ENTRY",
				{ debe: totalDebe.toFixed(2), haber: totalHaber.toFixed(2) },
			);
		const period = await db.query(
			`SELECT periodo_id,estado,fecha_inicio,fecha_fin FROM contabilidad.periodo_contable WHERE $1::date BETWEEN fecha_inicio AND fecha_fin FOR UPDATE`,
			[fechaContable],
		);
		if (!period.rowCount)
			fail(
				"No existe un periodo contable para la fecha indicada.",
				422,
				"ACCOUNTING_PERIOD_NOT_FOUND",
			);
		if (period.rowCount > 1)
			fail(
				"Hay periodos contables superpuestos para la fecha indicada.",
				409,
				"OVERLAPPING_ACCOUNTING_PERIODS",
			);
		if (period.rows[0].estado !== "ABIERTO")
			fail(
				"El periodo contable está cerrado.",
				409,
				"ACCOUNTING_PERIOD_CLOSED",
			);
		const number = await db.query(
			"SELECT COALESCE(MAX(numero_asiento),0)+1 AS numero FROM contabilidad.asiento_contable WHERE periodo_id=$1",
			[period.rows[0].periodo_id],
		);
		const header = await db.query(
			`INSERT INTO contabilidad.asiento_contable
      (periodo_id,regla_id,regla_version,numero_asiento,fecha_contable,fecha_origen,tipo_asiento,origen_tipo,origen_id,idempotency_key,descripcion,estado,usuario_id)
      VALUES($1,$2,$3,$4,$5,$6,'NORMAL',$7,$8,$9,$10,'BORRADOR',$11) RETURNING asiento_id`,
			[
				period.rows[0].periodo_id,
				rule.regla_id,
				rule.version,
				number.rows[0].numero,
				fechaContable,
				data.fecha_origen || null,
				origenTipo,
				origenId,
				key,
				data.descripcion || rule.nombre,
				usuarioId,
			],
		);
		for (const line of lines)
			await db.query(
				`INSERT INTO contabilidad.asiento_detalle(asiento_id,cuenta_id,centro_costo_id,numero_linea,descripcion,debe,haber)
      VALUES($1,$2,$3,$4,$5,$6,$7)`,
				[
					header.rows[0].asiento_id,
					line.cuenta_id,
					line.centro_costo_id,
					line.numero_linea,
					line.descripcion,
					line.debe.toFixed(2),
					line.haber.toFixed(2),
				],
			);
		const result = await getAsiento(db, header.rows[0].asiento_id);
		if (ownsConnection) await db.query("COMMIT");
		return result;
	} catch (error) {
		if (ownsConnection) await db.query("ROLLBACK");
		throw error;
	} finally {
		if (ownsConnection) db.release();
	}
};
const getAsiento = async (db, id) => {
	const h = await db.query(
		`SELECT a.*,p.nombre AS periodo_nombre FROM contabilidad.asiento_contable a JOIN contabilidad.periodo_contable p ON p.periodo_id=a.periodo_id WHERE a.asiento_id=$1`,
		[id],
	);
	if (!h.rowCount) return null;
	const d = await db.query(
		`SELECT d.asiento_detalle_id,d.cuenta_id,c.codigo AS cuenta_codigo,c.nombre AS cuenta_nombre,d.centro_costo_id,d.numero_linea,d.descripcion,d.debe,d.haber FROM contabilidad.asiento_detalle d JOIN contabilidad.plan_cuenta c ON c.cuenta_id=d.cuenta_id WHERE d.asiento_id=$1 ORDER BY d.numero_linea`,
		[id],
	);
	const debe = d.rows.reduce((s, x) => s + Number(x.debe), 0),
		haber = d.rows.reduce((s, x) => s + Number(x.haber), 0);
	return {
		...h.rows[0],
		detalles: d.rows,
		totales: {
			debe: debe.toFixed(2),
			haber: haber.toFixed(2),
			diferencia: (debe - haber).toFixed(2),
		},
	};
};
module.exports = { generarAsiento };

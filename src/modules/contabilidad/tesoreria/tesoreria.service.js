const GhiModuleError = require("../../configuracion-contable/errors");
const repository = require("../tesoreria/tesoreria.repository");
const id = (value, label) => {
	const n = Number(value);
	if (!Number.isSafeInteger(n) || n <= 0)
		throw new GhiModuleError(`${label} no es válido.`, 422, "INVALID_ID");
	return n;
};
const importe = (value) => {
	const n = Number(value);
	if (!Number.isFinite(n) || n <= 0 || Math.round(n * 100) !== n * 100)
		throw new GhiModuleError(
			"El importe debe ser mayor que cero y tener máximo dos decimales.",
			422,
			"INVALID_AMOUNT",
		);
	return n.toFixed(2);
};
const listarCuentas = (q) => {
	if (q.activo !== undefined && !["true", "false"].includes(String(q.activo)))
		throw new GhiModuleError("El filtro activo debe ser true o false.");
	if (q.tipo && !["CAJA", "BANCO"].includes(q.tipo))
		throw new GhiModuleError("El tipo debe ser CAJA o BANCO.");
	return repository.listarCuentas({
		activo: q.activo === undefined ? undefined : q.activo === "true",
		tipo: q.tipo,
	});
};
const listarMetodosPago = () => repository.listarMetodosPago();
const listarMovimientos = (q) =>
	repository.listarMovimientos({
		cuenta_tesoreria_id: q.cuenta_tesoreria_id
			? id(q.cuenta_tesoreria_id, "La cuenta")
			: undefined,
		fecha_desde: q.fecha_desde,
		fecha_hasta: q.fecha_hasta,
		tipo_movimiento: q.tipo_movimiento,
		estado: q.estado,
	});
const registrarMovimientoManual = (body = {}, usuarioId) => {
	const user = id(usuarioId, "El usuario autenticado");
	if (!["INGRESO", "EGRESO"].includes(body.tipo_movimiento))
		throw new GhiModuleError(
			"El tipo de movimiento debe ser INGRESO o EGRESO.",
		);
	if (!body.descripcion || !String(body.descripcion).trim())
		throw new GhiModuleError("La descripción es obligatoria.");
	if (String(body.descripcion).length > 1000)
		throw new GhiModuleError("La descripción admite hasta 1000 caracteres.");
	return repository.registrarMovimientoManual(
		{
			...body,
			cuenta_tesoreria_id: id(body.cuenta_tesoreria_id, "La cuenta"),
			metodo_pago_id: id(body.metodo_pago_id, "El método de pago"),
			importe: importe(body.importe),
		},
		user,
	);
};
const registrarTransferencia = (body = {}, usuarioId) => {
	const user = id(usuarioId, "El usuario autenticado");
	if (!body.motivo || !String(body.motivo).trim())
		throw new GhiModuleError("El motivo de la transferencia es obligatorio.");
	return repository.registrarTransferencia(
		{
			...body,
			cuenta_origen_id: id(body.cuenta_origen_id, "La cuenta de origen"),
			cuenta_destino_id: id(body.cuenta_destino_id, "La cuenta de destino"),
			importe: importe(body.importe),
		},
		user,
	);
};
module.exports = {
	listarCuentas,
	listarMetodosPago,
	listarMovimientos,
	registrarMovimientoManual,
	registrarTransferencia,
};

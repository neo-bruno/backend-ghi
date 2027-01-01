const service = require("../tesoreria/tesoreria.service");
const responder = (res, error) =>
	res
		.status(error.statusCode || 500)
		.json({
			success: false,
			message: error.statusCode ? error.message : "Error interno del servidor.",
			code: error.code || "INTERNAL_ERROR",
			details: error.details || undefined,
		});
const ejecutar =
	(fn, status = 200, message) =>
	async (req, res) => {
		try {
			const data = await fn(req);
			return res
				.status(status)
				.json({
					success: true,
					...(message ? { message } : {}),
					...(Array.isArray(data) ? { total: data.length } : {}),
					data,
				});
		} catch (error) {
			console.error("[GHI Tesorería]", error);
			return responder(res, error);
		}
	};
module.exports = {
	listarCuentas: ejecutar((req) => service.listarCuentas(req.query)),
	listarMetodosPago: ejecutar(() => service.listarMetodosPago()),
	listarMovimientos: ejecutar((req) => service.listarMovimientos(req.query)),
	registrarMovimientoManual: ejecutar(
		(req) =>
			service.registrarMovimientoManual(req.body, req.usuario?.usuario_id),
		201,
		"Movimiento registrado correctamente.",
	),
	registrarTransferencia: ejecutar(
		(req) => service.registrarTransferencia(req.body, req.usuario?.usuario_id),
		201,
		"Transferencia registrada correctamente.",
	),
};

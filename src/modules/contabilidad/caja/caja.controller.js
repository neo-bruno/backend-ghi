// ============================================================
// CONTROLLER: MÓDULO CAJA
// GHI - Gestión Hotelera Itzel
// ============================================================

const cajaService = require("./caja.service");

// ============================================================
// UTILIDADES
// ============================================================

const responderError = (res, error) => {
	console.error("Error en módulo Caja:", error);

	return res.status(error.statusCode || 500).json({
		exito: false,
		mensaje:
			error.statusCode && error.statusCode < 500
				? error.message
				: "Ocurrió un error interno al procesar la operación de Caja.",
	});
};

const obtenerUsuarioId = (req) => {
	const usuarioId = Number(req.usuario?.usuario_id);

	if (!Number.isSafeInteger(usuarioId) || usuarioId <= 0) {
		const error = new Error("No se pudo identificar al usuario autenticado.");

		error.statusCode = 401;
		throw error;
	}

	return usuarioId;
};

const validarId = (valor, nombre) => {
	const id = Number(valor);

	if (!Number.isSafeInteger(id) || id <= 0) {
		const error = new Error(`${nombre} no es válido.`);

		error.statusCode = 400;
		throw error;
	}

	return id;
};

// ============================================================
// CONFIGURACIÓN QR
// ============================================================

const consultarConfiguracionQr = async (req, res) => {
	try {
		obtenerUsuarioId(req);

		const resultado = await cajaService.consultarConfiguracionQr();

		return res.status(200).json(resultado);
	} catch (error) {
		return responderError(res, error);
	}
};

const actualizarConfiguracionQr = async (req, res) => {
	try {
		const usuarioId = obtenerUsuarioId(req);

		const cuentaBancariaId = validarId(
			req.body?.cuenta_bancaria_qr_id,
			"Cuenta bancaria QR",
		);

		const resultado = await cajaService.actualizarConfiguracionQr(
			cuentaBancariaId,
			usuarioId,
		);

		return res.status(200).json(resultado);
	} catch (error) {
		return responderError(res, error);
	}
};

// ============================================================
// LISTAR CAJAS DISPONIBLES
// ============================================================

const listarCajasDisponibles = async (req, res) => {
	try {
		obtenerUsuarioId(req);

		const resultado = await cajaService.listarCajasDisponibles();

		return res.status(200).json(resultado);
	} catch (error) {
		return responderError(res, error);
	}
};

// ============================================================
// ABRIR CAJA
// ============================================================

const abrirCaja = async (req, res) => {
	try {
		const usuarioId = obtenerUsuarioId(req);

		const datos = req.body || {};

		const cajaId = validarId(datos.caja_id, "Caja");

		if (
			datos.monto_inicial === undefined ||
			datos.monto_inicial === null ||
			datos.monto_inicial === ""
		) {
			const error = new Error("Debe indicar el monto inicial de efectivo.");

			error.statusCode = 400;
			throw error;
		}

		const resultado = await cajaService.abrirCaja(
			{
				...datos,
				caja_id: cajaId,
			},
			usuarioId,
		);

		return res.status(201).json(resultado);
	} catch (error) {
		return responderError(res, error);
	}
};

// ============================================================
// CONSULTAR CAJA ACTUAL
// ============================================================

const consultarCajaActual = async (req, res) => {
	try {
		const usuarioId = obtenerUsuarioId(req);

		const resultado = await cajaService.consultarCajaActual(usuarioId);

		return res.status(200).json(resultado);
	} catch (error) {
		return responderError(res, error);
	}
};

// ============================================================
// CERRAR CAJA
// ============================================================

const cerrarCaja = async (req, res) => {
	try {
		const usuarioId = obtenerUsuarioId(req);

		const datos = req.body || {};

		const aperturaId = validarId(datos.apertura_id, "Apertura");

		if (
			datos.monto_contado === undefined ||
			datos.monto_contado === null ||
			datos.monto_contado === ""
		) {
			const error = new Error(
				"Debe indicar el efectivo contado para cerrar la caja.",
			);

			error.statusCode = 400;
			throw error;
		}

		if (
			datos.monto_contado_qr === undefined ||
			datos.monto_contado_qr === null ||
			datos.monto_contado_qr === ""
		) {
			const error = new Error(
				"Debe indicar el saldo QR contado para cerrar la caja.",
			);

			error.statusCode = 400;
			throw error;
		}

		const resultado = await cajaService.cerrarCaja(
			{
				...datos,
				apertura_id: aperturaId,
			},
			usuarioId,
		);

		return res.status(200).json(resultado);
	} catch (error) {
		return responderError(res, error);
	}
};

// ============================================================
// HISTORIAL DE APERTURAS Y CIERRES
// ============================================================

const listarHistorialAperturas = async (req, res) => {
	try {
		obtenerUsuarioId(req);

		const filtros = {
			caja_id: req.query.caja_id,
			desde: req.query.desde,
			hasta: req.query.hasta,
			pagina: req.query.pagina,
			limite: req.query.limite,
		};

		const resultado = await cajaService.listarHistorialAperturas(filtros);

		return res.status(200).json(resultado);
	} catch (error) {
		return responderError(res, error);
	}
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	consultarConfiguracionQr,
	actualizarConfiguracionQr,

	listarCajasDisponibles,
	abrirCaja,
	consultarCajaActual,
	cerrarCaja,

	listarHistorialAperturas,
};

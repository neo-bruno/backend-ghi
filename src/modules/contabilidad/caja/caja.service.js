// ============================================================
// SERVICE: MÓDULO CAJA
// GHI - Gestión Hotelera Itzel
// ============================================================

const { pool } = require("../../../config/database");
const cajaRepository = require("./caja.repository");

// ============================================================
// UTILIDADES
// ============================================================

const lanzar = (mensaje, statusCode = 400) => {
	const error = new Error(mensaje);
	error.statusCode = statusCode;
	throw error;
};

const conTransaccion = async (trabajo) => {
	const client = await pool.connect();
	let transaccionIniciada = false;

	try {
		await client.query("BEGIN");
		transaccionIniciada = true;

		const resultado = await trabajo(client);

		await client.query("COMMIT");
		transaccionIniciada = false;

		return resultado;
	} catch (error) {
		if (transaccionIniciada) {
			try {
				await client.query("ROLLBACK");
			} catch (errorRollback) {
				console.error(
					"Error al revertir la transacción de Caja:",
					errorRollback,
				);
			}
		}

		throw error;
	} finally {
		client.release();
	}
};

// ------------------------------------------------------------
// VALIDACIONES
// ------------------------------------------------------------

const validarUsuarioActivo = async (client, usuarioId) => {
	const { rowCount } = await client.query(
		`SELECT 1
     FROM comun.usuario
     WHERE usuario_id = $1
       AND activo = TRUE`,
		[usuarioId],
	);

	if (!rowCount) {
		lanzar("El usuario responsable no existe o está inactivo.", 403);
	}
};

const validarId = (valor, nombre = "Identificador") => {
	const id = Number(valor);

	if (!Number.isSafeInteger(id) || id <= 0) {
		lanzar(`${nombre} no es válido.`);
	}

	return id;
};

const validarImporte = (valor, nombre) => {
	if (
		valor === undefined ||
		valor === null ||
		valor === "" ||
		!/^\d{1,12}(\.\d{1,2})?$/.test(String(valor).trim())
	) {
		lanzar(`${nombre} debe ser un importe válido con máximo dos decimales.`);
	}

	const importe = Number(valor);

	if (!Number.isFinite(importe) || importe < 0) {
		lanzar(`${nombre} no puede ser negativo.`);
	}

	return importe.toFixed(2);
};

// Trabajar en centavos evita errores de precisión al sumar importes.
const aCentavos = (valor) => {
	const numero = Number(valor || 0);
	return Math.round(numero * 100);
};

const desdeCentavos = (valor) => {
	return (valor / 100).toFixed(2);
};

// ============================================================
// CONFIGURACIÓN QR
// ============================================================

const consultarConfiguracionQr = async () => {
	const client = await pool.connect();

	try {
		const [configuracion, cuentas] = await Promise.all([
			cajaRepository.consultarConfiguracionQr(client),
			cajaRepository.listarCuentasBancariasQr(client),
		]);

		return {
			exito: true,
			data: {
				configuracion,
				cuentas_disponibles: cuentas,
			},
		};
	} finally {
		client.release();
	}
};

const actualizarConfiguracionQr = async (cuentaBancariaId, usuarioId) => {
	const cuentaId = validarId(cuentaBancariaId, "Cuenta bancaria QR");

	return conTransaccion(async (client) => {
		await validarUsuarioActivo(client, usuarioId);
		
		const cuenta = await cajaRepository.consultarCuentaBancariaQrValida(
			client,
			cuentaId,
		);

		if (!cuenta) {
			lanzar("La cuenta bancaria seleccionada no existe.", 404);
		}

		if (
			!cuenta.cuenta_activa ||
			!cuenta.tesoreria_activa ||
			cuenta.tipo_tesoreria !== "BANCO" ||
			cuenta.moneda !== "BOB"
		) {
			lanzar(
				"La cuenta QR debe estar activa, vinculada a una cuenta de tesorería BANCO activa y operar en BOB.",
			);
		}

		const configuracion = await cajaRepository.guardarConfiguracionQr(
			client,
			cuentaId,
			usuarioId,
		);

		return {
			exito: true,
			mensaje: "Cuenta QR configurada correctamente.",
			data: configuracion,
		};
	});
};

// ============================================================
// APERTURA DE CAJA
// ============================================================

const abrirCaja = async (datos, usuarioId) => {
	const cajaId = validarId(datos.caja_id, "Caja");

	const montoInicial = validarImporte(
		datos.monto_inicial,
		"Monto inicial de efectivo",
	);

	const montoInicialQr = validarImporte(
		datos.monto_inicial_qr ?? 0,
		"Monto inicial QR",
	);

	return conTransaccion(async (client) => {
		await validarUsuarioActivo(client, usuarioId);

		// Bloquea la caja para evitar aperturas simultáneas.
		const caja = await cajaRepository.consultarCajaParaApertura(client, cajaId);

		if (!caja) {
			lanzar("La caja solicitada no existe.", 404);
		}

		if (!caja.activo) {
			lanzar("La caja se encuentra inactiva.");
		}

		const aperturaActiva = await cajaRepository.consultarAperturaActiva(
			client,
			cajaId,
		);

		if (aperturaActiva) {
			lanzar(
				"La caja ya tiene una apertura activa. Debe cerrarse antes de iniciar otro turno.",
				409,
			);
		}

		// La cuenta QR debe estar configurada previamente.
		const configuracion = await cajaRepository.consultarConfiguracionQr(client);

		if (!configuracion) {
			lanzar(
				"Primero debe configurar la cuenta bancaria que recibirá los pagos QR.",
				409,
			);
		}

		const anterior = await cajaRepository.consultarUltimaApertura(
			client,
			cajaId,
		);

		const apertura = await cajaRepository.crearApertura(client, {
			caja_id: cajaId,
			usuario_id: usuarioId,
			apertura_anterior_id: anterior?.apertura_id || null,

			cuenta_bancaria_qr_id: configuracion.cuenta_bancaria_qr_id,

			monto_inicial: montoInicial,
			monto_inicial_qr: montoInicialQr,
			observaciones: datos.observaciones || null,
		});

		return {
			exito: true,
			mensaje: "Apertura de caja registrada correctamente.",
			data: apertura,
		};
	});
};

// ============================================================
// CONSULTAR CAJA ACTUAL
// ============================================================

const consultarCajaActual = async (usuarioId) => {
	if (!usuarioId) {
		lanzar("No se identificó al usuario autenticado.", 401);
	}

	const client = await pool.connect();

	try {
		const apertura = await cajaRepository.consultarAperturaActivaUsuario(
			client,
			usuarioId,
		);

		if (!apertura) {
			return {
				exito: true,
				data: {
					apertura: null,
					movimientos: [],
					resumen: {
						efectivo: {
							inicial: "0.00",
							ingresos: "0.00",
							egresos: "0.00",
							saldo: "0.00",
						},
						qr: {
							inicial: "0.00",
							ingresos: "0.00",
							egresos: "0.00",
							saldo: "0.00",
						},
					},
				},
			};
		}

		const movimientos = await cajaRepository.listarMovimientosApertura(
			client,
			apertura.apertura_id,
		);

		const resumen = {
			efectivo: {
				inicial: apertura.monto_inicial,
				ingresos: "0.00",
				egresos: "0.00",
				saldo: apertura.monto_inicial,
			},
			qr: {
				inicial: apertura.monto_inicial_qr,
				ingresos: "0.00",
				egresos: "0.00",
				saldo: apertura.monto_inicial_qr,
			},
		};

		const efectivoId = Number(apertura.cuenta_efectivo_id);
		const qrId = Number(apertura.cuenta_qr_tesoreria_id);

		let efectivoIngresos = 0;
		let efectivoEgresos = 0;

		let qrIngresos = 0;
		let qrEgresos = 0;

		for (const movimiento of movimientos) {
			const cuentaId = Number(movimiento.cuenta_tesoreria_id);

			const importe = aCentavos(movimiento.importe);

			let grupo = null;

			if (cuentaId === efectivoId) {
				grupo = "efectivo";
			} else if (qrId && cuentaId === qrId) {
				grupo = "qr";
			}

			// No incorporar movimientos de otras cuentas.
			if (!grupo) continue;

			if (grupo === "efectivo") {
				if (movimiento.tipo_movimiento === "INGRESO") {
					efectivoIngresos += importe;
				}

				if (movimiento.tipo_movimiento === "EGRESO") {
					efectivoEgresos += importe;
				}
			}

			if (grupo === "qr") {
				if (movimiento.tipo_movimiento === "INGRESO") {
					qrIngresos += importe;
				}

				if (movimiento.tipo_movimiento === "EGRESO") {
					qrEgresos += importe;
				}
			}
		}

		const efectivoInicial = aCentavos(apertura.monto_inicial);

		const qrInicial = aCentavos(apertura.monto_inicial_qr);

		resumen.efectivo.ingresos = desdeCentavos(efectivoIngresos);

		resumen.efectivo.egresos = desdeCentavos(efectivoEgresos);

		resumen.efectivo.saldo = desdeCentavos(
			efectivoInicial + efectivoIngresos - efectivoEgresos,
		);

		resumen.qr.ingresos = desdeCentavos(qrIngresos);

		resumen.qr.egresos = desdeCentavos(qrEgresos);

		resumen.qr.saldo = desdeCentavos(qrInicial + qrIngresos - qrEgresos);

		return {
			exito: true,
			data: {
				apertura,
				movimientos,
				resumen,
			},
		};
	} finally {
		client.release();
	}
};

// ============================================================
// CIERRE DE CAJA
// ============================================================

const cerrarCaja = async (datos, usuarioId) => {
	const aperturaId = validarId(datos.apertura_id, "Apertura");

	const montoContado = validarImporte(
		datos.monto_contado,
		"Monto contado de efectivo",
	);

	const montoContadoQr = validarImporte(
		datos.monto_contado_qr,
		"Monto contado QR",
	);

	return conTransaccion(async (client) => {
		await validarUsuarioActivo(client, usuarioId);

		// Bloquea la apertura durante todo el cierre.
		const apertura = await cajaRepository.consultarAperturaParaCierre(
			client,
			aperturaId,
			usuarioId,
		);

		if (!apertura) {
			lanzar("No se encontró una apertura de caja asignada al usuario.", 404);
		}

		if (apertura.estado !== "ABIERTA" || apertura.fecha_cierre) {
			lanzar("La apertura ya está cerrada o no se encuentra disponible.", 409);
		}

		if (!apertura.cuenta_qr_tesoreria_id) {
			lanzar(
				"La apertura no tiene una cuenta QR histórica asociada. No se puede cerrar con seguridad.",
				409,
			);
		}

		// Calcula los saldos desde los movimientos confirmados.
		const saldos = await cajaRepository.calcularSaldosApertura(
			client,
			apertura,
		);

		const esperadoEfectivo = saldos.esperado_efectivo;
		const esperadoQr = saldos.esperado_qr;

		if (
			esperadoEfectivo === null ||
			esperadoQr === null ||
			aCentavos(esperadoEfectivo) < 0 ||
			aCentavos(esperadoQr) < 0
		) {
			lanzar(
				"El saldo esperado no puede ser negativo. Revise los movimientos confirmados.",
				409,
			);
		}

		const cierre = await cajaRepository.cerrarApertura(client, {
			apertura_id: aperturaId,

			monto_esperado: esperadoEfectivo,
			monto_contado: montoContado,

			monto_esperado_qr: esperadoQr,
			monto_contado_qr: montoContadoQr,

			observaciones: datos.observaciones || null,
		});

		if (!cierre) {
			lanzar(
				"No fue posible cerrar la apertura. Es posible que otro proceso haya cerrado el turno.",
				409,
			);
		}

		return {
			exito: true,
			mensaje: "Turno de caja cerrado correctamente.",
			data: cierre,
		};
	});
};

// ============================================================
// CAJAS DISPONIBLES
// ============================================================

const listarCajasDisponibles = async () => {
	const client = await pool.connect();

	try {
		const cajas = await cajaRepository.listarCajasDisponibles(client);

		return {
			exito: true,
			data: cajas,
		};
	} finally {
		client.release();
	}
};

// ============================================================
// HISTORIAL DE APERTURAS Y CIERRES
// ============================================================

const listarHistorialAperturas = async (filtros = {}) => {
	const client = await pool.connect();

	try {
		let cajaId = null;

		if (
			filtros.caja_id !== undefined &&
			filtros.caja_id !== null &&
			filtros.caja_id !== ""
		) {
			cajaId = validarId(filtros.caja_id, "Caja");
		}

		const limite = Math.min(Math.max(Number(filtros.limite) || 25, 1), 100);

		const pagina = Math.max(Number(filtros.pagina) || 1, 1);

		const desde = filtros.desde || null;
		const hasta = filtros.hasta || null;

		if (desde && !/^\d{4}-\d{2}-\d{2}$/.test(desde)) {
			lanzar("La fecha inicial no tiene un formato válido.");
		}

		if (hasta && !/^\d{4}-\d{2}-\d{2}$/.test(hasta)) {
			lanzar("La fecha final no tiene un formato válido.");
		}

		if (desde && hasta && desde > hasta) {
			lanzar("La fecha inicial no puede ser posterior a la fecha final.");
		}

		const filas = await cajaRepository.listarHistorialAperturas(client, {
			caja_id: cajaId,
			desde,
			hasta,
			limite,
			offset: (pagina - 1) * limite,
		});

		return {
			exito: true,
			data: filas,
			paginacion: {
				pagina,
				limite,
				registros: filas.length,
			},
		};
	} finally {
		client.release();
	}
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	consultarConfiguracionQr,
	actualizarConfiguracionQr,

	abrirCaja,
	consultarCajaActual,
	cerrarCaja,

	listarCajasDisponibles,
	listarHistorialAperturas,
};

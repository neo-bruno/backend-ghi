const { pool } = require("../../../config/database");

const anticiposRepository = require("./anticipos.repository");
const motorContable = require("../../contabilidad/asientos/motorContable.service");

const generarDescripcionAnticipo = (reserva, numeroPago) => {
	return [
		`ANTICIPO ${reserva.codigo_reserva}`,
		reserva.huesped,
		`HAB. ${reserva.numero_habitacion} - ${reserva.nombre_habitacion}`,
		`${reserva.fecha_inicial} AL ${reserva.fecha_final}`,
		`PAGO #${numeroPago}`,
	].join(" | ");
};

const registrarAnticipo = async (datos, usuarioId, clientExterno = null) => {
	const {
		reserva_id,
		metodo_pago_id,
		importe,
		referencia = null,
		comprobante_url = null,
		observaciones = null,
	} = datos;

	// --------------------------------------------------
	// 1. VALIDACIONES INICIALES
	// --------------------------------------------------

	if (!Number.isInteger(Number(reserva_id)) || Number(reserva_id) <= 0) {
		const error = new Error("La reserva indicada no es válida.");
		error.statusCode = 400;
		throw error;
	}

	if (
		!Number.isInteger(Number(metodo_pago_id)) ||
		Number(metodo_pago_id) <= 0
	) {
		const error = new Error("El método de pago no es válido.");
		error.statusCode = 400;
		throw error;
	}

	const importeTexto = String(importe ?? "").trim();

	if (!/^\d+(\.\d{1,2})?$/.test(importeTexto)) {
		const error = new Error("El importe debe ser un valor monetario válido.");
		error.statusCode = 400;
		throw error;
	}

	if (Number(importeTexto) <= 0) {
		const error = new Error("El importe debe ser mayor a cero.");
		error.statusCode = 400;
		throw error;
	}

	// La referencia se normaliza y se valida según el método de pago.

	const administraTransaccion = !clientExterno;
	const client = clientExterno || (await pool.connect());

	try {
		if (administraTransaccion) await client.query("BEGIN");

		// --------------------------------------------------
		// 2. BLOQUEAR Y VERIFICAR LA RESERVA
		// --------------------------------------------------

		// --------------------------------------------------
		// 2. BLOQUEAR Y VALIDAR LA RESERVA
		// --------------------------------------------------

		const reserva = await anticiposRepository.consultarReserva(
			client,
			Number(reserva_id),
		);

		if (!reserva) {
			const error = new Error("La reserva indicada no existe.");
			error.statusCode = 404;
			throw error;
		}

		if (!["PENDIENTE", "CONFIRMADA"].includes(reserva.estado)) {
			const error = new Error(
				"No se pueden registrar anticipos para reservas que no estén pendientes o confirmadas.",
			);
			error.statusCode = 409;
			throw error;
		}

		if (reserva.condicion !== "HABILITADO") {
			const error = new Error(
				"La reserva no está habilitada para recibir anticipos.",
			);
			error.statusCode = 409;
			throw error;
		}

		// --------------------------------------------------
		// 3. VALIDAR MÉTODO DE PAGO Y REFERENCIA
		// --------------------------------------------------

		const metodoPago = await anticiposRepository.consultarMetodoPago(
			client,
			Number(metodo_pago_id),
		);

		if (!metodoPago) {
			const error = new Error("El método de pago no existe o está inactivo.");
			error.statusCode = 400;
			throw error;
		}

		if (!["EFECTIVO", "QR"].includes(metodoPago.codigo)) {
			const error = new Error(
				"Para registrar anticipos solamente se permite EFECTIVO o QR.",
			);
			error.statusCode = 400;
			throw error;
		}

		const referenciaTexto = referencia == null ? null : String(referencia).trim() || null;

		// QR siempre exige referencia.
		const requiereReferencia = metodoPago.codigo === "QR" || metodoPago.requiere_referencia === true;

		if (requiereReferencia && !referenciaTexto) {
			const error = new Error(
				metodoPago.codigo === "QR"
					? "Para registrar un pago por QR debes ingresar el número de referencia u operación."
					: `El método de pago ${metodoPago.nombre} requiere una referencia.`,
			);

			error.statusCode = 400;
			throw error;
		}

		// --------------------------------------------------
		// 4. CONSULTAR Y BLOQUEAR APERTURA ACTIVA
		// --------------------------------------------------

		const apertura = await anticiposRepository.consultarAperturaActiva(
			client,
			usuarioId,
			metodoPago.codigo,
		);

		// --------------------------------------------------
		// 5. RESOLVER CUENTA DE TESORERÍA DESDE LA APERTURA
		// --------------------------------------------------

		const tipoEsperado = metodoPago.codigo === "EFECTIVO" ? "CAJA" : "BANCO";

		const cuentaTesoreria = await anticiposRepository.consultarCuentaTesoreria(
			client,
			apertura.cuenta_tesoreria_id,
			tipoEsperado,
		);

		// --------------------------------------------------
		// 6. OBTENER NÚMERO DE PAGO
		// --------------------------------------------------
		const numeroPago = await anticiposRepository.obtenerNumeroPago(
			client,
			Number(reserva_id),
		);

		const datosReservaDescripcion =
			await anticiposRepository.consultarDatosDescripcionReserva(
				client,
				Number(reserva_id),
			);

		const descripcionAnticipo = generarDescripcionAnticipo(
			datosReservaDescripcion,
			numeroPago,
		);

		// --------------------------------------------------
		// 7. CREAR PAGO EN GHI
		// --------------------------------------------------

		const pago = await anticiposRepository.crearPago(client, {
			reserva_id: Number(reserva_id),
			usuario_id: usuarioId,
			metodo_pago_id: Number(metodo_pago_id),
			numero_pago: numeroPago,
			importe: importeTexto,
			referencia: referenciaTexto,
			comprobante_url,
			observaciones,
		});

		// --------------------------------------------------
		// 8. CREAR DETALLE DEL PAGO
		// --------------------------------------------------

		const detalle = await anticiposRepository.crearDetallePago(client, {
			pago_id: pago.pago_id,
			concepto: "ANTICIPO DE RESERVA",
			importe: importeTexto,
		});

		// --------------------------------------------------
		// 9. CREAR ANTICIPO
		// --------------------------------------------------

		const anticipo = await anticiposRepository.crearAnticipo(client, {
			pago_id: pago.pago_id,
			reserva_id: Number(reserva_id),
			importe: importeTexto,
		});

		// --------------------------------------------------
		// 10. MOVIMIENTO INFORMATIVO EN GHI
		// --------------------------------------------------

		const movimiento = await anticiposRepository.crearMovimientoCuenta(client, {
			pago_id: pago.pago_id,
			anticipo_id: anticipo.anticipo_id,
			concepto: "ANTICIPO DE RESERVA",
			importe: importeTexto,
			observaciones,
			usuario_id: usuarioId,
		});

		// --------------------------------------------------
		// 11. MOVIMIENTO FINANCIERO EN TESORERÍA GHI
		// --------------------------------------------------
		const movimientoTesoreria =
			await anticiposRepository.crearMovimientoTesoreria(client, {
				cuenta_tesoreria_id: cuentaTesoreria.cuenta_tesoreria_id,
				metodo_pago_id: Number(metodo_pago_id),
				apertura_id: apertura?.apertura_id ?? null,
				pago_id: pago.pago_id,
				importe: importeTexto,
				referencia: referenciaTexto,
				descripcion: descripcionAnticipo,
				usuario_id: usuarioId,
			});

		// --------------------------------------------------
		// 12. GENERAR ASIENTO CONTABLE BORRADOR (MISMA TRANSACCIÓN)
		// --------------------------------------------------

		if (!cuentaTesoreria.cuenta_contable_id) {
			const error = new Error(
				"La cuenta de Tesorería no tiene una cuenta contable asociada.",
			);
			error.statusCode = 409;
			throw error;
		}

		const fechaResult = await client.query(
			"SELECT CURRENT_DATE::text AS fecha_contable",
		);
		const codigoEvento =
			tipoEsperado === "CAJA"
				? "RECIBIR_ANTICIPO_CAJA"
				: "RECIBIR_ANTICIPO_BANCO";

		const asiento = await motorContable.generarAsiento(
			{
				codigo_evento: codigoEvento,
				tipo_operacion: "ANTICIPO",
				fecha_contable: fechaResult.rows[0].fecha_contable,
				fecha_origen: fechaResult.rows[0].fecha_contable,
				usuario_id: usuarioId,
				importe_total: importeTexto,
				importe_neto: importeTexto,
				impuesto: 0,
				importe_origen: importeTexto,
				descripcion: `ANTICIPO RESERVA ${reserva_id} - PAGO ${numeroPago}`,
				origen_tipo: "ANTICIPO_RESERVA",
				origen_id: String(anticipo.anticipo_id),
				idempotency_key: `ANTICIPO_RESERVA_${anticipo.anticipo_id}`,
				cuentas_contables_por_rol: {
					[tipoEsperado]: Number(cuentaTesoreria.cuenta_contable_id),
				},
				tesoreria: tipoEsperado,
			},
			client,
		);

		// --------------------------------------------------
		// 13. CONFIRMAR TRANSACCIÓN
		// --------------------------------------------------

		if (administraTransaccion) await client.query("COMMIT");

		return {
			pago,
			detalle,
			anticipo,
			movimiento,
			movimiento_tesoreria: movimientoTesoreria,
			asiento_contable: asiento,
		};
	} catch (error) {
		if (administraTransaccion) await client.query("ROLLBACK");
		throw error;
	} finally {
		if (administraTransaccion) client.release();
	}
};

const listarMetodosPago = async () => {
	const client = await pool.connect();

	try {
		return await anticiposRepository.listarMetodosPago(client);
	} finally {
		client.release();
	}
};

module.exports = {
	registrarAnticipo,
	listarMetodosPago,
};

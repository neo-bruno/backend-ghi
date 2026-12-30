const CUENTA_TESORERIA_EFECTIVO = 3;
const CUENTA_TESORERIA_QR = 5;

const consultarReserva = async (client, reservaId) => {
	const query = `
    SELECT
      r.reserva_id
    FROM recepcion.reserva r
    WHERE r.reserva_id = $1
    FOR UPDATE
  `;

	const { rows } = await client.query(query, [reservaId]);

	return rows[0] || null;
};

const consultarMetodoPago = async (client, metodoPagoId) => {
	const query = `
    SELECT
      metodo_pago_id,
      codigo,
      nombre,
      requiere_referencia,
      estado
    FROM recepcion.metodo_pago
    WHERE metodo_pago_id = $1
      AND estado = 'ACTIVO'
  `;

	const { rows } = await client.query(query, [metodoPagoId]);

	return rows[0] || null;
};

const obtenerNumeroPago = async (client, reservaId) => {
	const query = `
    SELECT COALESCE(MAX(numero_pago), 0) + 1 AS numero_pago
    FROM recepcion.pago
    WHERE reserva_id = $1
  `;

	const { rows } = await client.query(query, [reservaId]);

	return rows[0].numero_pago;
};

const crearPago = async (client, datos) => {
	const query = `
    INSERT INTO recepcion.pago (
      reserva_id,
      usuario_id,
      metodo_pago_id,
      numero_pago,
      fecha_pago,
      importe,
      referencia,
      comprobante_url,
      estado,
      observaciones
    )
    VALUES (
      $1, $2, $3, $4, NOW(), $5, $6, $7, 'REGISTRADO', $8
    )
    RETURNING *
  `;

	const values = [
		datos.reserva_id,
		datos.usuario_id,
		datos.metodo_pago_id,
		datos.numero_pago,
		datos.importe,
		datos.referencia,
		datos.comprobante_url,
		datos.observaciones,
	];

	const { rows } = await client.query(query, values);

	return rows[0];
};

const crearDetallePago = async (client, datos) => {
	const query = `
    INSERT INTO recepcion.detalle_pago (
      pago_id,
      concepto,
      importe
    )
    VALUES ($1, $2, $3)
    RETURNING *
  `;

	const values = [datos.pago_id, datos.concepto, datos.importe];

	const { rows } = await client.query(query, values);

	return rows[0];
};

const crearAnticipo = async (client, datos) => {
	const query = `
    INSERT INTO recepcion.anticipo (
      pago_id,
      reserva_id,
      importe_original,
      estado
    )
    VALUES ($1, $2, $3, 'DISPONIBLE')
    RETURNING *
  `;

	const values = [datos.pago_id, datos.reserva_id, datos.importe];

	const { rows } = await client.query(query, values);

	return rows[0];
};

/**
 * Registra el movimiento informativo del anticipo en GHI.
 * El anticipo es un abono a favor del huésped.
 */
const crearMovimientoCuenta = async (client, datos) => {
	const query = `
    INSERT INTO recepcion.movimiento_cuenta (
      pago_id,
      anticipo_id,
      tipo,
      concepto,
      fecha_movimiento,
      cargo,
      abono,
      observaciones,
      registrado_por_usuario_id
    )
    VALUES (
      $1, $2, 'ANTICIPO', $3, NOW(), 0, $4, $5, $6
    )
    RETURNING *
  `;

	const values = [
		datos.pago_id,
		datos.anticipo_id,
		datos.concepto,
		datos.importe,
		datos.observaciones,
		datos.usuario_id,
	];

	const { rows } = await client.query(query, values);

	return rows[0];
};

/**
 * Obtiene y bloquea la cuenta de tesorería correspondiente.
 */
const consultarCuentaTesoreria = async (client, metodoCodigo) => {
	const cuentas = {
		EFECTIVO: {
			cuenta_tesoreria_id: CUENTA_TESORERIA_EFECTIVO,
			tipo: "CAJA",
		},
		QR: {
			cuenta_tesoreria_id: CUENTA_TESORERIA_QR,
			tipo: "BANCO",
		},
	};

	const configuracion = cuentas[metodoCodigo];

	if (!configuracion) {
		throw new Error("Método de pago no permitido para anticipos.");
	}

	const query = `
    SELECT
      cuenta_tesoreria_id,
      nombre,
      tipo,
      moneda,
      activo
    FROM contabilidad.cuenta_tesoreria
    WHERE cuenta_tesoreria_id = $1
    FOR UPDATE
  `;

	const { rows } = await client.query(query, [
		configuracion.cuenta_tesoreria_id,
	]);

	const cuenta = rows[0];

	if (!cuenta) {
		throw new Error("No existe la cuenta de tesorería configurada.");
	}

	if (!cuenta.activo) {
		throw new Error("La cuenta de tesorería está inactiva.");
	}

	if (cuenta.tipo !== configuracion.tipo) {
		throw new Error("El tipo de cuenta de tesorería no es válido.");
	}

	if (cuenta.moneda !== "BOB") {
		throw new Error("La cuenta de tesorería debe estar configurada en BOB.");
	}

	return cuenta;
};

/**
 * Busca la apertura ABIERTA del usuario autenticado,
 * correspondiente a la caja vinculada a la cuenta de efectivo.
 *
 * EFECTIVO: la apertura es obligatoria.
 * QR: la apertura es opcional y se utiliza solo como trazabilidad.
 *
 * FOR UPDATE evita que la apertura sea cerrada simultáneamente
 * mientras se registra el movimiento.
 */
const consultarAperturaActiva = async (client, usuarioId, obligatoria) => {
	const query = `
    SELECT
      ac.apertura_id,
      ac.caja_id,
      ac.usuario_id,
      ac.estado,
      ac.fecha_apertura
    FROM contabilidad.apertura_caja ac
    INNER JOIN contabilidad.caja c
      ON c.caja_id = ac.caja_id
    WHERE ac.usuario_id = $1
      AND ac.estado = 'ABIERTA'
      AND ac.fecha_cierre IS NULL
      AND c.cuenta_tesoreria_id = $2
      AND c.activo = TRUE
    ORDER BY
      ac.fecha_apertura DESC,
      ac.apertura_id DESC
    LIMIT 1
    FOR UPDATE OF ac
  `;

	const { rows } = await client.query(query, [
		usuarioId,
		CUENTA_TESORERIA_EFECTIVO,
	]);

	const apertura = rows[0] || null;

	if (!apertura && obligatoria) {
		const error = new Error(
			"No tienes una apertura de caja activa para registrar el anticipo en efectivo.",
		);

		error.statusCode = 409;
		throw error;
	}

	return apertura;
};

/**
 * Registra el movimiento financiero en CHI.
 */
const crearMovimientoTesoreria = async (client, datos) => {
	const query = `
    INSERT INTO contabilidad.movimiento_tesoreria (
      cuenta_tesoreria_id,
      metodo_pago_id,
      apertura_id,
      pago_id,
      tipo_movimiento,
      importe,
      fecha_movimiento,
      referencia,
      descripcion,
      estado,
      usuario_id
    )
    VALUES (
      $1, $2, $3, $4,
      'INGRESO',
      $5,
      NOW(),
      $6,
      $7,
      'CONFIRMADO',
      $8
    )
    RETURNING *
  `;

	const values = [
		datos.cuenta_tesoreria_id,
		datos.metodo_pago_id,
		datos.apertura_id,
		datos.pago_id,
		datos.importe,
		datos.referencia,
		datos.descripcion,
		datos.usuario_id,
	];

	const { rows } = await client.query(query, values);

	return rows[0];
};

module.exports = {
	consultarReserva,
	consultarMetodoPago,
	obtenerNumeroPago,
	crearPago,
	crearDetallePago,
	crearAnticipo,
	crearMovimientoCuenta,
	consultarCuentaTesoreria,
	consultarAperturaActiva,
	crearMovimientoTesoreria,
};

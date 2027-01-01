const consultarReserva = async (client, reservaId) => {
	const query = `
    SELECT
      r.reserva_id,
      r.estado,
      r.condicion
    FROM recepcion.reserva r
    WHERE r.reserva_id = $1
    FOR UPDATE OF r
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

const consultarAperturaActiva = async (client, usuarioId, metodoCodigo) => {
	const query = `
    SELECT
      ac.apertura_id,
      ac.caja_id,
      ac.usuario_id,
      ac.estado,
      ac.fecha_apertura,
      ac.cuenta_bancaria_qr_id,
      c.cuenta_tesoreria_id AS cuenta_efectivo_id,
      cb.cuenta_tesoreria_id AS cuenta_qr_tesoreria_id,
      cb.activo AS cuenta_bancaria_activa,
      CASE
        WHEN $2 = 'EFECTIVO' THEN c.cuenta_tesoreria_id
        WHEN $2 = 'QR' THEN cb.cuenta_tesoreria_id
      END AS cuenta_tesoreria_id
    FROM contabilidad.apertura_caja ac
    INNER JOIN contabilidad.caja c
      ON c.caja_id = ac.caja_id
    LEFT JOIN contabilidad.cuenta_bancaria cb
      ON cb.cuenta_bancaria_id = ac.cuenta_bancaria_qr_id
    WHERE ac.usuario_id = $1
      AND ac.estado = 'ABIERTA'
      AND ac.fecha_cierre IS NULL
      AND c.activo = TRUE
    ORDER BY ac.fecha_apertura DESC, ac.apertura_id DESC
    LIMIT 1
    FOR UPDATE OF ac
  `;

	const { rows } = await client.query(query, [usuarioId, metodoCodigo]);
	const apertura = rows[0] || null;

	if (!apertura) {
		const error = new Error(
			"No tienes una apertura de caja activa para registrar el anticipo.",
		);
		error.statusCode = 409;
		throw error;
	}

	if (metodoCodigo === "EFECTIVO" && !apertura.cuenta_efectivo_id) {
		const error = new Error(
			"La caja no tiene una cuenta de efectivo configurada.",
		);
		error.statusCode = 409;
		throw error;
	}

	if (metodoCodigo === "QR") {
		if (!apertura.cuenta_bancaria_qr_id || !apertura.cuenta_qr_tesoreria_id) {
			const error = new Error(
				"La apertura no tiene una cuenta bancaria QR histórica asociada.",
			);
			error.statusCode = 409;
			throw error;
		}

		if (!apertura.cuenta_bancaria_activa) {
			const error = new Error(
				"La cuenta bancaria QR asociada a la apertura está inactiva.",
			);
			error.statusCode = 409;
			throw error;
		}
	}

	if (!apertura.cuenta_tesoreria_id) {
		const error = new Error(
			"No se pudo determinar la cuenta de Tesorería para el anticipo.",
		);
		error.statusCode = 409;
		throw error;
	}

	return apertura;
};

const consultarCuentaTesoreria = async (
	client,
	cuentaTesoreriaId,
	tipoEsperado,
) => {
	const query = `
    SELECT
      cuenta_tesoreria_id,
      nombre,
      tipo,
      moneda,
      cuenta_contable_id,
      activo
    FROM contabilidad.cuenta_tesoreria
    WHERE cuenta_tesoreria_id = $1
    FOR UPDATE
  `;

	const { rows } = await client.query(query, [cuentaTesoreriaId]);
	const cuenta = rows[0];

	if (!cuenta) {
		const error = new Error("No existe la cuenta de Tesorería asociada.");
		error.statusCode = 409;
		throw error;
	}

	if (!cuenta.activo) {
		const error = new Error("La cuenta de Tesorería está inactiva.");
		error.statusCode = 409;
		throw error;
	}

	if (cuenta.tipo !== tipoEsperado) {
		const error = new Error(
			"El tipo de cuenta de Tesorería no corresponde al método de pago.",
		);
		error.statusCode = 409;
		throw error;
	}

	if (cuenta.moneda !== "BOB") {
		const error = new Error(
			"La cuenta de Tesorería debe estar configurada en BOB.",
		);
		error.statusCode = 409;
		throw error;
	}

	return cuenta;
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
    VALUES ($1, $2, $3, $4, NOW(), $5, $6, $7, 'REGISTRADO', $8)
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
    INSERT INTO recepcion.detalle_pago (pago_id, concepto, importe)
    VALUES ($1, $2, $3)
    RETURNING *
  `;

	const { rows } = await client.query(query, [
		datos.pago_id,
		datos.concepto,
		datos.importe,
	]);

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

	const { rows } = await client.query(query, [
		datos.pago_id,
		datos.reserva_id,
		datos.importe,
	]);

	return rows[0];
};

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
    VALUES ($1, $2, 'ANTICIPO', $3, NOW(), 0, $4, $5, $6)
    RETURNING *
  `;

	const { rows } = await client.query(query, [
		datos.pago_id,
		datos.anticipo_id,
		datos.concepto,
		datos.importe,
		datos.observaciones,
		datos.usuario_id,
	]);

	return rows[0];
};

const crearMovimientoTesoreria = async (client, datos) => {
	if (!datos.apertura_id) {
		const error = new Error(
			"El movimiento de Tesorería debe estar asociado a una apertura.",
		);
		error.statusCode = 409;
		throw error;
	}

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

	const { rows } = await client.query(query, [
		datos.cuenta_tesoreria_id,
		datos.metodo_pago_id,
		datos.apertura_id,
		datos.pago_id,
		datos.importe,
		datos.referencia,
		datos.descripcion,
		datos.usuario_id,
	]);

	return rows[0];
};

const consultarDatosDescripcionReserva = async (client, reservaId) => {
	const query = `
		SELECT
			r.reserva_id,
			r.codigo_reserva,
			COALESCE(
				NULLIF(
					TRIM(CONCAT_WS(' ', p.nombres, p.apellidos)),
					''
				),
				'Huésped no identificado'
			) AS huesped,
			h.numero AS numero_habitacion,
			h.nombre AS nombre_habitacion,
			TO_CHAR(hosp.fecha_inicial, 'DD/MM/YYYY') AS fecha_inicial,
			TO_CHAR(hosp.fecha_final, 'DD/MM/YYYY') AS fecha_final
		FROM recepcion.reserva r
		INNER JOIN recepcion.hospedaje hosp
			ON hosp.hospedaje_id = r.hospedaje_id
		INNER JOIN recepcion.habitacion h
			ON h.habitacion_id = r.habitacion_id
		LEFT JOIN LATERAL (
			SELECT
				persona.nombres,
				persona.apellidos
			FROM recepcion.persona_reserva pr
			INNER JOIN comun.persona persona
				ON persona.persona_id = pr.persona_id
			WHERE pr.reserva_id = r.reserva_id
				AND pr.es_titular = TRUE
			LIMIT 1
		) p ON TRUE
		WHERE r.reserva_id = $1
	`;

	const { rows } = await client.query(query, [reservaId]);

	if (!rows.length) {
		const error = new Error(
			"No se encontraron los datos de la reserva para generar la descripción.",
		);
		error.statusCode = 404;
		throw error;
	}

	return rows[0];
};

const listarMetodosPago = async (client) => {
	const query = `
		SELECT
			metodo_pago_id,
			codigo,
			nombre,
			requiere_referencia
		FROM recepcion.metodo_pago
		WHERE estado = 'ACTIVO'
			AND codigo IN ('EFECTIVO', 'QR')
		ORDER BY
			CASE codigo
				WHEN 'EFECTIVO' THEN 1
				WHEN 'QR' THEN 2
				ELSE 3
			END
	`;

	const { rows } = await client.query(query);
	return rows;
};

module.exports = {
	consultarReserva,
	consultarMetodoPago,
	consultarAperturaActiva,
	consultarCuentaTesoreria,
	obtenerNumeroPago,
	crearPago,
	crearDetallePago,
	crearAnticipo,
	crearMovimientoCuenta,
	crearMovimientoTesoreria,
	consultarDatosDescripcionReserva,
	listarMetodosPago,
};

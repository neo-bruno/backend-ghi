// ============================================================
// REPOSITORY: MÓDULO CAJA
// GHI - Gestión Hotelera Itzel
// ============================================================

const consultarCajaParaApertura = async (client, cajaId) => {
	const { rows } = await client.query(
		`SELECT
        c.caja_id,
        c.nombre,
        c.cuenta_tesoreria_id,
        c.activo
     FROM contabilidad.caja c
     WHERE c.caja_id = $1
     FOR UPDATE`,
		[cajaId],
	);

	return rows[0] || null;
};

// ------------------------------------------------------------
// APERTURAS
// ------------------------------------------------------------

const consultarAperturaActiva = async (client, cajaId) => {
	const { rows } = await client.query(
		`SELECT
        apertura_id,
        caja_id,
        usuario_id,
        fecha_apertura,
        estado
     FROM contabilidad.apertura_caja
     WHERE caja_id = $1
       AND estado = 'ABIERTA'
       AND fecha_cierre IS NULL
     ORDER BY fecha_apertura DESC, apertura_id DESC
     LIMIT 1
     FOR UPDATE`,
		[cajaId],
	);

	return rows[0] || null;
};

const consultarUltimaApertura = async (client, cajaId) => {
	const { rows } = await client.query(
		`SELECT apertura_id
     FROM contabilidad.apertura_caja
     WHERE caja_id = $1
       AND estado = 'CERRADA'
       AND fecha_cierre IS NOT NULL
     ORDER BY fecha_apertura DESC, apertura_id DESC
     LIMIT 1`,
		[cajaId],
	);

	return rows[0] || null;
};

// ------------------------------------------------------------
// CONFIGURACIÓN DE CUENTA QR
// ------------------------------------------------------------

const consultarConfiguracionQr = async (client) => {
	const { rows } = await client.query(
		`SELECT
        cfg.configuracion_caja_id,
        cfg.cuenta_bancaria_qr_id,
        cb.banco,
        cb.numero_cuenta,
        cb.titular,
        cb.moneda,
        cb.cuenta_tesoreria_id,
        ct.nombre AS cuenta_tesoreria
     FROM contabilidad.configuracion_caja cfg
     INNER JOIN contabilidad.cuenta_bancaria cb
        ON cb.cuenta_bancaria_id = cfg.cuenta_bancaria_qr_id
     INNER JOIN contabilidad.cuenta_tesoreria ct
        ON ct.cuenta_tesoreria_id = cb.cuenta_tesoreria_id
     WHERE cfg.activo = TRUE
     LIMIT 1`,
	);

	return rows[0] || null;
};

const consultarCuentaBancariaQrValida = async (client, cuentaBancariaId) => {
	const { rows } = await client.query(
		`SELECT
        cb.cuenta_bancaria_id,
        cb.cuenta_tesoreria_id,
        cb.banco,
        cb.numero_cuenta,
        cb.titular,
        cb.moneda,
        cb.activo AS cuenta_activa,
        ct.tipo AS tipo_tesoreria,
        ct.activo AS tesoreria_activa
     FROM contabilidad.cuenta_bancaria cb
     INNER JOIN contabilidad.cuenta_tesoreria ct
        ON ct.cuenta_tesoreria_id = cb.cuenta_tesoreria_id
     WHERE cb.cuenta_bancaria_id = $1`,
		[cuentaBancariaId],
	);

	return rows[0] || null;
};

const listarCuentasBancariasQr = async (client) => {
	const { rows } = await client.query(
		`SELECT
        cb.cuenta_bancaria_id,
        cb.cuenta_tesoreria_id,
        cb.banco,
        cb.numero_cuenta,
        cb.titular,
        cb.moneda,
        ct.nombre AS cuenta_tesoreria
     FROM contabilidad.cuenta_bancaria cb
     INNER JOIN contabilidad.cuenta_tesoreria ct
        ON ct.cuenta_tesoreria_id = cb.cuenta_tesoreria_id
     WHERE cb.activo = TRUE
       AND ct.activo = TRUE
       AND ct.tipo = 'BANCO'
       AND cb.moneda = 'BOB'
     ORDER BY cb.banco, cb.numero_cuenta`,
	);

	return rows;
};

const guardarConfiguracionQr = async (client, cuentaBancariaId, usuarioId) => {
	// Desactivar la configuración QR anterior.
	await client.query(
		`UPDATE contabilidad.configuracion_caja
     SET activo = FALSE,
         actualizado_por_usuario_id = $1,
         updated_at = CURRENT_TIMESTAMP
     WHERE activo = TRUE`,
		[usuarioId],
	);

	// Verificar si la cuenta ya tiene un registro.
	const { rows: existentes } = await client.query(
		`SELECT configuracion_caja_id
     FROM contabilidad.configuracion_caja
     WHERE cuenta_bancaria_qr_id = $1
     FOR UPDATE`,
		[cuentaBancariaId],
	);

	if (existentes.length > 0) {
		const { rows } = await client.query(
			`UPDATE contabilidad.configuracion_caja
       SET activo = TRUE,
           actualizado_por_usuario_id = $2,
           updated_at = CURRENT_TIMESTAMP
       WHERE configuracion_caja_id = $1
       RETURNING *`,
			[existentes[0].configuracion_caja_id, usuarioId],
		);

		return rows[0];
	}

	const { rows } = await client.query(
		`INSERT INTO contabilidad.configuracion_caja (
        cuenta_bancaria_qr_id,
        activo,
        creado_por_usuario_id,
        actualizado_por_usuario_id
     )
     VALUES ($1, TRUE, $2, $2)
     RETURNING *`,
		[cuentaBancariaId, usuarioId],
	);

	return rows[0];
};

// ------------------------------------------------------------
// CREAR APERTURA
// ------------------------------------------------------------

const crearApertura = async (client, datos) => {
	const { rows } = await client.query(
		`INSERT INTO contabilidad.apertura_caja (
        caja_id,
        usuario_id,
        apertura_anterior_id,
        cuenta_bancaria_qr_id,
        monto_inicial,
        monto_inicial_qr,
        observaciones
     )
     VALUES ($1, $2, $3, $4, $5, $6, $7)
     RETURNING *`,
		[
			datos.caja_id,
			datos.usuario_id,
			datos.apertura_anterior_id,
			datos.cuenta_bancaria_qr_id,
			datos.monto_inicial,
			datos.monto_inicial_qr,
			datos.observaciones || null,
		],
	);

	return rows[0];
};

// ------------------------------------------------------------
// CONSULTAR APERTURA ACTIVA DEL USUARIO
// ------------------------------------------------------------

const consultarAperturaActivaUsuario = async (client, usuarioId) => {
	const { rows } = await client.query(
		`SELECT
        ac.*,
        c.nombre AS caja_nombre,
        c.cuenta_tesoreria_id AS cuenta_efectivo_id,
        cb.cuenta_tesoreria_id AS cuenta_qr_tesoreria_id,
        cb.banco AS banco_qr,
        cb.numero_cuenta AS numero_cuenta_qr,
        cb.titular AS titular_qr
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
     LIMIT 1`,
		[usuarioId],
	);

	return rows[0] || null;
};

// ------------------------------------------------------------
// MOVIMIENTOS DE UNA APERTURA
// ------------------------------------------------------------

const listarMovimientosApertura = async (client, aperturaId) => {
	const { rows } = await client.query(
		`SELECT
        mt.movimiento_id,
        mt.cuenta_tesoreria_id,
        ct.nombre AS cuenta_tesoreria,
        ct.tipo AS tipo_cuenta,
        mt.metodo_pago_id,
        mp.codigo AS metodo_pago_codigo,
        mp.nombre AS metodo_pago,
        mt.pago_id,
        mt.transferencia_id,
        mt.tipo_movimiento,
        mt.importe,
        mt.fecha_movimiento,
        mt.referencia,
        mt.descripcion,
        mt.estado,
        mt.usuario_id
     FROM contabilidad.movimiento_tesoreria mt
     INNER JOIN contabilidad.cuenta_tesoreria ct
        ON ct.cuenta_tesoreria_id = mt.cuenta_tesoreria_id
     LEFT JOIN recepcion.metodo_pago mp
        ON mp.metodo_pago_id = mt.metodo_pago_id
     WHERE mt.apertura_id = $1
       AND mt.estado = 'CONFIRMADO'
     ORDER BY mt.fecha_movimiento DESC, mt.movimiento_id DESC`,
		[aperturaId],
	);

	return rows;
};

// ------------------------------------------------------------
// CALCULAR SALDOS ESPERADOS
// ------------------------------------------------------------

const calcularSaldosApertura = async (client, apertura) => {
	const { rows } = await client.query(
		`SELECT
        (
          $4::NUMERIC(14,2)
          + COALESCE(
              SUM(
                CASE
                  WHEN cuenta_tesoreria_id = $2
                   AND tipo_movimiento = 'INGRESO'
                    THEN importe

                  WHEN cuenta_tesoreria_id = $2
                   AND tipo_movimiento = 'EGRESO'
                    THEN -importe

                  ELSE 0
                END
              ), 0
            )
        )::NUMERIC(14,2) AS esperado_efectivo,

        (
          $5::NUMERIC(14,2)
          + COALESCE(
              SUM(
                CASE
                  WHEN cuenta_tesoreria_id = $3
                   AND tipo_movimiento = 'INGRESO'
                    THEN importe

                  WHEN cuenta_tesoreria_id = $3
                   AND tipo_movimiento = 'EGRESO'
                    THEN -importe

                  ELSE 0
                END
              ), 0
            )
        )::NUMERIC(14,2) AS esperado_qr

     FROM contabilidad.movimiento_tesoreria
     WHERE apertura_id = $1
       AND estado = 'CONFIRMADO'`,
		[
			apertura.apertura_id,
			apertura.cuenta_efectivo_id,
			apertura.cuenta_qr_tesoreria_id,
			apertura.monto_inicial,
			apertura.monto_inicial_qr,
		],
	);

	return rows[0];
};

// ------------------------------------------------------------
// CONSULTAR APERTURA PARA CIERRE
// ------------------------------------------------------------

const consultarAperturaParaCierre = async (client, aperturaId, usuarioId) => {
	const { rows } = await client.query(
		`SELECT
        ac.*,
        c.nombre AS caja_nombre,
        c.cuenta_tesoreria_id AS cuenta_efectivo_id,
        cb.cuenta_tesoreria_id AS cuenta_qr_tesoreria_id
     FROM contabilidad.apertura_caja ac
     INNER JOIN contabilidad.caja c
        ON c.caja_id = ac.caja_id
     LEFT JOIN contabilidad.cuenta_bancaria cb
        ON cb.cuenta_bancaria_id = ac.cuenta_bancaria_qr_id
     WHERE ac.apertura_id = $1
       AND ac.usuario_id = $2
     FOR UPDATE OF ac`,
		[aperturaId, usuarioId],
	);

	return rows[0] || null;
};

// ------------------------------------------------------------
// CERRAR APERTURA
// ------------------------------------------------------------

const cerrarApertura = async (client, datos) => {
	const { rows } = await client.query(
		`UPDATE contabilidad.apertura_caja
     SET
        monto_esperado = $2,
        monto_contado = $3,
        diferencia = $3::NUMERIC - $2::NUMERIC,

        monto_esperado_qr = $4,
        monto_contado_qr = $5,
        diferencia_qr = $5::NUMERIC - $4::NUMERIC,

        fecha_cierre = CURRENT_TIMESTAMP,
        estado = 'CERRADA',

        observaciones = CASE
          WHEN NULLIF(BTRIM($6), '') IS NULL
            THEN observaciones

          WHEN NULLIF(BTRIM(observaciones), '') IS NULL
            THEN $6

          ELSE observaciones || E'\\n' || 'Cierre: ' || $6
        END,

        updated_at = CURRENT_TIMESTAMP

     WHERE apertura_id = $1
       AND estado = 'ABIERTA'
       AND fecha_cierre IS NULL

     RETURNING *`,
		[
			datos.apertura_id,
			datos.monto_esperado,
			datos.monto_contado,
			datos.monto_esperado_qr,
			datos.monto_contado_qr,
			datos.observaciones || null,
		],
	);

	return rows[0] || null;
};

// ------------------------------------------------------------
// CAJAS DISPONIBLES
// ------------------------------------------------------------

const listarCajasDisponibles = async (client) => {
	const { rows } = await client.query(
		`SELECT
        c.caja_id,
        c.nombre
     FROM contabilidad.caja c
     WHERE c.activo = TRUE
       AND NOT EXISTS (
          SELECT 1
          FROM contabilidad.apertura_caja ac
          WHERE ac.caja_id = c.caja_id
            AND ac.estado = 'ABIERTA'
            AND ac.fecha_cierre IS NULL
       )
     ORDER BY c.nombre, c.caja_id`,
	);

	return rows;
};

// ------------------------------------------------------------
// HISTORIAL DE APERTURAS Y CIERRES
// ------------------------------------------------------------

const listarHistorialAperturas = async (client, filtros) => {
	const { rows } = await client.query(
		`SELECT
        ac.apertura_id,
        ac.caja_id,
        c.nombre AS caja_nombre,

        ac.usuario_id,
        CONCAT_WS(' ', p.nombres, p.apellidos)
          AS usuario_nombre,

        ac.fecha_apertura,
        ac.fecha_cierre,
        ac.estado,

        ac.monto_inicial,
        ac.monto_esperado,
        ac.monto_contado,
        ac.diferencia,

        ac.monto_inicial_qr,
        ac.monto_esperado_qr,
        ac.monto_contado_qr,
        ac.diferencia_qr,

        ac.cuenta_bancaria_qr_id,
        cb.banco AS banco_qr,
        cb.numero_cuenta AS numero_cuenta_qr

     FROM contabilidad.apertura_caja ac

     INNER JOIN contabilidad.caja c
        ON c.caja_id = ac.caja_id

     INNER JOIN comun.usuario u
        ON u.usuario_id = ac.usuario_id

     INNER JOIN comun.persona p
        ON p.persona_id = u.persona_id

     LEFT JOIN contabilidad.cuenta_bancaria cb
        ON cb.cuenta_bancaria_id = ac.cuenta_bancaria_qr_id

     WHERE ($1::INTEGER IS NULL OR ac.caja_id = $1)
       AND ($2::DATE IS NULL OR ac.fecha_apertura::DATE >= $2)
       AND ($3::DATE IS NULL OR ac.fecha_apertura::DATE <= $3)

     ORDER BY ac.fecha_apertura DESC, ac.apertura_id DESC

     LIMIT $4 OFFSET $5`,
		[
			filtros.caja_id || null,
			filtros.desde || null,
			filtros.hasta || null,
			filtros.limite,
			filtros.offset,
		],
	);

	return rows;
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	consultarCajaParaApertura,
	consultarAperturaActiva,
	consultarUltimaApertura,

	consultarConfiguracionQr,
	consultarCuentaBancariaQrValida,
	listarCuentasBancariasQr,
	guardarConfiguracionQr,

	crearApertura,
	consultarAperturaActivaUsuario,

	listarMovimientosApertura,
	calcularSaldosApertura,

	consultarAperturaParaCierre,
	cerrarApertura,

	listarCajasDisponibles,
	listarHistorialAperturas,
};

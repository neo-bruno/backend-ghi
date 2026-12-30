const crypto = require("crypto");

// CONSULTAR DISPONIBILIDAD
const consultarDisponibilidad = async (client, periodo) => {
	const query = `
        SELECT
            h.habitacion_id,
            h.posicion,
            h.numero,
            h.nombre,
            h.detalle,
            h.descripcion,
            h.estado,
            c.categoria_id,
            c.nombre AS categoria,
            n.nivel_id,
            n.nombre AS nivel
        FROM recepcion.habitacion h
        INNER JOIN recepcion.categoria c
            ON c.categoria_id = h.categoria_id
        INNER JOIN recepcion.nivel n
            ON n.nivel_id = h.nivel_id
        WHERE h.activo = 'ACTIVO'
          AND NOT EXISTS (
                SELECT 1
                FROM recepcion.hospedaje he
                WHERE he.habitacion_id = h.habitacion_id
                  AND he.estado IN ('INICIADO', 'BLOQUEADO')
                  AND (he.fecha_inicial + he.hora_inicial)
                        < ($3::date + $4::time)
                  AND (he.fecha_final + he.hora_final)
                        > ($1::date + $2::time)
          )
        ORDER BY h.posicion NULLS LAST, h.numero;
    `;

	const valores = [
		periodo.fecha_inicial,
		periodo.hora_inicial,
		periodo.fecha_final,
		periodo.hora_final,
	];

	const resultado = await client.query(query, valores);
	return resultado.rows;
};

// REGISTRAR PERSONA NUEVA O REUTILIZAR UNA EXISTENTE
const obtenerPersona = async (client, persona) => {
	if (persona.persona_id) {
		const existente = await client.query(
			`
            SELECT persona_id
            FROM comun.persona
            WHERE persona_id = $1
              AND estado = 'ACTIVO'
            `,
			[persona.persona_id],
		);

		if (existente.rowCount === 0) {
			const error = new Error(
				`La persona con ID ${persona.persona_id} no existe o está inactiva.`,
			);
			error.status = 400;
			throw error;
		}

		return persona.persona_id;
	}

	const p = persona.datos;

	const query = `
        INSERT INTO comun.persona (
            nombres,
            apellidos,
            tipo_documento,
            numero_documento,
            expedicion,
            fecha_nacimiento,
            telefono,
            email,
            direccion
        )
        VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)
        ON CONFLICT (tipo_documento, numero_documento)
        DO UPDATE SET
            numero_documento = EXCLUDED.numero_documento
        RETURNING persona_id;
    `;

	const valores = [
		p.nombres,
		p.apellidos,
		p.tipo_documento,
		p.numero_documento,
		p.expedicion,
		p.fecha_nacimiento,
		p.telefono,
		p.email,
		p.direccion,
	];

	const resultado = await client.query(query, valores);

	return resultado.rows[0].persona_id;
};

// REGISTRO COMPLETO DE UNA RESERVA INDIVIDUAL
const registrarReserva = async (client, datos) => {
	// Bloquea la habitación para serializar las reservas concurrentes.
	const habitacion = await client.query(
		`
        SELECT
            h.habitacion_id,
            h.activo,
            h.categoria_id,
            c.precio_ahora
        FROM recepcion.habitacion h
        INNER JOIN recepcion.categoria c
            ON c.categoria_id = h.categoria_id
        WHERE h.habitacion_id = $1
        FOR UPDATE OF h;
        `,
		[datos.habitacion_id],
	);

	if (habitacion.rowCount === 0 || habitacion.rows[0].activo !== "ACTIVO") {
		const error = new Error("La habitación no existe o está inactiva.");
		error.status = 404;
		throw error;
	}

	// Verifica disponibilidad con fecha y hora, no solamente por día.
	const conflicto = await client.query(
		`
        SELECT hospedaje_id
        FROM recepcion.hospedaje
        WHERE habitacion_id = $1
          AND estado IN ('INICIADO', 'BLOQUEADO')
          AND (fecha_inicial + hora_inicial)
                < ($4::date + $5::time)
          AND (fecha_final + hora_final)
                > ($2::date + $3::time)
        LIMIT 1;
        `,
		[
			datos.habitacion_id,
			datos.fecha_inicial,
			datos.hora_inicial,
			datos.fecha_final,
			datos.hora_final,
		],
	);

	if (conflicto.rowCount > 0) {
		const error = new Error(
			"La habitación ya no está disponible para el período solicitado.",
		);
		error.status = 409;
		throw error;
	}

	// Calcula las noches según las fechas de entrada y salida.
	const fechaInicio = new Date(`${datos.fecha_inicial}T00:00:00Z`);
	const fechaFin = new Date(`${datos.fecha_final}T00:00:00Z`);

	const noches = Math.round(
		(fechaFin.getTime() - fechaInicio.getTime()) / 86400000,
	);

	if (noches < 1) {
		const error = new Error("La reserva debe comprender al menos una noche.");
		error.status = 400;
		throw error;
	}

	const precioNoche =
		datos.precio_noche === null
			? Number(habitacion.rows[0].precio_ahora)
			: datos.precio_noche;

	if (!Number.isFinite(precioNoche) || precioNoche < 0) {
		const error = new Error("No se pudo determinar el precio por noche.");
		error.status = 400;
		throw error;
	}

	// Genera un código único para la reserva.
	const codigoReserva = `RES-${Date.now()}-${crypto.randomBytes(3).toString("hex").toUpperCase()}`;

	// 1. Crear hospedaje.
	const hospedaje = await client.query(
		`
        INSERT INTO recepcion.hospedaje (
            habitacion_id,
            fecha_inicial,
            hora_inicial,
            fecha_final,
            hora_final,
            noches,
            precio_noche,
            observacion,
            estado
        )
        VALUES ($1, $2, $3, $4, $5, $6, $7, $8, 'INICIADO')
        RETURNING hospedaje_id;
        `,
		[
			datos.habitacion_id,
			datos.fecha_inicial,
			datos.hora_inicial,
			datos.fecha_final,
			datos.hora_final,
			noches,
			precioNoche,
			datos.observaciones,
		],
	);

	const hospedajeId = hospedaje.rows[0].hospedaje_id;

	// 2. Crear reserva.
	const reserva = await client.query(
		`
        INSERT INTO recepcion.reserva (
            hospedaje_id,
            habitacion_id,
            usuario_id,
            codigo_reserva,
            cantidad_adultos,
            cantidad_ninos,
            observaciones,
            tipo,
            origen,
            estado,
            condicion
        )
        VALUES (
            $1, $2, $3, $4, $5, $6, $7, $8, $9,
            'PENDIENTE',
            'HABILITADO'
        )
        RETURNING
            reserva_id,
            codigo_reserva,
            hospedaje_id,
            habitacion_id,
            estado,
            condicion,
            fecha_solicitud;
        `,
		[
			hospedajeId,
			datos.habitacion_id,
			datos.usuario_id,
			codigoReserva,
			datos.cantidad_adultos,
			datos.cantidad_ninos,
			datos.observaciones,
			datos.tipo,
			datos.origen,
		],
	);

	const reservaCreada = reserva.rows[0];

	// 3. Vincular titular y huéspedes.
	const personasRegistradas = [];

	for (const persona of datos.personas) {
		const personaId = await obtenerPersona(client, persona);

		await client.query(
			`
            INSERT INTO recepcion.persona_reserva (
                reserva_id,
                persona_id,
                es_titular,
                observaciones
            )
            VALUES ($1, $2, $3, $4);
            `,
			[
				reservaCreada.reserva_id,
				personaId,
				persona.es_titular,
				persona.observaciones,
			],
		);

		personasRegistradas.push({
			persona_id: personaId,
			es_titular: persona.es_titular,
		});
	}

	return {
		...reservaCreada,
		fecha_inicial: datos.fecha_inicial,
		hora_inicial: datos.hora_inicial,
		fecha_final: datos.fecha_final,
		hora_final: datos.hora_final,
		noches,
		precio_noche: precioNoche,
		importe_hospedaje: Number((noches * precioNoche).toFixed(2)),
		personas: personasRegistradas,
	};
};

// LISTAR RESERVAS CON PAGINACION Y FILTROS
const listarReservas = async (client, filtros = {}) => {
	const {
		busqueda = null,
		estado = null,
		tipo = null,
		fecha_desde = null,
		fecha_hasta = null,
		habitacion_id = null,
		limite = 20,
		desplazamiento = 0,
	} = filtros;

	const query = `
		SELECT
			r.reserva_id,
			r.codigo_reserva,
			r.fecha_solicitud,
			r.tipo,
			r.origen,
			r.estado,
			r.condicion,
			r.cantidad_adultos,
			r.cantidad_ninos,
			r.observaciones,

			h.habitacion_id,
			h.numero AS habitacion_numero,
			h.nombre AS habitacion_nombre,
			h.posicion AS habitacion_posicion,

			c.nombre AS categoria,
			n.nombre AS nivel,

			he.hospedaje_id,
			he.fecha_inicial,
			he.hora_inicial,
			he.fecha_final,
			he.hora_final,
			he.noches,
			he.precio_noche,
			(he.noches * he.precio_noche) AS importe_hospedaje,

			grupo.grupo_reserva_id,
			grupo.codigo_grupo,
			grupo.nombre_grupo,

			titular.persona_id AS titular_persona_id,
			titular.nombres AS titular_nombres,
			titular.apellidos AS titular_apellidos,
			titular.telefono AS titular_telefono,
			titular.numero_documento AS titular_documento,

			COALESCE(fin.total_anticipos, 0) AS total_anticipos,
			COALESCE(fin.total_devoluciones, 0) AS total_devoluciones,
			(
				COALESCE(fin.total_anticipos, 0)
				- COALESCE(fin.total_devoluciones, 0)
			) AS anticipo_neto,

			(
				(he.noches * he.precio_noche)
				- (
					COALESCE(fin.total_anticipos, 0)
					- COALESCE(fin.total_devoluciones, 0)
				)
			) AS saldo_reserva

		FROM recepcion.reserva r

		INNER JOIN recepcion.hospedaje he
			ON he.hospedaje_id = r.hospedaje_id

		INNER JOIN recepcion.habitacion h
			ON h.habitacion_id = r.habitacion_id

		INNER JOIN recepcion.categoria c
			ON c.categoria_id = h.categoria_id

		INNER JOIN recepcion.nivel n
			ON n.nivel_id = h.nivel_id

		LEFT JOIN recepcion.grupo_reserva grupo
			ON grupo.grupo_reserva_id = r.grupo_reserva_id

		LEFT JOIN LATERAL (
			SELECT
				p.persona_id,
				p.nombres,
				p.apellidos,
				p.telefono,
				p.numero_documento
			FROM recepcion.persona_reserva pr
			INNER JOIN comun.persona p
				ON p.persona_id = pr.persona_id
			WHERE pr.reserva_id = r.reserva_id
			  AND pr.es_titular = TRUE
			LIMIT 1
		) titular ON TRUE

		LEFT JOIN LATERAL (
			SELECT
				COALESCE(SUM(a.importe_original), 0) AS total_anticipos,
				COALESCE((
					SELECT SUM(dd.importe_devuelto)
					FROM recepcion.detalle_devolucion dd
					INNER JOIN recepcion.devolucion d
						ON d.devolucion_id = dd.devolucion_id
					WHERE dd.anticipo_id = ANY(
						ARRAY_AGG(a.anticipo_id)
					)
					  AND d.estado = 'REALIZADA'
				), 0) AS total_devoluciones
			FROM recepcion.anticipo a
			INNER JOIN recepcion.pago p
				ON p.pago_id = a.pago_id
			WHERE a.reserva_id = r.reserva_id
			  AND a.estado NOT IN ('ANULADO', 'DEVUELTO')
			  AND p.estado = 'REGISTRADO'
		) fin ON TRUE

		WHERE
			($1::TEXT IS NULL OR
				r.codigo_reserva ILIKE '%' || $1 || '%' OR
				h.numero ILIKE '%' || $1 || '%' OR
				COALESCE(titular.nombres, '') ILIKE '%' || $1 || '%' OR
				COALESCE(titular.apellidos, '') ILIKE '%' || $1 || '%' OR
				COALESCE(grupo.nombre_grupo, '') ILIKE '%' || $1 || '%'
			)

			AND ($2::TEXT IS NULL OR r.estado::TEXT = $2)
			AND ($3::TEXT IS NULL OR r.tipo::TEXT = $3)
			AND ($4::DATE IS NULL OR he.fecha_inicial >= $4)
			AND ($5::DATE IS NULL OR he.fecha_inicial <= $5)
			AND ($6::INTEGER IS NULL OR h.habitacion_id = $6)

		ORDER BY
			r.fecha_solicitud DESC,
			r.reserva_id DESC

		LIMIT $7 OFFSET $8;
	`;

	const valores = [
		busqueda,
		estado,
		tipo,
		fecha_desde,
		fecha_hasta,
		habitacion_id,
		limite,
		desplazamiento,
	];

	const resultado = await client.query(query, valores);

	const conteo = await client.query(
		`
		SELECT COUNT(*)::INTEGER AS total
		FROM recepcion.reserva r
		INNER JOIN recepcion.hospedaje he
			ON he.hospedaje_id = r.hospedaje_id
		INNER JOIN recepcion.habitacion h
			ON h.habitacion_id = r.habitacion_id
		LEFT JOIN recepcion.grupo_reserva grupo
			ON grupo.grupo_reserva_id = r.grupo_reserva_id
		LEFT JOIN LATERAL (
			SELECT p.nombres, p.apellidos
			FROM recepcion.persona_reserva pr
			INNER JOIN comun.persona p
				ON p.persona_id = pr.persona_id
			WHERE pr.reserva_id = r.reserva_id
			  AND pr.es_titular = TRUE
			LIMIT 1
		) titular ON TRUE
		WHERE
			($1::TEXT IS NULL OR
				r.codigo_reserva ILIKE '%' || $1 || '%' OR
				h.numero ILIKE '%' || $1 || '%' OR
				COALESCE(titular.nombres, '') ILIKE '%' || $1 || '%' OR
				COALESCE(titular.apellidos, '') ILIKE '%' || $1 || '%' OR
				COALESCE(grupo.nombre_grupo, '') ILIKE '%' || $1 || '%'
			)
			AND ($2::TEXT IS NULL OR r.estado::TEXT = $2)
			AND ($3::TEXT IS NULL OR r.tipo::TEXT = $3)
			AND ($4::DATE IS NULL OR he.fecha_inicial >= $4)
			AND ($5::DATE IS NULL OR he.fecha_inicial <= $5)
			AND ($6::INTEGER IS NULL OR h.habitacion_id = $6);
		`,
		valores.slice(0, 6),
	);

	return {
		rows: resultado.rows,
		total: conteo.rows[0].total,
		limite,
		desplazamiento,
	};
};

// OBTENER RESERVA POR ID
const obtenerReservaPorId = async (client, reservaId) => {
	const query = `
		SELECT
			r.*,

			he.fecha_inicial,
			he.hora_inicial,
			he.fecha_final,
			he.hora_final,
			he.noches,
			he.precio_noche,

			(he.noches * he.precio_noche) AS importe_hospedaje,
			he.estado AS estado_hospedaje,

			h.numero AS habitacion_numero,
			h.nombre AS habitacion_nombre,
			h.posicion AS habitacion_posicion,

			c.nombre AS categoria,
			n.nombre AS nivel,

			grupo.codigo_grupo,
			grupo.nombre_grupo,
			grupo.persona_id AS responsable_grupo_id,

			COALESCE(personas.lista, '[]'::JSON) AS personas,

			-- RESUMEN FINANCIERO
			COALESCE(fin.total_anticipos, 0) AS total_anticipos,
			COALESCE(fin.total_devoluciones, 0) AS total_devoluciones,

			(
				COALESCE(fin.total_anticipos, 0)
				- COALESCE(fin.total_devoluciones, 0)
			) AS anticipo_neto,

			(
				(he.noches * he.precio_noche)
				-
				(
					COALESCE(fin.total_anticipos, 0)
					- COALESCE(fin.total_devoluciones, 0)
				)
			) AS saldo_reserva,

			-- PAGOS REGISTRADOS
			COALESCE(pagos.lista, '[]'::JSON) AS pagos,

			-- ANTICIPOS REGISTRADOS
			COALESCE(anticipos.lista, '[]'::JSON) AS anticipos,

			-- HISTORIAL DE MOVIMIENTOS
			COALESCE(movimientos.lista, '[]'::JSON) AS movimientos

		FROM recepcion.reserva r

		INNER JOIN recepcion.hospedaje he
			ON he.hospedaje_id = r.hospedaje_id

		INNER JOIN recepcion.habitacion h
			ON h.habitacion_id = r.habitacion_id

		INNER JOIN recepcion.categoria c
			ON c.categoria_id = h.categoria_id

		INNER JOIN recepcion.nivel n
			ON n.nivel_id = h.nivel_id

		LEFT JOIN recepcion.grupo_reserva grupo
			ON grupo.grupo_reserva_id = r.grupo_reserva_id

		-- =====================================================
		-- PERSONAS DE LA RESERVA
		-- =====================================================
		LEFT JOIN LATERAL (
			SELECT JSON_AGG(
				JSON_BUILD_OBJECT(
					'persona_id', p.persona_id,
					'nombres', p.nombres,
					'apellidos', p.apellidos,
					'tipo_documento', p.tipo_documento,
					'numero_documento', p.numero_documento,
					'expedicion', p.expedicion,
					'fecha_nacimiento', p.fecha_nacimiento,
					'telefono', p.telefono,
					'email', p.email,
					'direccion', p.direccion,
					'es_titular', pr.es_titular,
					'observaciones', pr.observaciones
				)
				ORDER BY pr.es_titular DESC, p.nombres
			) AS lista

			FROM recepcion.persona_reserva pr

			INNER JOIN comun.persona p
				ON p.persona_id = pr.persona_id

			WHERE pr.reserva_id = r.reserva_id
		) personas ON TRUE

		-- =====================================================
		-- RESUMEN FINANCIERO
		-- =====================================================
		LEFT JOIN LATERAL (
			SELECT
				COALESCE(SUM(a.importe_original), 0)
					AS total_anticipos,

				COALESCE((
					SELECT SUM(dd.importe_devuelto)

					FROM recepcion.detalle_devolucion dd

					INNER JOIN recepcion.devolucion d
						ON d.devolucion_id = dd.devolucion_id

					WHERE d.reserva_id = r.reserva_id
					  AND d.estado = 'REALIZADA'
				), 0) AS total_devoluciones

			FROM recepcion.anticipo a

			INNER JOIN recepcion.pago p
				ON p.pago_id = a.pago_id

			WHERE a.reserva_id = r.reserva_id
			  AND a.estado <> 'ANULADO'
			  AND p.estado = 'REGISTRADO'

		) fin ON TRUE

		-- =====================================================
		-- PAGOS Y SUS DETALLES
		-- =====================================================
		LEFT JOIN LATERAL (
			SELECT JSON_AGG(
				JSON_BUILD_OBJECT(
					'pago_id', p.pago_id,
					'numero_pago', p.numero_pago,
					'fecha_pago', p.fecha_pago,
					'importe', p.importe,
					'referencia', p.referencia,
					'comprobante_url', p.comprobante_url,
					'estado', p.estado,
					'observaciones', p.observaciones,

					'metodo_pago_id', mp.metodo_pago_id,
					'metodo_pago', mp.nombre,
					'metodo_codigo', mp.codigo,

					'detalles', COALESCE(detalles.lista, '[]'::JSON)
				)
				ORDER BY p.fecha_pago DESC, p.pago_id DESC
			) AS lista

			FROM recepcion.pago p

			INNER JOIN recepcion.metodo_pago mp
				ON mp.metodo_pago_id = p.metodo_pago_id

			LEFT JOIN LATERAL (
				SELECT JSON_AGG(
					JSON_BUILD_OBJECT(
						'detalle_pago_id', dp.detalle_pago_id,
						'concepto', dp.concepto,
						'importe', dp.importe
					)
					ORDER BY dp.detalle_pago_id
				) AS lista

				FROM recepcion.detalle_pago dp
				WHERE dp.pago_id = p.pago_id
			) detalles ON TRUE

			WHERE p.reserva_id = r.reserva_id

		) pagos ON TRUE

		-- =====================================================
		-- ANTICIPOS Y SUS APLICACIONES
		-- =====================================================
		LEFT JOIN LATERAL (
			SELECT JSON_AGG(
				JSON_BUILD_OBJECT(
					'anticipo_id', a.anticipo_id,
					'pago_id', a.pago_id,
					'importe_original', a.importe_original,
					'estado', a.estado,
					'created_at', a.created_at,

					'metodo_pago', mp.nombre,
					'metodo_codigo', mp.codigo,

					'referencia', p.referencia,

					'aplicaciones', COALESCE(
						aplicaciones.lista,
						'[]'::JSON
					)
				)
				ORDER BY a.created_at DESC, a.anticipo_id DESC
			) AS lista

			FROM recepcion.anticipo a

			INNER JOIN recepcion.pago p
				ON p.pago_id = a.pago_id

			INNER JOIN recepcion.metodo_pago mp
				ON mp.metodo_pago_id = p.metodo_pago_id

			LEFT JOIN LATERAL (
				SELECT JSON_AGG(
					JSON_BUILD_OBJECT(
						'aplicacion_anticipo_id',
						aa.aplicacion_anticipo_id,

						'movimiento_cuenta_id',
						aa.movimiento_cuenta_id,

						'importe_aplicado',
						aa.importe_aplicado,

						'saldo_disponible',
						aa.saldo_disponible,

						'saldo_pendiente',
						aa.saldo_pendiente,

						'fecha_aplicacion',
						aa.fecha_aplicacion,

						'observaciones',
						aa.observaciones,

						'estado',
						aa.estado,

						'fecha_anulacion',
						aa.fecha_anulacion
					)
					ORDER BY aa.fecha_aplicacion DESC
				) AS lista

				FROM recepcion.aplicacion_anticipo aa

				WHERE aa.anticipo_id = a.anticipo_id

			) aplicaciones ON TRUE

			WHERE a.reserva_id = r.reserva_id

		) anticipos ON TRUE

		-- =====================================================
		-- MOVIMIENTOS DE CUENTA
		-- =====================================================
		LEFT JOIN LATERAL (
			SELECT JSON_AGG(
				JSON_BUILD_OBJECT(
					'movimiento_cuenta_id',
					mc.movimiento_cuenta_id,

					'pago_id',
					mc.pago_id,

					'anticipo_id',
					mc.anticipo_id,

					'devolucion_id',
					mc.devolucion_id,

					'tipo',
					mc.tipo,

					'concepto',
					mc.concepto,

					'fecha_movimiento',
					mc.fecha_movimiento,

					'cargo',
					mc.cargo,

					'abono',
					mc.abono,

					'observaciones',
					mc.observaciones,

					'registrado_por_usuario_id',
					mc.registrado_por_usuario_id
				)
				ORDER BY mc.fecha_movimiento DESC,
				         mc.movimiento_cuenta_id DESC
			) AS lista

			FROM recepcion.movimiento_cuenta mc

			WHERE
				-- Movimientos de pagos de esta reserva
				(
					mc.pago_id IS NOT NULL
					AND EXISTS (
						SELECT 1
						FROM recepcion.pago p
						WHERE p.pago_id = mc.pago_id
						  AND p.reserva_id = r.reserva_id
					)
				)

				OR

				-- Movimientos de anticipos de esta reserva
				(
					mc.anticipo_id IS NOT NULL
					AND EXISTS (
						SELECT 1
						FROM recepcion.anticipo a
						WHERE a.anticipo_id = mc.anticipo_id
						  AND a.reserva_id = r.reserva_id
					)
				)

				OR

				-- Movimientos de devoluciones de esta reserva
				(
					mc.devolucion_id IS NOT NULL
					AND EXISTS (
						SELECT 1
						FROM recepcion.devolucion d
						WHERE d.devolucion_id = mc.devolucion_id
						  AND d.reserva_id = r.reserva_id
					)
				)

		) movimientos ON TRUE

		WHERE r.reserva_id = $1;
	`;

	const resultado = await client.query(query, [reservaId]);

	return resultado.rows[0] || null;
};

module.exports = {
	consultarDisponibilidad,
	registrarReserva,

	obtenerReservaPorId,
	listarReservas,
};

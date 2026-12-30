const listarHabitaciones = async (client) => {
	const query = `
        SELECT
            h.habitacion_id,
            h.categoria_id,
            c.nombre AS categoria,
            h.nivel_id,
            n.nombre AS nivel,
            h.numero,
            h.nombre,
            h.detalle,
            h.descripcion,
            h.estado,
            h.activo,
            h.created_at,
            h.updated_at
        FROM recepcion.habitacion h
        INNER JOIN recepcion.categoria c
            ON c.categoria_id = h.categoria_id
        INNER JOIN recepcion.nivel n
            ON n.nivel_id = h.nivel_id
        ORDER BY
            h.posicion ASC,
            h.numero ASC;
    `;

	const resultado = await client.query(query);
	return resultado.rows;
};

const buscarHabitacionPorId = async (client, habitacionId) => {
	const query = `
        SELECT *
        FROM recepcion.habitacion
        WHERE habitacion_id = $1;
    `;

	const resultado = await client.query(query, [habitacionId]);
	return resultado.rows[0] || null;
};

const buscarHabitacionPorNumero = async (
	client,
	numero,
	habitacionId = null,
) => {
	const query = `
        SELECT habitacion_id
        FROM recepcion.habitacion
        WHERE numero = $1
          AND ($2::INTEGER IS NULL OR habitacion_id <> $2);
    `;

	const resultado = await client.query(query, [numero, habitacionId]);

	return resultado.rows[0] || null;
};

const buscarCategoriaPorId = async (client, categoriaId) => {
	const query = `
        SELECT categoria_id
        FROM recepcion.categoria
        WHERE categoria_id = $1;
    `;

	const resultado = await client.query(query, [categoriaId]);
	return resultado.rows[0] || null;
};

const buscarNivelPorId = async (client, nivelId) => {
	const query = `
        SELECT nivel_id
        FROM recepcion.nivel
        WHERE nivel_id = $1;
    `;

	const resultado = await client.query(query, [nivelId]);
	return resultado.rows[0] || null;
};

const crearHabitacion = async (client, datos) => {
	const query = `
        INSERT INTO recepcion.habitacion (
            categoria_id,
            nivel_id,
            numero,
            nombre,
            detalle,
            descripcion,
            estado,
            activo
        )
        VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		datos.categoria_id,
		datos.nivel_id,
		datos.numero,
		datos.nombre,
		datos.detalle,
		datos.descripcion,
		datos.estado,
		datos.activo,
	]);

	return resultado.rows[0];
};

const editarHabitacion = async (client, habitacionId, datos) => {
	const query = `
        UPDATE recepcion.habitacion
        SET
            categoria_id = $2,
            nivel_id = $3,
            numero = $4,
            nombre = $5,
            detalle = $6,
            descripcion = $7,
            updated_at = NOW()
        WHERE habitacion_id = $1
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		habitacionId,
		datos.categoria_id,
		datos.nivel_id,
		datos.numero,
		datos.nombre,
		datos.detalle,
		datos.descripcion,
	]);

	return resultado.rows[0] || null;
};

const cambiarEstadoHabitacion = async (client, habitacionId, estado) => {
	const query = `
        UPDATE recepcion.habitacion
        SET estado = $2,
            updated_at = NOW()
        WHERE habitacion_id = $1
        RETURNING *;
    `;

	const resultado = await client.query(query, [habitacionId, estado]);

	return resultado.rows[0] || null;
};

const cambiarActivoHabitacion = async (client, habitacionId, activo) => {
	const query = `
        UPDATE recepcion.habitacion
        SET activo = $2,
            updated_at = NOW()
        WHERE habitacion_id = $1
        RETURNING *;
    `;

	const resultado = await client.query(query, [habitacionId, activo]);

	return resultado.rows[0] || null;
};

// ==========================================
// IMÁGENES DE HABITACIONES
// ==========================================
const bloquearHabitacionPorId = async (client, habitacionId) => {
	const query = `
        SELECT habitacion_id
        FROM recepcion.habitacion
        WHERE habitacion_id = $1
        FOR UPDATE;
    `;

	const resultado = await client.query(query, [habitacionId]);
	return resultado.rows[0] || null;
};

const listarImagenesHabitacion = async (client, habitacionId) => {
	const query = `
        SELECT
            imagen_habitacion_id,
            habitacion_id,
            url,
            nombre,
            orden,
            created_at
        FROM recepcion.imagen_habitacion
        WHERE habitacion_id = $1
        ORDER BY orden ASC;
    `;

	const resultado = await client.query(query, [habitacionId]);
	return resultado.rows;
};

const registrarImagenHabitacion = async (client, datos) => {
	const query = `
        INSERT INTO recepcion.imagen_habitacion (
            habitacion_id,
            url,
            nombre,
            orden
        )
        VALUES ($1, $2, $3, $4)
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		datos.habitacion_id,
		datos.url,
		datos.nombre,
		datos.orden,
	]);

	return resultado.rows[0];
};

const buscarImagenHabitacionPorId = async (
	client,
	imagenHabitacionId,
	habitacionId,
) => {
	const query = `
        SELECT *
        FROM recepcion.imagen_habitacion
        WHERE imagen_habitacion_id = $1
          AND habitacion_id = $2;
    `;

	const resultado = await client.query(query, [
		imagenHabitacionId,
		habitacionId,
	]);

	return resultado.rows[0] || null;
};

const eliminarImagenHabitacion = async (
	client,
	imagenHabitacionId,
	habitacionId,
) => {
	const query = `
        DELETE FROM recepcion.imagen_habitacion
        WHERE imagen_habitacion_id = $1
          AND habitacion_id = $2
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		imagenHabitacionId,
		habitacionId,
	]);

	return resultado.rows[0] || null;
};

// ==========================================
// HABITACIONES CON RESERVAS
// ==========================================
const listarHabitacionesConReservas = async (client) => {
	const query = `
        SELECT
            h.habitacion_id,
            h.categoria_id,
            c.nombre AS categoria,
            c.precio_antes,
            c.precio_ahora AS precio_noche,
            h.nivel_id,
            n.nombre AS nivel,
            h.numero,
            h.nombre,
            h.posicion,
            h.detalle,
            h.descripcion,
            h.estado,
            h.activo,

            -- CAPACIDAD DE LA HABITACION
            COALESCE(cap.capacidad, 0) AS capacidad,
            COALESCE(cap.detalle_capacidad, '[]'::JSONB)
                AS detalle_capacidad,

            -- COMPOSICION DE CAMAS
            COALESCE(cam.cantidad_camas, 0) AS cantidad_camas,
            COALESCE(cam.camas, '[]'::JSONB) AS camas,

            -- RESERVAS FUTURAS
            COALESCE(res.reservas, '[]'::JSONB) AS reservas

        FROM recepcion.habitacion h

        INNER JOIN recepcion.categoria c
            ON c.categoria_id = h.categoria_id

        INNER JOIN recepcion.nivel n
            ON n.nivel_id = h.nivel_id

        -- CAPACIDAD
        LEFT JOIN LATERAL (
            SELECT
                COALESCE(SUM(capacidades.cantidad), 0)::INTEGER AS capacidad,

                JSONB_AGG(
                    JSONB_BUILD_OBJECT(
                        'capacidad_id', capacidades.capacidad_id,
                        'tipo', capacidades.tipo,
                        'detalle', capacidades.detalle,
                        'cantidad', capacidades.cantidad
                    )
                    ORDER BY capacidades.tipo
                ) AS detalle_capacidad

            FROM (
                SELECT
                    ca.capacidad_id,
                    ca.tipo,
                    ca.detalle,
                    SUM(cg.cantidad)::INTEGER AS cantidad

                FROM recepcion.habitacion_grupo hg

                INNER JOIN recepcion.capacidad_grupo cg
                    ON cg.grupo_id = hg.grupo_id

                INNER JOIN recepcion.capacidad ca
                    ON ca.capacidad_id = cg.capacidad_id

                WHERE hg.habitacion_id = h.habitacion_id

                GROUP BY
                    ca.capacidad_id,
                    ca.tipo,
                    ca.detalle
            ) capacidades
        ) cap ON TRUE

        -- CAMAS
        LEFT JOIN LATERAL (
            SELECT
                COUNT(*)::INTEGER AS cantidad_camas,

                JSONB_AGG(
                    JSONB_BUILD_OBJECT(
                        'habitacion_cama_id', hc.habitacion_cama_id,
                        'cama_id', ca.cama_id,
                        'nombre', ca.nombre,
                        'detalle', ca.detalle,
                        'cantidad', hc.cantidad,
                        'referencia', hc.referencia
                    )
                    ORDER BY ca.nombre
                ) AS camas

            FROM recepcion.habitacion_cama hc

            INNER JOIN recepcion.cama ca
                ON ca.cama_id = hc.cama_id

            WHERE hc.habitacion_id = h.habitacion_id
              AND hc.cantidad > 0
        ) cam ON TRUE

        -- RESERVAS FUTURAS DE LA HABITACION
        LEFT JOIN LATERAL (
            SELECT
                JSONB_AGG(
                    JSONB_BUILD_OBJECT(
                        'reserva_id', r.reserva_id,
                        'codigo_reserva', r.codigo_reserva,
                        'estado', r.estado,
                        'condicion', r.condicion,
                        'fecha_inicial', hos.fecha_inicial,
                        'hora_inicial', hos.hora_inicial,
                        'fecha_final', hos.fecha_final,
                        'hora_final', hos.hora_final,
                        'noches', hos.noches,
                        'precio_noche', hos.precio_noche
                    )
                    ORDER BY
                        hos.fecha_inicial ASC,
                        hos.hora_inicial ASC
                ) AS reservas

            FROM recepcion.reserva r

            INNER JOIN recepcion.hospedaje hos
                ON hos.hospedaje_id = r.hospedaje_id

            WHERE r.habitacion_id = h.habitacion_id
              AND r.estado IN ('PENDIENTE', 'CONFIRMADA')
              AND r.condicion = 'HABILITADO'
              AND (hos.fecha_final + hos.hora_final) > NOW()
        ) res ON TRUE

        WHERE h.activo = 'ACTIVO'

        ORDER BY
            h.posicion ASC NULLS LAST,
            h.numero ASC;
    `;

	const resultado = await client.query(query);

	return resultado.rows;
};

module.exports = {
	listarHabitaciones,
	buscarHabitacionPorId,
	buscarHabitacionPorNumero,
	buscarCategoriaPorId,
	buscarNivelPorId,
	crearHabitacion,
	editarHabitacion,
	cambiarEstadoHabitacion,
	cambiarActivoHabitacion,

	bloquearHabitacionPorId,
	listarImagenesHabitacion,
	registrarImagenHabitacion,
	buscarImagenHabitacionPorId,
	eliminarImagenHabitacion,

	listarHabitacionesConReservas,
};

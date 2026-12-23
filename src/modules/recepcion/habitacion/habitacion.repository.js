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
        ORDER BY h.habitacion_id;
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
};

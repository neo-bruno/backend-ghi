const { pool } = require("../../../config/database");

// =====================================================
// LISTAR CAMAS ASIGNADAS A HABITACIONES
// =====================================================
const listarHabitacionesCamas = async (cliente = pool) => {
	const consulta = `
        SELECT
            hc.habitacion_cama_id,
            hc.habitacion_id,
            h.numero AS habitacion_numero,
            h.nombre AS habitacion_nombre,
            hc.cama_id,
            c.nombre AS cama_nombre,
            c.detalle AS cama_detalle,
            hc.cantidad,
            hc.referencia
        FROM recepcion.habitacion_cama hc
        INNER JOIN recepcion.habitacion h
            ON h.habitacion_id = hc.habitacion_id
        INNER JOIN recepcion.cama c
            ON c.cama_id = hc.cama_id
        ORDER BY h.numero, c.nombre, hc.referencia
    `;

	const resultado = await cliente.query(consulta);

	return resultado.rows;
};

// =====================================================
// BUSCAR ASIGNACIÓN POR ID
// =====================================================
const buscarHabitacionCamaPorId = async (cliente, habitacionCamaId) => {
	const consulta = `
        SELECT
            hc.habitacion_cama_id,
            hc.habitacion_id,
            h.numero AS habitacion_numero,
            h.nombre AS habitacion_nombre,
            hc.cama_id,
            c.nombre AS cama_nombre,
            c.detalle AS cama_detalle,
            hc.cantidad,
            hc.referencia
        FROM recepcion.habitacion_cama hc
        INNER JOIN recepcion.habitacion h
            ON h.habitacion_id = hc.habitacion_id
        INNER JOIN recepcion.cama c
            ON c.cama_id = hc.cama_id
        WHERE hc.habitacion_cama_id = $1
    `;

	const resultado = await cliente.query(consulta, [habitacionCamaId]);

	return resultado.rows[0] || null;
};

// =====================================================
// CREAR ASIGNACIÓN
// =====================================================
const crearHabitacionCama = async (cliente, datos) => {
	const consulta = `
        INSERT INTO recepcion.habitacion_cama (
            habitacion_id,
            cama_id,
            cantidad,
            referencia
        )
        VALUES ($1, $2, $3, $4)
        RETURNING
            habitacion_cama_id,
            habitacion_id,
            cama_id,
            cantidad,
            referencia
    `;

	const valores = [
		datos.habitacion_id,
		datos.cama_id,
		datos.cantidad,
		datos.referencia,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0];
};

// =====================================================
// EDITAR ASIGNACIÓN
// =====================================================
const editarHabitacionCama = async (cliente, habitacionCamaId, datos) => {
	const consulta = `
        UPDATE recepcion.habitacion_cama
        SET
            habitacion_id = $1,
            cama_id = $2,
            cantidad = $3,
            referencia = $4
        WHERE habitacion_cama_id = $5
        RETURNING
            habitacion_cama_id,
            habitacion_id,
            cama_id,
            cantidad,
            referencia
    `;

	const valores = [
		datos.habitacion_id,
		datos.cama_id,
		datos.cantidad,
		datos.referencia,
		habitacionCamaId,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0] || null;
};

// =====================================================
// ELIMINAR CONFIGURACIÓN DE LENCERÍA DE LA CAMA
// =====================================================
const eliminarLenceriaHabitacionCama = async (cliente, habitacionCamaId) => {
	const consulta = `
        DELETE FROM recepcion.habitacion_cama_lenceria
        WHERE habitacion_cama_id = $1
    `;

	const resultado = await cliente.query(consulta, [habitacionCamaId]);

	return resultado.rowCount;
};

// =====================================================
// ELIMINAR ASIGNACIÓN
// =====================================================
const eliminarHabitacionCama = async (cliente, habitacionCamaId) => {
	const consulta = `
        DELETE FROM recepcion.habitacion_cama
        WHERE habitacion_cama_id = $1
        RETURNING habitacion_cama_id
    `;

	const resultado = await cliente.query(consulta, [habitacionCamaId]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarHabitacionesCamas,
	buscarHabitacionCamaPorId,
	crearHabitacionCama,
	editarHabitacionCama,
	eliminarLenceriaHabitacionCama,
	eliminarHabitacionCama,
};

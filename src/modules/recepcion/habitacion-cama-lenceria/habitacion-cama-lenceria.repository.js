const { pool } = require("../../../config/database");

// =====================================================
// LISTAR LENCERÍA DE CAMAS ASIGNADAS A HABITACIONES
// =====================================================
const listarHabitacionesCamasLenceria = async (cliente = pool) => {
	const consulta = `
        SELECT
            hcl.habitacion_cama_lenceria_id,
            hcl.habitacion_cama_id,

            hc.habitacion_id,
            h.numero AS habitacion_numero,
            h.nombre AS habitacion_nombre,

            hc.cama_id,
            c.nombre AS cama_nombre,
            c.detalle AS cama_detalle,
            hc.referencia AS cama_referencia,

            hcl.lenceria_id,
            l.nombre AS lenceria_nombre,
            l.descripcion AS lenceria_descripcion,
            l.categoria_lenceria_id,
            cl.nombre AS categoria_lenceria_nombre,

            hcl.cantidad_requerida,
            hcl.obligatorio,
            hcl.observaciones

        FROM recepcion.habitacion_cama_lenceria hcl

        INNER JOIN recepcion.habitacion_cama hc
            ON hc.habitacion_cama_id = hcl.habitacion_cama_id

        INNER JOIN recepcion.habitacion h
            ON h.habitacion_id = hc.habitacion_id

        INNER JOIN recepcion.cama c
            ON c.cama_id = hc.cama_id

        INNER JOIN recepcion.lenceria l
            ON l.lenceria_id = hcl.lenceria_id

        INNER JOIN recepcion.categoria_lenceria cl
            ON cl.categoria_lenceria_id = l.categoria_lenceria_id

        ORDER BY
            h.numero,
            c.nombre,
            hc.referencia,
            l.nombre
    `;

	const resultado = await cliente.query(consulta);

	return resultado.rows;
};

// =====================================================
// BUSCAR REGISTRO POR ID
// =====================================================
const buscarHabitacionCamaLenceriaPorId = async (
	cliente,
	habitacionCamaLenceriaId,
) => {
	const consulta = `
        SELECT
            hcl.habitacion_cama_lenceria_id,
            hcl.habitacion_cama_id,
            hcl.lenceria_id,
            hcl.cantidad_requerida,
            hcl.obligatorio,
            hcl.observaciones
        FROM recepcion.habitacion_cama_lenceria hcl
        WHERE hcl.habitacion_cama_lenceria_id = $1
    `;

	const resultado = await cliente.query(consulta, [habitacionCamaLenceriaId]);

	return resultado.rows[0] || null;
};

// =====================================================
// CREAR CONFIGURACIÓN DE LENCERÍA
// =====================================================
const crearHabitacionCamaLenceria = async (cliente, datos) => {
	const consulta = `
        INSERT INTO recepcion.habitacion_cama_lenceria (
            habitacion_cama_id,
            lenceria_id,
            cantidad_requerida,
            obligatorio,
            observaciones
        )
        VALUES ($1, $2, $3, $4, $5)
        RETURNING
            habitacion_cama_lenceria_id,
            habitacion_cama_id,
            lenceria_id,
            cantidad_requerida,
            obligatorio,
            observaciones
    `;

	const valores = [
		datos.habitacion_cama_id,
		datos.lenceria_id,
		datos.cantidad_requerida,
		datos.obligatorio,
		datos.observaciones,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0];
};

// =====================================================
// ACTUALIZAR CONFIGURACIÓN DE LENCERÍA
// =====================================================
const actualizarHabitacionCamaLenceria = async (
	cliente,
	habitacionCamaLenceriaId,
	datos,
) => {
	const consulta = `
        UPDATE recepcion.habitacion_cama_lenceria
        SET
            habitacion_cama_id = $1,
            lenceria_id = $2,
            cantidad_requerida = $3,
            obligatorio = $4,
            observaciones = $5
        WHERE habitacion_cama_lenceria_id = $6
        RETURNING
            habitacion_cama_lenceria_id,
            habitacion_cama_id,
            lenceria_id,
            cantidad_requerida,
            obligatorio,
            observaciones
    `;

	const valores = [
		datos.habitacion_cama_id,
		datos.lenceria_id,
		datos.cantidad_requerida,
		datos.obligatorio,
		datos.observaciones,
		habitacionCamaLenceriaId,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0] || null;
};

// =====================================================
// ELIMINAR CONFIGURACIÓN DE LENCERÍA
// =====================================================
const eliminarHabitacionCamaLenceria = async (
	cliente,
	habitacionCamaLenceriaId,
) => {
	const consulta = `
        DELETE FROM recepcion.habitacion_cama_lenceria
        WHERE habitacion_cama_lenceria_id = $1
        RETURNING habitacion_cama_lenceria_id
    `;

	const resultado = await cliente.query(consulta, [habitacionCamaLenceriaId]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarHabitacionesCamasLenceria,
	buscarHabitacionCamaLenceriaPorId,
	crearHabitacionCamaLenceria,
	actualizarHabitacionCamaLenceria,
	eliminarHabitacionCamaLenceria,
};

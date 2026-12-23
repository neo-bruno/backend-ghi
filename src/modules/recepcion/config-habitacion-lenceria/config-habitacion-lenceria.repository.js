const { pool } = require("../../../config/database");

// =====================================================
// LISTAR CONFIGURACIONES
// =====================================================
const listarConfiguraciones = async (cliente = pool) => {
	const consulta = `
        SELECT
            chl.config_habitacion_lenceria_id,
            chl.habitacion_id,
            h.numero AS habitacion_numero,
            h.nombre AS habitacion_nombre,
            chl.lenceria_id,
            l.nombre AS lenceria_nombre,
            chl.cantidad_requerida,
            chl.observaciones
        FROM recepcion.config_habitacion_lenceria chl
        INNER JOIN recepcion.habitacion h
            ON h.habitacion_id = chl.habitacion_id
        INNER JOIN recepcion.lenceria l
            ON l.lenceria_id = chl.lenceria_id
        ORDER BY h.numero, l.nombre
    `;

	const resultado = await cliente.query(consulta);

	return resultado.rows;
};

// =====================================================
// BUSCAR CONFIGURACIÓN POR ID
// =====================================================
const buscarConfiguracionPorId = async (
	cliente,
	configHabitacionLenceriaId,
) => {
	const consulta = `
        SELECT
            chl.config_habitacion_lenceria_id,
            chl.habitacion_id,
            h.numero AS habitacion_numero,
            h.nombre AS habitacion_nombre,
            chl.lenceria_id,
            l.nombre AS lenceria_nombre,
            chl.cantidad_requerida,
            chl.observaciones
        FROM recepcion.config_habitacion_lenceria chl
        INNER JOIN recepcion.habitacion h
            ON h.habitacion_id = chl.habitacion_id
        INNER JOIN recepcion.lenceria l
            ON l.lenceria_id = chl.lenceria_id
        WHERE chl.config_habitacion_lenceria_id = $1
    `;

	const resultado = await cliente.query(consulta, [configHabitacionLenceriaId]);

	return resultado.rows[0] || null;
};

// =====================================================
// CREAR CONFIGURACIÓN
// =====================================================
const crearConfiguracion = async (cliente, datos) => {
	const consulta = `
        INSERT INTO recepcion.config_habitacion_lenceria (
            habitacion_id,
            lenceria_id,
            cantidad_requerida,
            observaciones
        )
        VALUES ($1, $2, $3, $4)
        RETURNING
            config_habitacion_lenceria_id,
            habitacion_id,
            lenceria_id,
            cantidad_requerida,
            observaciones
    `;

	const valores = [
		datos.habitacion_id,
		datos.lenceria_id,
		datos.cantidad_requerida,
		datos.observaciones,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0];
};

// =====================================================
// EDITAR CONFIGURACIÓN
// =====================================================
const editarConfiguracion = async (
	cliente,
	configHabitacionLenceriaId,
	datos,
) => {
	const consulta = `
        UPDATE recepcion.config_habitacion_lenceria
        SET
            habitacion_id = $1,
            lenceria_id = $2,
            cantidad_requerida = $3,
            observaciones = $4
        WHERE config_habitacion_lenceria_id = $5
        RETURNING
            config_habitacion_lenceria_id,
            habitacion_id,
            lenceria_id,
            cantidad_requerida,
            observaciones
    `;

	const valores = [
		datos.habitacion_id,
		datos.lenceria_id,
		datos.cantidad_requerida,
		datos.observaciones,
		configHabitacionLenceriaId,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0] || null;
};

// =====================================================
// ELIMINAR CONFIGURACIÓN
// =====================================================
const eliminarConfiguracion = async (cliente, configHabitacionLenceriaId) => {
	const consulta = `
        DELETE FROM recepcion.config_habitacion_lenceria
        WHERE config_habitacion_lenceria_id = $1
        RETURNING config_habitacion_lenceria_id
    `;

	const resultado = await cliente.query(consulta, [configHabitacionLenceriaId]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarConfiguraciones,
	buscarConfiguracionPorId,
	crearConfiguracion,
	editarConfiguracion,
	eliminarConfiguracion,
};

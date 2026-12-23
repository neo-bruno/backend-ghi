const { pool } = require("../../../config/database");

// =====================================================
// LISTAR LENCERÍA
// =====================================================
const listarLenceria = async (cliente = pool) => {
	const consulta = `
        SELECT
            l.lenceria_id,
            l.categoria_lenceria_id,
            cl.nombre AS categoria_nombre,
            l.nombre,
            l.descripcion,
            l.controla_por_unidad,
            l.estado_conservacion,
            l.estado_limpieza,
            l.estado_mantenimiento,
            l.estado
        FROM recepcion.lenceria l
        INNER JOIN recepcion.categoria_lenceria cl
            ON cl.categoria_lenceria_id = l.categoria_lenceria_id
        ORDER BY l.nombre ASC
    `;

	const resultado = await cliente.query(consulta);

	return resultado.rows;
};

// =====================================================
// BUSCAR LENCERÍA POR ID
// =====================================================
const buscarLenceriaPorId = async (cliente, lenceriaId) => {
	const consulta = `
        SELECT
            l.lenceria_id,
            l.categoria_lenceria_id,
            cl.nombre AS categoria_nombre,
            l.nombre,
            l.descripcion,
            l.controla_por_unidad,
            l.estado_conservacion,
            l.estado_limpieza,
            l.estado_mantenimiento,
            l.estado
        FROM recepcion.lenceria l
        INNER JOIN recepcion.categoria_lenceria cl
            ON cl.categoria_lenceria_id = l.categoria_lenceria_id
        WHERE l.lenceria_id = $1
    `;

	const resultado = await cliente.query(consulta, [lenceriaId]);

	return resultado.rows[0] || null;
};

// =====================================================
// CREAR LENCERÍA
// =====================================================
const crearLenceria = async (cliente, datos) => {
	const consulta = `
        INSERT INTO recepcion.lenceria (
            categoria_lenceria_id,
            nombre,
            descripcion,
            controla_por_unidad,
            estado_conservacion,
            estado_limpieza,
            estado_mantenimiento
        )
        VALUES ($1, $2, $3, $4, $5, $6, $7)
        RETURNING
            lenceria_id,
            categoria_lenceria_id,
            nombre,
            descripcion,
            controla_por_unidad,
            estado_conservacion,
            estado_limpieza,
            estado_mantenimiento,
            estado
    `;

	const valores = [
		datos.categoria_lenceria_id,
		datos.nombre,
		datos.descripcion,
		datos.controla_por_unidad,
		datos.estado_conservacion,
		datos.estado_limpieza,
		datos.estado_mantenimiento,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0];
};

// =====================================================
// EDITAR LENCERÍA
// =====================================================
const editarLenceria = async (cliente, lenceriaId, datos) => {
	const consulta = `
        UPDATE recepcion.lenceria
        SET
            categoria_lenceria_id = $1,
            nombre = $2,
            descripcion = $3,
            controla_por_unidad = $4,
            estado_conservacion = $5,
            estado_limpieza = $6,
            estado_mantenimiento = $7
        WHERE lenceria_id = $8
        RETURNING
            lenceria_id,
            categoria_lenceria_id,
            nombre,
            descripcion,
            controla_por_unidad,
            estado_conservacion,
            estado_limpieza,
            estado_mantenimiento,
            estado
    `;

	const valores = [
		datos.categoria_lenceria_id,
		datos.nombre,
		datos.descripcion,
		datos.controla_por_unidad,
		datos.estado_conservacion,
		datos.estado_limpieza,
		datos.estado_mantenimiento,
		lenceriaId,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0] || null;
};

// =====================================================
// CAMBIAR ESTADO
// =====================================================
const cambiarEstadoLenceria = async (cliente, lenceriaId, estado) => {
	const consulta = `
        UPDATE recepcion.lenceria
        SET estado = $1
        WHERE lenceria_id = $2
        RETURNING
            lenceria_id,
            categoria_lenceria_id,
            nombre,
            descripcion,
            controla_por_unidad,
            estado_conservacion,
            estado_limpieza,
            estado_mantenimiento,
            estado
    `;

	const resultado = await cliente.query(consulta, [estado, lenceriaId]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarLenceria,
	buscarLenceriaPorId,
	crearLenceria,
	editarLenceria,
	cambiarEstadoLenceria,
};

const { pool } = require("../../../config/database");

// =====================================================
// LISTAR COMPOSICIONES DE CAMA
// =====================================================
const listarComposicionesCama = async (cliente = pool) => {
	const consulta = `
        SELECT
            cc.composicion_cama_id,
            cc.cama_id,
            c.nombre AS cama_nombre,
            cc.lenceria_id,
            l.nombre AS lenceria_nombre,
            cc.cantidad_requerida,
            cc.obligatorio
        FROM recepcion.composicion_cama cc
        INNER JOIN recepcion.cama c
            ON c.cama_id = cc.cama_id
        INNER JOIN recepcion.lenceria l
            ON l.lenceria_id = cc.lenceria_id
        ORDER BY c.nombre, l.nombre
    `;

	const resultado = await cliente.query(consulta);

	return resultado.rows;
};

// =====================================================
// BUSCAR COMPOSICIÓN POR ID
// =====================================================
const buscarComposicionCamaPorId = async (cliente, composicionCamaId) => {
	const consulta = `
        SELECT
            cc.composicion_cama_id,
            cc.cama_id,
            c.nombre AS cama_nombre,
            cc.lenceria_id,
            l.nombre AS lenceria_nombre,
            cc.cantidad_requerida,
            cc.obligatorio
        FROM recepcion.composicion_cama cc
        INNER JOIN recepcion.cama c
            ON c.cama_id = cc.cama_id
        INNER JOIN recepcion.lenceria l
            ON l.lenceria_id = cc.lenceria_id
        WHERE cc.composicion_cama_id = $1
    `;

	const resultado = await cliente.query(consulta, [composicionCamaId]);

	return resultado.rows[0] || null;
};

// =====================================================
// CREAR COMPOSICIÓN
// =====================================================
const crearComposicionCama = async (cliente, datos) => {
	const consulta = `
        INSERT INTO recepcion.composicion_cama (
            cama_id,
            lenceria_id,
            cantidad_requerida,
            obligatorio
        )
        VALUES ($1, $2, $3, $4)
        RETURNING
            composicion_cama_id,
            cama_id,
            lenceria_id,
            cantidad_requerida,
            obligatorio
    `;

	const valores = [
		datos.cama_id,
		datos.lenceria_id,
		datos.cantidad_requerida,
		datos.obligatorio,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0];
};

// =====================================================
// EDITAR COMPOSICIÓN
// =====================================================
const editarComposicionCama = async (cliente, composicionCamaId, datos) => {
	const consulta = `
        UPDATE recepcion.composicion_cama
        SET
            cama_id = $1,
            lenceria_id = $2,
            cantidad_requerida = $3,
            obligatorio = $4
        WHERE composicion_cama_id = $5
        RETURNING
            composicion_cama_id,
            cama_id,
            lenceria_id,
            cantidad_requerida,
            obligatorio
    `;

	const valores = [
		datos.cama_id,
		datos.lenceria_id,
		datos.cantidad_requerida,
		datos.obligatorio,
		composicionCamaId,
	];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0] || null;
};

// =====================================================
// ELIMINAR COMPOSICIÓN
// =====================================================
const eliminarComposicionCama = async (cliente, composicionCamaId) => {
	const consulta = `
        DELETE FROM recepcion.composicion_cama
        WHERE composicion_cama_id = $1
        RETURNING composicion_cama_id
    `;

	const resultado = await cliente.query(consulta, [composicionCamaId]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarComposicionesCama,
	buscarComposicionCamaPorId,
	crearComposicionCama,
	editarComposicionCama,
	eliminarComposicionCama,
};

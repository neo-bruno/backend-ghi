const { pool } = require("../../../config/database");

// =====================================================
// LISTAR CATEGORÍAS DE LENCERÍA
// =====================================================
const listarCategoriasLenceria = async (cliente = pool) => {
	const consulta = `
        SELECT
            categoria_lenceria_id,
            nombre,
            descripcion,
            estado
        FROM recepcion.categoria_lenceria
        ORDER BY nombre ASC
    `;

	const resultado = await cliente.query(consulta);

	return resultado.rows;
};

// =====================================================
// BUSCAR CATEGORÍA POR ID
// =====================================================
const buscarCategoriaLenceriaPorId = async (cliente, categoriaLenceriaId) => {
	const consulta = `
        SELECT
            categoria_lenceria_id,
            nombre,
            descripcion,
            estado
        FROM recepcion.categoria_lenceria
        WHERE categoria_lenceria_id = $1
    `;

	const resultado = await cliente.query(consulta, [categoriaLenceriaId]);

	return resultado.rows[0] || null;
};

// =====================================================
// CREAR CATEGORÍA
// =====================================================
const crearCategoriaLenceria = async (cliente, datos) => {
	const consulta = `
        INSERT INTO recepcion.categoria_lenceria (
            nombre,
            descripcion
        )
        VALUES ($1, $2)
        RETURNING
            categoria_lenceria_id,
            nombre,
            descripcion,
            estado
    `;

	const valores = [datos.nombre, datos.descripcion];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0];
};

// =====================================================
// EDITAR CATEGORÍA
// =====================================================
const editarCategoriaLenceria = async (cliente, categoriaLenceriaId, datos) => {
	const consulta = `
        UPDATE recepcion.categoria_lenceria
        SET
            nombre = $1,
            descripcion = $2
        WHERE categoria_lenceria_id = $3
        RETURNING
            categoria_lenceria_id,
            nombre,
            descripcion,
            estado
    `;

	const valores = [datos.nombre, datos.descripcion, categoriaLenceriaId];

	const resultado = await cliente.query(consulta, valores);

	return resultado.rows[0] || null;
};

// =====================================================
// CAMBIAR ESTADO
// =====================================================
const cambiarEstadoCategoriaLenceria = async (
	cliente,
	categoriaLenceriaId,
	estado,
) => {
	const consulta = `
        UPDATE recepcion.categoria_lenceria
        SET estado = $1
        WHERE categoria_lenceria_id = $2
        RETURNING
            categoria_lenceria_id,
            nombre,
            descripcion,
            estado
    `;

	const resultado = await cliente.query(consulta, [
		estado,
		categoriaLenceriaId,
	]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarCategoriasLenceria,
	buscarCategoriaLenceriaPorId,
	crearCategoriaLenceria,
	editarCategoriaLenceria,
	cambiarEstadoCategoriaLenceria,
};

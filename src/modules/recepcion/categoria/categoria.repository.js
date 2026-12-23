const { pool } = require("../../../config/database");

const listarCategorias = async () => {
	const resultado = await pool.query(`
		SELECT
			categoria_id,
			nombre,
			descripcion,
			precio_antes,
			precio_ahora,
			estado,
			created_at,
			updated_at
		FROM recepcion.categoria
		ORDER BY categoria_id
	`);

	return resultado.rows;
};

const buscarCategoriaPorId = async (cliente, categoriaId) => {
	const resultado = await cliente.query(
		`
		SELECT categoria_id, nombre, descripcion,
			precio_antes, precio_ahora, estado
		FROM recepcion.categoria
		WHERE categoria_id = $1
		LIMIT 1
		`,
		[categoriaId],
	);

	return resultado.rows[0] || null;
};

const crearCategoria = async (cliente, datos) => {
	const resultado = await cliente.query(
		`
		INSERT INTO recepcion.categoria (
			nombre,
			descripcion,
			precio_antes,
			precio_ahora
		)
		VALUES ($1, $2, $3, $4)
		RETURNING
			categoria_id,
			nombre,
			descripcion,
			precio_antes,
			precio_ahora,
			estado,
			created_at,
			updated_at
		`,
		[datos.nombre, datos.descripcion, datos.precio_antes, datos.precio_ahora],
	);

	return resultado.rows[0];
};

const editarCategoria = async (cliente, categoriaId, datos) => {
	const resultado = await cliente.query(
		`
		UPDATE recepcion.categoria
		SET
			nombre = $1,
			descripcion = $2,
			precio_antes = $3,
			precio_ahora = $4,
			updated_at = NOW()
		WHERE categoria_id = $5
		RETURNING
			categoria_id,
			nombre,
			descripcion,
			precio_antes,
			precio_ahora,
			estado,
			created_at,
			updated_at
		`,
		[
			datos.nombre,
			datos.descripcion,
			datos.precio_antes,
			datos.precio_ahora,
			categoriaId,
		],
	);

	return resultado.rows[0] || null;
};

const cambiarEstadoCategoria = async (cliente, categoriaId, estado) => {
	const resultado = await cliente.query(
		`
		UPDATE recepcion.categoria
		SET
			estado = $1,
			updated_at = NOW()
		WHERE categoria_id = $2
		RETURNING
			categoria_id,
			nombre,
			descripcion,
			precio_antes,
			precio_ahora,
			estado,
			created_at,
			updated_at
		`,
		[estado, categoriaId],
	);

	return resultado.rows[0] || null;
};

module.exports = {
	listarCategorias,
	buscarCategoriaPorId,
	crearCategoria,
	editarCategoria,
	cambiarEstadoCategoria,
};

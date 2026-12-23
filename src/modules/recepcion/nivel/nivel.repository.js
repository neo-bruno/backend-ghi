const { pool } = require("../../../config/database");

const listarNiveles = async () => {
	const resultado = await pool.query(`
		SELECT
			nivel_id,
			nombre,
			descripcion,
			icono_nivel,
			estado
		FROM recepcion.nivel
		ORDER BY nivel_id
	`);

	return resultado.rows;
};

const buscarNivelPorId = async (cliente, nivelId) => {
	const resultado = await cliente.query(
		`
		SELECT
			nivel_id,
			nombre,
			descripcion,
			icono_nivel,
			estado
		FROM recepcion.nivel
		WHERE nivel_id = $1
		LIMIT 1
		`,
		[nivelId],
	);

	return resultado.rows[0] || null;
};

const crearNivel = async (cliente, datos) => {
	const resultado = await cliente.query(
		`
		INSERT INTO recepcion.nivel (
			nombre,
			descripcion,
			icono_nivel
		)
		VALUES ($1, $2, $3)
		RETURNING
			nivel_id,
			nombre,
			descripcion,
			icono_nivel,
			estado
		`,
		[datos.nombre, datos.descripcion, datos.icono_nivel],
	);

	return resultado.rows[0];
};

const editarNivel = async (cliente, nivelId, datos) => {
	const resultado = await cliente.query(
		`
		UPDATE recepcion.nivel
		SET
			nombre = $1,
			descripcion = $2,
			icono_nivel = $3
		WHERE nivel_id = $4
		RETURNING
			nivel_id,
			nombre,
			descripcion,
			icono_nivel,
			estado
		`,
		[datos.nombre, datos.descripcion, datos.icono_nivel, nivelId],
	);

	return resultado.rows[0] || null;
};

const cambiarEstadoNivel = async (cliente, nivelId, estado) => {
	const resultado = await cliente.query(
		`
		UPDATE recepcion.nivel
		SET estado = $1
		WHERE nivel_id = $2
		RETURNING
			nivel_id,
			nombre,
			descripcion,
			icono_nivel,
			estado
		`,
		[estado, nivelId],
	);

	return resultado.rows[0] || null;
};

module.exports = {
	listarNiveles,
	buscarNivelPorId,
	crearNivel,
	editarNivel,
	cambiarEstadoNivel,
};

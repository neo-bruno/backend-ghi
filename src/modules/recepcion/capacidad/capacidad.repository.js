const { pool } = require("../../../config/database");

const listarCapacidades = async () => {
	const resultado = await pool.query(`
		SELECT
			capacidad_id,
			tipo,
			detalle,
			icono_capacidad,
			estado
		FROM recepcion.capacidad
		ORDER BY capacidad_id
	`);

	return resultado.rows;
};

const buscarCapacidadPorId = async (cliente, capacidadId) => {
	const resultado = await cliente.query(
		`
		SELECT
			capacidad_id,
			tipo,
			detalle,
			icono_capacidad,
			estado
		FROM recepcion.capacidad
		WHERE capacidad_id = $1
		LIMIT 1
		`,
		[capacidadId],
	);

	return resultado.rows[0] || null;
};

const crearCapacidad = async (cliente, datos) => {
	const resultado = await cliente.query(
		`
		INSERT INTO recepcion.capacidad (
			tipo,
			detalle,
			icono_capacidad
		)
		VALUES ($1, $2, $3)
		RETURNING
			capacidad_id,
			tipo,
			detalle,
			icono_capacidad,
			estado
		`,
		[datos.tipo, datos.detalle, datos.icono_capacidad],
	);

	return resultado.rows[0];
};

const editarCapacidad = async (cliente, capacidadId, datos) => {
	const resultado = await cliente.query(
		`
		UPDATE recepcion.capacidad
		SET
			tipo = $1,
			detalle = $2,
			icono_capacidad = $3
		WHERE capacidad_id = $4
		RETURNING
			capacidad_id,
			tipo,
			detalle,
			icono_capacidad,
			estado
		`,
		[datos.tipo, datos.detalle, datos.icono_capacidad, capacidadId],
	);

	return resultado.rows[0] || null;
};

const cambiarEstadoCapacidad = async (cliente, capacidadId, estado) => {
	const resultado = await cliente.query(
		`
		UPDATE recepcion.capacidad
		SET estado = $1
		WHERE capacidad_id = $2
		RETURNING
			capacidad_id,
			tipo,
			detalle,
			icono_capacidad,
			estado
		`,
		[estado, capacidadId],
	);

	return resultado.rows[0] || null;
};

module.exports = {
	listarCapacidades,
	buscarCapacidadPorId,
	crearCapacidad,
	editarCapacidad,
	cambiarEstadoCapacidad,
};

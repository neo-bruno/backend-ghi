const { pool } = require("../../../config/database");

// LISTAR RELACIONES
const listarTiposServicioHabitacion = async (cliente = pool) => {
	const consulta = `
    SELECT
      tsh.tipo_servicio_habitacion_id,
      tsh.tipo_servicio_id,
      ts.nombre AS tipo_servicio_nombre,
      tsh.habitacion_id,
      h.numero AS habitacion_numero,
      h.nombre AS habitacion_nombre
    FROM recepcion.tipo_servicio_habitacion tsh
    INNER JOIN recepcion.tipo_servicio ts
      ON ts.tipo_servicio_id = tsh.tipo_servicio_id
    INNER JOIN recepcion.habitacion h
      ON h.habitacion_id = tsh.habitacion_id
    ORDER BY tsh.tipo_servicio_habitacion_id ASC;
  `;

	const { rows } = await cliente.query(consulta);

	return rows;
};

// BUSCAR RELACIÓN POR ID
const buscarTipoServicioHabitacionPorId = async (
	cliente,
	tipoServicioHabitacionId,
) => {
	const consulta = `
    SELECT
      tipo_servicio_habitacion_id,
      tipo_servicio_id,
      habitacion_id
    FROM recepcion.tipo_servicio_habitacion
    WHERE tipo_servicio_habitacion_id = $1;
  `;

	const { rows } = await cliente.query(consulta, [tipoServicioHabitacionId]);

	return rows[0] || null;
};

// CREAR RELACIÓN
const crearTipoServicioHabitacion = async (cliente, datos) => {
	const consulta = `
    INSERT INTO recepcion.tipo_servicio_habitacion (
      tipo_servicio_id,
      habitacion_id
    )
    VALUES ($1, $2)
    RETURNING
      tipo_servicio_habitacion_id,
      tipo_servicio_id,
      habitacion_id;
  `;

	const { rows } = await cliente.query(consulta, [
		datos.tipo_servicio_id,
		datos.habitacion_id,
	]);

	return rows[0];
};

// ELIMINAR RELACIÓN
const eliminarTipoServicioHabitacion = async (
	cliente,
	tipoServicioHabitacionId,
) => {
	const consulta = `
    DELETE FROM recepcion.tipo_servicio_habitacion
    WHERE tipo_servicio_habitacion_id = $1
    RETURNING tipo_servicio_habitacion_id;
  `;

	const { rows } = await cliente.query(consulta, [tipoServicioHabitacionId]);

	return rows[0] || null;
};

module.exports = {
	listarTiposServicioHabitacion,
	buscarTipoServicioHabitacionPorId,
	crearTipoServicioHabitacion,
	eliminarTipoServicioHabitacion,
};

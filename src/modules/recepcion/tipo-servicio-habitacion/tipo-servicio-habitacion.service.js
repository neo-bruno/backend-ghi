const { pool } = require("../../../config/database");

const {
	listarTiposServicioHabitacion,
	buscarTipoServicioHabitacionPorId,
	crearTipoServicioHabitacion,
	eliminarTipoServicioHabitacion,
} = require("./tipo-servicio-habitacion.repository");

// VALIDAR IDENTIFICADOR
const validarId = (valor, campo) => {
	const id = Number(valor);

	if (!Number.isInteger(id) || id <= 0) {
		throw new Error(`${campo} debe ser un entero positivo.`);
	}

	return id;
};

// EJECUTAR TRANSACCIÓN
const ejecutarTransaccion = async (operacion) => {
	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const resultado = await operacion(cliente);

		await cliente.query("COMMIT");

		return resultado;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// LISTAR RELACIONES
const obtenerTiposServicioHabitacion = async () => {
	return await listarTiposServicioHabitacion();
};

// CREAR RELACIÓN
const registrarTipoServicioHabitacion = async (datos) => {
	const tipo_servicio_id = validarId(
		datos.tipo_servicio_id,
		"El identificador del tipo de servicio",
	);

	const habitacion_id = validarId(
		datos.habitacion_id,
		"El identificador de habitación",
	);

	return await ejecutarTransaccion(async (cliente) => {
		return await crearTipoServicioHabitacion(cliente, {
			tipo_servicio_id,
			habitacion_id,
		});
	});
};

// ELIMINAR RELACIÓN
const retirarTipoServicioHabitacion = async (tipoServicioHabitacionId) => {
	const id = validarId(
		tipoServicioHabitacionId,
		"El identificador de la relación",
	);

	return await ejecutarTransaccion(async (cliente) => {
		const existente = await buscarTipoServicioHabitacionPorId(cliente, id);

		if (!existente) {
			throw new Error("La relación tipo de servicio y habitación no existe.");
		}

		return await eliminarTipoServicioHabitacion(cliente, id);
	});
};

module.exports = {
	obtenerTiposServicioHabitacion,
	registrarTipoServicioHabitacion,
	retirarTipoServicioHabitacion,
};

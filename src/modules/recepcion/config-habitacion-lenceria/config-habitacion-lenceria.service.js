const { pool } = require("../../../config/database");

const {
	listarConfiguraciones,
	buscarConfiguracionPorId,
	crearConfiguracion,
	editarConfiguracion,
	eliminarConfiguracion,
} = require("./config-habitacion-lenceria.repository");

// Validar identificadores
const validarId = (valor, campo) => {
	const id = Number(valor);

	if (!Number.isInteger(id) || id <= 0) {
		throw new Error(`${campo} debe ser un entero positivo.`);
	}

	return id;
};

// Validar cantidad requerida
const validarCantidad = (valor) => {
	const cantidad = Number(valor);

	if (!Number.isInteger(cantidad) || cantidad < 0 || cantidad > 2147483647) {
		throw new Error(
			"La cantidad requerida debe ser un entero mayor o igual a cero.",
		);
	}

	return cantidad;
};

// Validar observaciones
const validarObservaciones = (valor) => {
	if (valor === undefined || valor === null) {
		return null;
	}

	if (typeof valor !== "string") {
		throw new Error("Las observaciones deben ser un texto válido.");
	}

	return valor.trim() || null;
};

// Ejecutar operaciones mediante una transacción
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

// LISTAR CONFIGURACIONES
const obtenerConfiguraciones = async () => {
	return await listarConfiguraciones();
};

// CREAR CONFIGURACIÓN
const registrarConfiguracion = async (datos) => {
	const habitacion_id = validarId(
		datos.habitacion_id,
		"El identificador de habitación",
	);

	const lenceria_id = validarId(
		datos.lenceria_id,
		"El identificador de lencería",
	);

	const cantidad_requerida = validarCantidad(datos.cantidad_requerida);

	const observaciones = validarObservaciones(datos.observaciones);

	return await ejecutarTransaccion(async (cliente) => {
		return await crearConfiguracion(cliente, {
			habitacion_id,
			lenceria_id,
			cantidad_requerida,
			observaciones,
		});
	});
};

// EDITAR CONFIGURACIÓN
const actualizarConfiguracion = async (configHabitacionLenceriaId, datos) => {
	const id = validarId(
		configHabitacionLenceriaId,
		"El identificador de configuración",
	);

	const habitacion_id = validarId(
		datos.habitacion_id,
		"El identificador de habitación",
	);

	const lenceria_id = validarId(
		datos.lenceria_id,
		"El identificador de lencería",
	);

	const cantidad_requerida = validarCantidad(datos.cantidad_requerida);

	const observaciones = validarObservaciones(datos.observaciones);

	return await ejecutarTransaccion(async (cliente) => {
		const existente = await buscarConfiguracionPorId(cliente, id);

		if (!existente) {
			throw new Error("La configuración de lencería no existe.");
		}

		return await editarConfiguracion(cliente, id, {
			habitacion_id,
			lenceria_id,
			cantidad_requerida,
			observaciones,
		});
	});
};

// ELIMINAR CONFIGURACIÓN
const retirarConfiguracion = async (configHabitacionLenceriaId) => {
	const id = validarId(
		configHabitacionLenceriaId,
		"El identificador de configuración",
	);

	return await ejecutarTransaccion(async (cliente) => {
		const existente = await buscarConfiguracionPorId(cliente, id);

		if (!existente) {
			throw new Error("La configuración de lencería no existe.");
		}

		return await eliminarConfiguracion(cliente, id);
	});
};

module.exports = {
	obtenerConfiguraciones,
	registrarConfiguracion,
	actualizarConfiguracion,
	retirarConfiguracion,
};

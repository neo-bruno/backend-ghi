const { pool } = require("../../../config/database");

const repository = require("./habitacion-cama.repository");

// =====================================================
// UTILIDADES
// =====================================================
const validarId = (id, campo) => {
	const valor = Number(id);

	if (!Number.isInteger(valor) || valor <= 0) {
		throw new Error(`${campo} no es válido.`);
	}

	return valor;
};

const validarDatos = (datos) => {
	const habitacion_id = validarId(
		datos.habitacion_id,
		"El ID de la habitación",
	);

	const cama_id = validarId(datos.cama_id, "El ID de la cama");

	const cantidad = Number(datos.cantidad ?? 1);

	if (!Number.isInteger(cantidad) || cantidad < 1 || cantidad > 32767) {
		throw new Error("La cantidad debe ser un entero entre 1 y 32767.");
	}

	let referencia = datos.referencia ?? null;

	if (referencia !== null) {
		if (typeof referencia !== "string") {
			throw new Error("La referencia debe ser un texto.");
		}

		referencia = referencia.trim();

		if (referencia.length > 200) {
			throw new Error("La referencia no puede superar los 200 caracteres.");
		}

		if (referencia === "") {
			referencia = null;
		}
	}

	return {
		habitacion_id,
		cama_id,
		cantidad,
		referencia,
	};
};

// =====================================================
// LISTAR ASIGNACIONES
// =====================================================
const listarHabitacionesCamas = async () => {
	return await repository.listarHabitacionesCamas();
};

// =====================================================
// CREAR ASIGNACIÓN
// =====================================================
const crearHabitacionCama = async (datos) => {
	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const habitacionCama = await repository.crearHabitacionCama(
			cliente,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return habitacionCama;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// EDITAR ASIGNACIÓN
// =====================================================
const editarHabitacionCama = async (habitacionCamaId, datos) => {
	const id = validarId(habitacionCamaId, "El ID de la asignación");

	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const asignacionExistente = await repository.buscarHabitacionCamaPorId(
			cliente,
			id,
		);

		if (!asignacionExistente) {
			throw new Error("La asignación de cama no existe.");
		}

		const habitacionCama = await repository.editarHabitacionCama(
			cliente,
			id,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return habitacionCama;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// ELIMINAR ASIGNACIÓN
// =====================================================
const eliminarHabitacionCama = async (habitacionCamaId) => {
	const id = validarId(habitacionCamaId, "El ID de la asignación");

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const asignacionExistente = await repository.buscarHabitacionCamaPorId(
			cliente,
			id,
		);

		if (!asignacionExistente) {
			throw new Error("La asignación de cama no existe.");
		}

		// 1. Eliminar primero la configuración de lencería de esta cama.
		await repository.eliminarLenceriaHabitacionCama(cliente, id);

		// 2. Eliminar después la asignación de cama.
		const eliminada = await repository.eliminarHabitacionCama(cliente, id);

		if (!eliminada) {
			throw new Error("No se pudo retirar la asignación de cama.");
		}

		await cliente.query("COMMIT");

		return eliminada;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

module.exports = {
	listarHabitacionesCamas,
	crearHabitacionCama,
	editarHabitacionCama,
	eliminarHabitacionCama,
};

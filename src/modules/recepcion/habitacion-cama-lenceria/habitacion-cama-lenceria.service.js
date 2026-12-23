const { pool } = require("../../../config/database");

const repository = require("./habitacion-cama-lenceria.repository");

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

// =====================================================
// VALIDAR DATOS
// =====================================================
const validarDatos = (datos) => {
	const habitacion_cama_id = validarId(
		datos.habitacion_cama_id,
		"El ID de la cama asignada",
	);

	const lenceria_id = validarId(datos.lenceria_id, "El ID de la lencería");

	const cantidad_requerida = Number(datos.cantidad_requerida ?? 1);

	if (
		!Number.isInteger(cantidad_requerida) ||
		cantidad_requerida < 0 ||
		cantidad_requerida > 32767
	) {
		throw new Error(
			"La cantidad requerida debe ser un entero entre 0 y 32767.",
		);
	}

	const obligatorio = datos.obligatorio ?? true;

	if (typeof obligatorio !== "boolean") {
		throw new Error("El campo obligatorio debe ser verdadero o falso.");
	}

	let observaciones = datos.observaciones ?? null;

	if (observaciones !== null) {
		if (typeof observaciones !== "string") {
			throw new Error("Las observaciones deben ser un texto.");
		}

		observaciones = observaciones.trim();

		if (observaciones.length > 500) {
			throw new Error(
				"Las observaciones no pueden superar los 500 caracteres.",
			);
		}

		if (observaciones === "") {
			observaciones = null;
		}
	}

	return {
		habitacion_cama_id,
		lenceria_id,
		cantidad_requerida,
		obligatorio,
		observaciones,
	};
};

// =====================================================
// LISTAR CONFIGURACIONES
// =====================================================
const listarHabitacionesCamasLenceria = async () => {
	return await repository.listarHabitacionesCamasLenceria();
};

// =====================================================
// REGISTRAR CONFIGURACIÓN
// =====================================================
const crearHabitacionCamaLenceria = async (datos) => {
	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const resultado = await repository.crearHabitacionCamaLenceria(
			cliente,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return resultado;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// ACTUALIZAR CONFIGURACIÓN
// =====================================================
const actualizarHabitacionCamaLenceria = async (
	habitacionCamaLenceriaId,
	datos,
) => {
	const id = validarId(habitacionCamaLenceriaId, "El ID de la configuración");

	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const existente = await repository.buscarHabitacionCamaLenceriaPorId(
			cliente,
			id,
		);

		if (!existente) {
			throw new Error("La configuración de lencería no existe.");
		}

		const resultado = await repository.actualizarHabitacionCamaLenceria(
			cliente,
			id,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return resultado;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// ELIMINAR CONFIGURACIÓN
// =====================================================
const eliminarHabitacionCamaLenceria = async (habitacionCamaLenceriaId) => {
	const id = validarId(habitacionCamaLenceriaId, "El ID de la configuración");

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const existente = await repository.buscarHabitacionCamaLenceriaPorId(
			cliente,
			id,
		);

		if (!existente) {
			throw new Error("La configuración de lencería no existe.");
		}

		const resultado = await repository.eliminarHabitacionCamaLenceria(
			cliente,
			id,
		);

		await cliente.query("COMMIT");

		return resultado;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

module.exports = {
	listarHabitacionesCamasLenceria,
	crearHabitacionCamaLenceria,
	actualizarHabitacionCamaLenceria,
	eliminarHabitacionCamaLenceria,
};

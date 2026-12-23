const { pool } = require("../../../config/database");
const repository = require("./capacidad-grupo.repository");

// ============================================================
// GHI - MÓDULO CAPACIDAD GRUPO
// Capa: service
// ============================================================

// ============================================================
// ERROR PERSONALIZADO
// ============================================================

const crearError = (mensaje, status = 400) => {
	const error = new Error(mensaje);
	error.status = status;
	return error;
};

// ============================================================
// VALIDAR IDENTIFICADOR
// ============================================================

const validarIdentificador = (valor, campo) => {
	if (
		valor === undefined ||
		valor === null ||
		!Number.isInteger(Number(valor)) ||
		Number(valor) <= 0
	) {
		throw crearError(`El campo ${campo} debe ser un identificador válido.`);
	}
};

// ============================================================
// VALIDAR CANTIDAD
// ============================================================

const validarCantidad = (cantidad) => {
	if (
		cantidad === undefined ||
		cantidad === null ||
		!Number.isInteger(Number(cantidad)) ||
		Number(cantidad) <= 0
	) {
		throw crearError("La cantidad debe ser un número entero mayor que cero.");
	}
};

// ============================================================
// OBTENER CAPACIDADES DE GRUPOS
// ============================================================

const listarCapacidadesGrupo = async () => {
	const client = await pool.connect();

	try {
		return await repository.listarCapacidadesGrupo(client);
	} finally {
		client.release();
	}
};

// ============================================================
// REGISTRAR CAPACIDAD EN GRUPO
// ============================================================

const crearCapacidadGrupo = async (datos) => {
	const { capacidad_id, grupo_id, cantidad } = datos;

	validarIdentificador(capacidad_id, "capacidad_id");
	validarIdentificador(grupo_id, "grupo_id");
	validarCantidad(cantidad);

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		// ================================================
		// VERIFICAR CAPACIDAD
		// ================================================

		const capacidad = await repository.buscarCapacidadActivaPorId(
			client,
			capacidad_id,
		);

		if (!capacidad) {
			throw crearError("La capacidad no existe o se encuentra inactiva.", 404);
		}

		// ================================================
		// VERIFICAR GRUPO
		// ================================================

		const grupo = await repository.buscarGrupoPorId(client, grupo_id);

		if (!grupo) {
			throw crearError("El grupo indicado no existe.", 404);
		}

		// ================================================
		// VERIFICAR DUPLICADO
		// ================================================

		const duplicado = await repository.buscarCapacidadGrupoDuplicada(
			client,
			capacidad_id,
			grupo_id,
		);

		if (duplicado) {
			throw crearError("Esta capacidad ya está registrada en el grupo.", 409);
		}

		// ================================================
		// REGISTRAR
		// ================================================

		const resultado = await repository.crearCapacidadGrupo(
			client,
			capacidad_id,
			grupo_id,
			Number(cantidad),
		);

		await client.query("COMMIT");

		return resultado;
	} catch (error) {
		await client.query("ROLLBACK");

		if (error.code === "23505") {
			throw crearError("Esta capacidad ya está registrada en el grupo.", 409);
		}

		throw error;
	} finally {
		client.release();
	}
};

// ============================================================
// EDITAR CAPACIDAD DE GRUPO
// ============================================================

const editarCapacidadGrupo = async (capacidadHabitacionId, datos) => {
	const { capacidad_id, grupo_id, cantidad } = datos;

	validarIdentificador(capacidadHabitacionId, "capacidad_habitacion_id");

	validarIdentificador(capacidad_id, "capacidad_id");
	validarIdentificador(grupo_id, "grupo_id");
	validarCantidad(cantidad);

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		// ================================================
		// VERIFICAR REGISTRO
		// ================================================

		const registro = await repository.buscarCapacidadGrupoPorId(
			client,
			capacidadHabitacionId,
		);

		if (!registro) {
			throw crearError("La capacidad del grupo no existe.", 404);
		}

		// ================================================
		// VERIFICAR CAPACIDAD
		// ================================================

		const capacidad = await repository.buscarCapacidadActivaPorId(
			client,
			capacidad_id,
		);

		if (!capacidad) {
			throw crearError("La capacidad no existe o se encuentra inactiva.", 404);
		}

		// ================================================
		// VERIFICAR GRUPO
		// ================================================

		const grupo = await repository.buscarGrupoPorId(client, grupo_id);

		if (!grupo) {
			throw crearError("El grupo indicado no existe.", 404);
		}

		// ================================================
		// VERIFICAR DUPLICADO
		// ================================================

		const duplicado = await repository.buscarCapacidadGrupoDuplicada(
			client,
			capacidad_id,
			grupo_id,
			capacidadHabitacionId,
		);

		if (duplicado) {
			throw crearError("Esta capacidad ya está registrada en el grupo.", 409);
		}

		// ================================================
		// ACTUALIZAR
		// ================================================

		const resultado = await repository.editarCapacidadGrupo(
			client,
			capacidadHabitacionId,
			capacidad_id,
			grupo_id,
			Number(cantidad),
		);

		await client.query("COMMIT");

		return resultado;
	} catch (error) {
		await client.query("ROLLBACK");

		if (error.code === "23505") {
			throw crearError("Esta capacidad ya está registrada en el grupo.", 409);
		}

		throw error;
	} finally {
		client.release();
	}
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	listarCapacidadesGrupo,
	crearCapacidadGrupo,
	editarCapacidadGrupo,
};

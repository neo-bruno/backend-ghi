const { pool } = require("../../../config/database");
const repository = require("./habitacion-grupo.repository");

// ============================================================
// CREAR ERROR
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
	const numero = Number(valor);

	if (
		valor === undefined ||
		valor === null ||
		valor === "" ||
		!Number.isInteger(numero) ||
		numero <= 0
	) {
		throw crearError(`${campo} debe ser un entero positivo.`);
	}

	return numero;
};

// ============================================================
// VALIDAR DATOS
// ============================================================

const validarDatos = (datos) => {
	const habitacionId = validarIdentificador(
		datos.habitacion_id,
		"habitacion_id",
	);

	const grupoId = validarIdentificador(datos.grupo_id, "grupo_id");

	if (datos.prioridad !== undefined && typeof datos.prioridad !== "boolean") {
		throw crearError("prioridad debe ser un valor booleano.");
	}

	return {
		habitacion_id: habitacionId,
		grupo_id: grupoId,
		prioridad: datos.prioridad ?? false,
	};
};

// ============================================================
// LISTAR ASIGNACIONES
// ============================================================

const listarHabitacionesGrupos = async () => {
	const client = await pool.connect();

	try {
		return await repository.listarHabitacionesGrupos(client);
	} finally {
		client.release();
	}
};

// ============================================================
// REGISTRAR ASIGNACIÓN
// ============================================================

const crearHabitacionGrupo = async (datos) => {
	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const habitacion = await repository.buscarHabitacionPorId(
			client,
			datosValidados.habitacion_id,
		);

		if (!habitacion) {
			throw crearError("La habitación no existe.", 404);
		}

		const grupo = await repository.buscarGrupoPorId(
			client,
			datosValidados.grupo_id,
		);

		if (!grupo) {
			throw crearError("El grupo no existe.", 404);
		}

		const duplicado = await repository.buscarAsignacionDuplicada(
			client,
			datosValidados.habitacion_id,
			datosValidados.grupo_id,
		);

		if (duplicado) {
			throw crearError("Este grupo ya está asignado a la habitación.");
		}

		const asignacion = await repository.crearHabitacionGrupo(
			client,
			datosValidados,
		);

		await client.query("COMMIT");

		return asignacion;
	} catch (error) {
		await client.query("ROLLBACK");

		if (error.code === "23505") {
			throw crearError(
				"La habitación ya tiene un grupo prioritario o el grupo ya está asignado.",
				409,
			);
		}

		throw error;
	} finally {
		client.release();
	}
};

// ============================================================
// EDITAR ASIGNACIÓN
// ============================================================

const editarHabitacionGrupo = async (habitacionGrupoId, datos) => {
	const id = validarIdentificador(habitacionGrupoId, "habitacionGrupoId");

	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const asignacionExistente = await repository.buscarHabitacionGrupoPorId(
			client,
			id,
		);

		if (!asignacionExistente) {
			throw crearError("La asignación no existe.", 404);
		}

		const habitacion = await repository.buscarHabitacionPorId(
			client,
			datosValidados.habitacion_id,
		);

		if (!habitacion) {
			throw crearError("La habitación no existe.", 404);
		}

		const grupo = await repository.buscarGrupoPorId(
			client,
			datosValidados.grupo_id,
		);

		if (!grupo) {
			throw crearError("El grupo no existe.", 404);
		}

		const duplicado = await repository.buscarAsignacionDuplicada(
			client,
			datosValidados.habitacion_id,
			datosValidados.grupo_id,
			id,
		);

		if (duplicado) {
			throw crearError("Este grupo ya está asignado a la habitación.");
		}

		const asignacion = await repository.editarHabitacionGrupo(
			client,
			id,
			datosValidados,
		);

		await client.query("COMMIT");

		return asignacion;
	} catch (error) {
		await client.query("ROLLBACK");

		if (error.code === "23505") {
			throw crearError(
				"La habitación ya tiene un grupo prioritario o el grupo ya está asignado.",
				409,
			);
		}

		throw error;
	} finally {
		client.release();
	}
};

// ============================================================
// ELIMINAR ASIGNACIÓN
// ============================================================

const eliminarHabitacionGrupo = async (habitacionGrupoId) => {
	const id = validarIdentificador(habitacionGrupoId, "habitacionGrupoId");

	const client = await pool.connect();

	try {
		const asignacion = await repository.buscarHabitacionGrupoPorId(client, id);

		if (!asignacion) {
			throw crearError("La asignación no existe.", 404);
		}

		return await repository.eliminarHabitacionGrupo(client, id);
	} finally {
		client.release();
	}
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	listarHabitacionesGrupos,
	crearHabitacionGrupo,
	editarHabitacionGrupo,
	eliminarHabitacionGrupo,
};

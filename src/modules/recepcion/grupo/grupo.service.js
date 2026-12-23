const { pool } = require("../../../config/database");

const repository = require("./grupo.repository");
const capacidadGrupoRepository = require("../capacidad-grupo/capacidad-grupo.repository");

// ============================================================
// GHI - MÓDULO GRUPO
// CAPA: SERVICE
// ============================================================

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
// VALIDAR DATOS DEL GRUPO
// ============================================================

const validarDatos = (datos) => {
	if (typeof datos.nombre !== "string" || !datos.nombre.trim()) {
		throw crearError("El nombre del grupo es obligatorio.");
	}

	const nombre = datos.nombre.trim();

	if (nombre.length > 255) {
		throw crearError("El nombre no puede superar los 255 caracteres.");
	}

	if (!Array.isArray(datos.capacidades) || datos.capacidades.length === 0) {
		throw crearError("Debe seleccionar al menos una capacidad para el grupo.");
	}

	const capacidades = datos.capacidades.map((capacidad, index) => {
		const capacidadId = validarIdentificador(
			capacidad.capacidad_id,
			`capacidad_id de la posición ${index + 1}`,
		);

		const cantidad = Number(capacidad.cantidad);

		if (
			capacidad.cantidad === undefined ||
			capacidad.cantidad === null ||
			capacidad.cantidad === "" ||
			!Number.isInteger(cantidad) ||
			cantidad <= 0
		) {
			throw crearError(
				`La cantidad de la capacidad ${capacidadId} debe ser un entero mayor que cero.`,
			);
		}

		return {
			capacidad_id: capacidadId,
			cantidad,
		};
	});

	// Evitar capacidades repetidas
	const identificadores = capacidades.map(
		(capacidad) => capacidad.capacidad_id,
	);

	if (new Set(identificadores).size !== identificadores.length) {
		throw crearError(
			"No se puede repetir una capacidad dentro del mismo grupo.",
		);
	}

	// Calcular capacidad total
	const cantidadTotal = capacidades.reduce(
		(total, capacidad) => total + capacidad.cantidad,
		0,
	);

	return {
		nombre,
		cantidadTotal,
		capacidades,
	};
};

// ============================================================
// VALIDAR QUE TODAS LAS CAPACIDADES ESTÉN ACTIVAS
// ============================================================

const validarCapacidadesActivas = async (client, capacidades) => {
	for (const capacidad of capacidades) {
		const capacidadExistente =
			await capacidadGrupoRepository.buscarCapacidadActivaPorId(
				client,
				capacidad.capacidad_id,
			);

		if (!capacidadExistente) {
			throw crearError(
				`La capacidad con ID ${capacidad.capacidad_id} no existe o está inactiva.`,
				404,
			);
		}
	}
};

// ============================================================
// REGISTRAR CAPACIDADES DEL GRUPO
// ============================================================

const registrarCapacidadesGrupo = async (client, grupoId, capacidades) => {
	const resultados = [];

	for (const capacidad of capacidades) {
		const resultado = await capacidadGrupoRepository.crearCapacidadGrupo(
			client,
			capacidad.capacidad_id,
			grupoId,
			capacidad.cantidad,
		);

		resultados.push(resultado);
	}

	return resultados;
};

// ============================================================
// LISTAR GRUPOS
// ============================================================

const listarGrupos = async () => {
	const client = await pool.connect();

	try {
		return await repository.listarGrupos(client);
	} finally {
		client.release();
	}
};

// ============================================================
// REGISTRAR GRUPO CON SUS CAPACIDADES
// ============================================================

const crearGrupo = async (datos) => {
	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		// Verificar capacidades
		await validarCapacidadesActivas(client, datosValidados.capacidades);

		// Registrar grupo
		const grupo = await repository.crearGrupo(
			client,
			datosValidados.nombre,
			datosValidados.cantidadTotal,
		);

		// Registrar capacidades del grupo
		const capacidades = await registrarCapacidadesGrupo(
			client,
			grupo.grupo_id,
			datosValidados.capacidades,
		);

		await client.query("COMMIT");

		return {
			...grupo,
			capacidades,
		};
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

// ============================================================
// EDITAR GRUPO Y SUS CAPACIDADES
// ============================================================

const editarGrupo = async (grupoId, datos) => {
	const id = validarIdentificador(grupoId, "grupoId");
	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		// Verificar existencia del grupo
		const grupoExistente = await repository.buscarGrupoPorId(client, id);

		if (!grupoExistente) {
			throw crearError("El grupo no existe.", 404);
		}

		// Verificar capacidades
		await validarCapacidadesActivas(client, datosValidados.capacidades);

		// Actualizar información del grupo
		const grupo = await repository.editarGrupo(
			client,
			id,
			datosValidados.nombre,
			datosValidados.cantidadTotal,
		);

		// Eliminar capacidades anteriores
		await capacidadGrupoRepository.eliminarCapacidadesGrupo(client, id);

		// Registrar las nuevas capacidades
		const capacidades = await registrarCapacidadesGrupo(
			client,
			id,
			datosValidados.capacidades,
		);

		await client.query("COMMIT");

		return {
			...grupo,
			capacidades,
		};
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	listarGrupos,
	crearGrupo,
	editarGrupo,
};

const { pool } = require("../../../config/database");
const repository = require("./cama.repository");

const ESTADOS = ["ACTIVO", "INACTIVO"];

const crearError = (mensaje, status = 400) => {
	const error = new Error(mensaje);
	error.status = status;
	return error;
};

const validarIdentificador = (valor) => {
	const numero = Number(valor);

	if (
		valor === undefined ||
		valor === null ||
		valor === "" ||
		!Number.isInteger(numero) ||
		numero <= 0
	) {
		throw crearError("El identificador debe ser un entero positivo.");
	}

	return numero;
};

const validarDatos = (datos) => {
	if (typeof datos.nombre !== "string" || !datos.nombre.trim()) {
		throw crearError("El nombre de la cama es obligatorio.");
	}

	if (datos.nombre.trim().length > 255) {
		throw crearError("El nombre no puede superar 255 caracteres.");
	}

	if (
		datos.detalle !== undefined &&
		datos.detalle !== null &&
		typeof datos.detalle !== "string"
	) {
		throw crearError("El detalle debe ser un texto o null.");
	}

	if (
		datos.descripcion !== undefined &&
		datos.descripcion !== null &&
		typeof datos.descripcion !== "string"
	) {
		throw crearError("La descripción debe ser un texto o null.");
	}

	if (
		datos.icono !== undefined &&
		datos.icono !== null &&
		typeof datos.icono !== "string"
	) {
		throw crearError("El icono debe ser un texto o null.");
	}

	return {
		nombre: datos.nombre.trim(),
		detalle: datos.detalle?.trim() || null,
		descripcion: datos.descripcion?.trim() || null,
		icono: datos.icono?.trim() || null,
	};
};

const listarCamas = async () => {
	const client = await pool.connect();

	try {
		return await repository.listarCamas(client);
	} finally {
		client.release();
	}
};

const crearCama = async (datos) => {
	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const cama = await repository.crearCama(
			client,
			datosValidados.nombre,
			datosValidados.detalle,
			datosValidados.descripcion,
			datosValidados.icono,
		);

		await client.query("COMMIT");
		return cama;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

const editarCama = async (camaId, datos) => {
	const id = validarIdentificador(camaId);
	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const existente = await repository.buscarCamaPorId(client, id);

		if (!existente) {
			throw crearError("La cama no existe.", 404);
		}

		const cama = await repository.editarCama(
			client,
			id,
			datosValidados.nombre,
			datosValidados.detalle,
			datosValidados.descripcion,
			datosValidados.icono,
		);

		await client.query("COMMIT");
		return cama;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

const cambiarEstadoCama = async (camaId, estado) => {
	const id = validarIdentificador(camaId);

	if (!ESTADOS.includes(estado)) {
		throw crearError("El estado debe ser ACTIVO o INACTIVO.");
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const existente = await repository.buscarCamaPorId(client, id);

		if (!existente) {
			throw crearError("La cama no existe.", 404);
		}

		if (existente.estado === estado) {
			throw crearError(
				estado === "ACTIVO"
					? "La cama ya está activa."
					: "La cama ya está inactiva.",
			);
		}

		const cama = await repository.cambiarEstadoCama(client, id, estado);

		await client.query("COMMIT");
		return cama;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

module.exports = {
	listarCamas,
	crearCama,
	editarCama,
	cambiarEstadoCama,
};

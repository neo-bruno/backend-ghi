const { pool } = require("../../../config/database");
const repository = require("./tipo-servicio.repository");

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
		throw crearError("El nombre es obligatorio.");
	}

	if (
		datos.descripcion !== undefined &&
		datos.descripcion !== null &&
		typeof datos.descripcion !== "string"
	) {
		throw crearError("La descripción debe ser un texto o null.");
	}

	if (
		datos.icono_servicio !== undefined &&
		datos.icono_servicio !== null &&
		typeof datos.icono_servicio !== "string"
	) {
		throw crearError("El icono debe ser un texto o null.");
	}

	return {
		nombre: datos.nombre.trim(),
		descripcion: datos.descripcion?.trim() || null,
		iconoServicio: datos.icono_servicio?.trim() || null,
	};
};

const listarTiposServicio = async () => {
	const client = await pool.connect();

	try {
		return await repository.listarTiposServicio(client);
	} finally {
		client.release();
	}
};

const crearTipoServicio = async (datos) => {
	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const tipoServicio = await repository.crearTipoServicio(
			client,
			datosValidados.nombre,
			datosValidados.descripcion,
			datosValidados.iconoServicio,
		);

		await client.query("COMMIT");
		return tipoServicio;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

const editarTipoServicio = async (tipoServicioId, datos) => {
	const id = validarIdentificador(tipoServicioId);
	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const existente = await repository.buscarTipoServicioPorId(client, id);

		if (!existente) {
			throw crearError("El tipo de servicio no existe.", 404);
		}

		const tipoServicio = await repository.editarTipoServicio(
			client,
			id,
			datosValidados.nombre,
			datosValidados.descripcion,
			datosValidados.iconoServicio,
		);

		await client.query("COMMIT");
		return tipoServicio;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

const cambiarEstadoTipoServicio = async (tipoServicioId, estado) => {
	const id = validarIdentificador(tipoServicioId);

	if (!["ACTIVO", "INACTIVO"].includes(estado)) {
		throw crearError("El estado debe ser ACTIVO o INACTIVO.");
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const existente = await repository.buscarTipoServicioPorId(client, id);

		if (!existente) {
			throw crearError("El tipo de servicio no existe.", 404);
		}

		if (existente.estado === estado) {
			throw crearError(
				estado === "ACTIVO"
					? "El tipo de servicio ya está activo."
					: "El tipo de servicio ya está inactivo.",
			);
		}

		const tipoServicio = await repository.cambiarEstadoTipoServicio(
			client,
			id,
			estado,
		);

		await client.query("COMMIT");
		return tipoServicio;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

module.exports = {
	listarTiposServicio,
	crearTipoServicio,
	editarTipoServicio,
	cambiarEstadoTipoServicio,
};

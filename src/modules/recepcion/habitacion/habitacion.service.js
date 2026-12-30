const { pool } = require("../../../config/database");
const repository = require("./habitacion.repository");
const fs = require("fs/promises");
const path = require("path");

const { rutaImagenesHabitaciones } = require("../../../config/almacenamiento");

const ESTADOS_HABITACION = [
	"VACANTE",
	"OCUPADA",
	"LIMPIEZA",
	"MANTENIMIENTO",
	"BLOQUEADA",
];

const ESTADOS_ACTIVO = ["ACTIVO", "INACTIVO"];

const crearError = (mensaje, status = 400) => {
	const error = new Error(mensaje);
	error.status = status;
	return error;
};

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

const validarDatos = (datos) => {
	const categoriaId = validarIdentificador(datos.categoria_id, "categoria_id");

	const nivelId = validarIdentificador(datos.nivel_id, "nivel_id");

	if (typeof datos.numero !== "string" || !datos.numero.trim()) {
		throw crearError("El número de habitación es obligatorio.");
	}

	if (datos.numero.trim().length > 20) {
		throw crearError("El número de habitación no puede superar 20 caracteres.");
	}

	if (typeof datos.nombre !== "string" || !datos.nombre.trim()) {
		throw crearError("El nombre de habitación es obligatorio.");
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

	return {
		categoria_id: categoriaId,
		nivel_id: nivelId,
		numero: datos.numero.trim(),
		nombre: datos.nombre.trim(),
		detalle: datos.detalle?.trim() || null,
		descripcion: datos.descripcion?.trim() || null,
	};
};

const listarHabitaciones = async () => {
	const client = await pool.connect();

	try {
		return await repository.listarHabitaciones(client);
	} finally {
		client.release();
	}
};

const crearHabitacion = async (datos) => {
	const datosValidados = validarDatos(datos);
	const estado = datos.estado ?? "VACANTE";
	const activo = datos.activo ?? "ACTIVO";

	if (!ESTADOS_HABITACION.includes(estado)) {
		throw crearError("El estado operativo de la habitación no es válido.");
	}

	if (!ESTADOS_ACTIVO.includes(activo)) {
		throw crearError("El estado activo debe ser ACTIVO o INACTIVO.");
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const categoria = await repository.buscarCategoriaPorId(
			client,
			datosValidados.categoria_id,
		);

		if (!categoria) {
			throw crearError("La categoría no existe.", 404);
		}

		const nivel = await repository.buscarNivelPorId(
			client,
			datosValidados.nivel_id,
		);

		if (!nivel) {
			throw crearError("El nivel no existe.", 404);
		}

		const habitacionDuplicada = await repository.buscarHabitacionPorNumero(
			client,
			datosValidados.numero,
		);

		if (habitacionDuplicada) {
			throw crearError("Ya existe una habitación con ese número.", 409);
		}

		const habitacion = await repository.crearHabitacion(client, {
			...datosValidados,
			estado,
			activo,
		});

		await client.query("COMMIT");
		return habitacion;
	} catch (error) {
		await client.query("ROLLBACK");

		if (error.code === "23505") {
			throw crearError("Ya existe una habitación con ese número.", 409);
		}

		throw error;
	} finally {
		client.release();
	}
};

const editarHabitacion = async (habitacionId, datos) => {
	const id = validarIdentificador(habitacionId, "habitacionId");

	const datosValidados = validarDatos(datos);
	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const existente = await repository.buscarHabitacionPorId(client, id);

		if (!existente) {
			throw crearError("La habitación no existe.", 404);
		}

		const categoria = await repository.buscarCategoriaPorId(
			client,
			datosValidados.categoria_id,
		);

		if (!categoria) {
			throw crearError("La categoría no existe.", 404);
		}

		const nivel = await repository.buscarNivelPorId(
			client,
			datosValidados.nivel_id,
		);

		if (!nivel) {
			throw crearError("El nivel no existe.", 404);
		}

		const habitacionDuplicada = await repository.buscarHabitacionPorNumero(
			client,
			datosValidados.numero,
			id,
		);

		if (habitacionDuplicada) {
			throw crearError("Ya existe otra habitación con ese número.", 409);
		}

		const habitacion = await repository.editarHabitacion(
			client,
			id,
			datosValidados,
		);

		await client.query("COMMIT");
		return habitacion;
	} catch (error) {
		await client.query("ROLLBACK");

		if (error.code === "23505") {
			throw crearError("Ya existe otra habitación con ese número.", 409);
		}

		throw error;
	} finally {
		client.release();
	}
};

const cambiarEstadoHabitacion = async (habitacionId, estado) => {
	const id = validarIdentificador(habitacionId, "habitacionId");

	if (!ESTADOS_HABITACION.includes(estado)) {
		throw crearError("El estado operativo de la habitación no es válido.");
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const existente = await repository.buscarHabitacionPorId(client, id);

		if (!existente) {
			throw crearError("La habitación no existe.", 404);
		}

		if (existente.estado === estado) {
			throw crearError("La habitación ya tiene ese estado.");
		}

		const habitacion = await repository.cambiarEstadoHabitacion(
			client,
			id,
			estado,
		);

		await client.query("COMMIT");
		return habitacion;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

const cambiarActivoHabitacion = async (habitacionId, activo) => {
	const id = validarIdentificador(habitacionId, "habitacionId");

	if (!ESTADOS_ACTIVO.includes(activo)) {
		throw crearError("El estado activo debe ser ACTIVO o INACTIVO.");
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const existente = await repository.buscarHabitacionPorId(client, id);

		if (!existente) {
			throw crearError("La habitación no existe.", 404);
		}

		if (existente.activo === activo) {
			throw crearError(
				activo === "ACTIVO"
					? "La habitación ya está activa."
					: "La habitación ya está inactiva.",
			);
		}

		const habitacion = await repository.cambiarActivoHabitacion(
			client,
			id,
			activo,
		);

		await client.query("COMMIT");
		return habitacion;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

// ==========================================
// IMÁGENES DE HABITACIONES
// ==========================================

const eliminarArchivosFisicos = async (archivos) => {
	if (!Array.isArray(archivos)) return;

	await Promise.all(
		archivos.map(async (archivo) => {
			try {
				await fs.unlink(archivo.path);
			} catch (error) {
				if (error.code !== "ENOENT") {
					throw error;
				}
			}
		}),
	);
};

const obtenerRutaFisicaImagen = (habitacionId, url) => {
	const nombreArchivo = path.basename(url);

	return path.join(
		rutaImagenesHabitaciones,
		String(habitacionId),
		nombreArchivo,
	);
};

// CONSULTAR IMÁGENES
const listarImagenesHabitacion = async (habitacionId) => {
	const id = validarIdentificador(habitacionId, "habitacionId");
	const client = await pool.connect();

	try {
		const habitacion = await repository.buscarHabitacionPorId(client, id);

		if (!habitacion) {
			throw crearError("La habitación no existe.", 404);
		}

		return await repository.listarImagenesHabitacion(client, id);
	} finally {
		client.release();
	}
};

// REGISTRAR IMÁGENES
const subirImagenesHabitacion = async (habitacionId, archivos) => {
	const id = validarIdentificador(habitacionId, "habitacionId");

	if (!Array.isArray(archivos) || archivos.length === 0) {
		throw crearError("Debes seleccionar al menos una imagen.");
	}

	if (archivos.length > 10) {
		await eliminarArchivosFisicos(archivos);
		throw crearError("No puedes cargar más de 10 imágenes por solicitud.");
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const habitacion = await repository.bloquearHabitacionPorId(client, id);

		if (!habitacion) {
			throw crearError("La habitación no existe.", 404);
		}

		const imagenesActuales = await repository.listarImagenesHabitacion(
			client,
			id,
		);

		if (imagenesActuales.length + archivos.length > 10) {
			throw crearError(
				`La habitación ya tiene ${imagenesActuales.length} imágenes. El máximo permitido es 10.`,
			);
		}

		const ordenesOcupados = imagenesActuales.map((imagen) => imagen.orden);
		const imagenesRegistradas = [];

		for (const archivo of archivos) {
			let orden = 1;

			while (ordenesOcupados.includes(orden)) {
				orden++;
			}

			const imagen = await repository.registrarImagenHabitacion(client, {
				habitacion_id: id,
				url: `/uploads/habitaciones/${id}/${archivo.filename}`,
				nombre: archivo.originalname,
				orden,
			});

			ordenesOcupados.push(orden);
			imagenesRegistradas.push(imagen);
		}

		await client.query("COMMIT");

		return imagenesRegistradas;
	} catch (error) {
		await client.query("ROLLBACK");

		try {
			await eliminarArchivosFisicos(archivos);
		} catch (errorArchivo) {
			// La limpieza física se puede reintentar posteriormente.
		}

		throw error;
	} finally {
		client.release();
	}
};

// ELIMINAR IMAGEN
const eliminarImagenHabitacion = async (habitacionId, imagenHabitacionId) => {
	const id = validarIdentificador(habitacionId, "habitacionId");
	const imagenId = validarIdentificador(
		imagenHabitacionId,
		"imagenHabitacionId",
	);

	const client = await pool.connect();
	let imagenEliminada;

	try {
		await client.query("BEGIN");

		const habitacion = await repository.bloquearHabitacionPorId(client, id);

		if (!habitacion) {
			throw crearError("La habitación no existe.", 404);
		}

		const imagen = await repository.buscarImagenHabitacionPorId(
			client,
			imagenId,
			id,
		);

		if (!imagen) {
			throw crearError("La imagen no existe en esta habitación.", 404);
		}

		imagenEliminada = await repository.eliminarImagenHabitacion(
			client,
			imagenId,
			id,
		);

		await client.query("COMMIT");
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}

	const rutaFisica = obtenerRutaFisicaImagen(id, imagenEliminada.url);

	try {
		await fs.unlink(rutaFisica);
	} catch (error) {
		if (error.code !== "ENOENT") {
			throw error;
		}
	}

	return imagenEliminada;
};

// ==========================================
// LISTAR HABITACIONES CON RESERVAS
// ==========================================
const listarHabitacionesConReservas = async () => {
	const client = await pool.connect();

	try {
		return await repository.listarHabitacionesConReservas(client);
	} finally {
		client.release();
	}
};

module.exports = {
	listarHabitaciones,
	crearHabitacion,
	editarHabitacion,
	cambiarEstadoHabitacion,
	cambiarActivoHabitacion,

	// Imágenes
	listarImagenesHabitacion,
	subirImagenesHabitacion,
	eliminarImagenHabitacion,

	listarHabitacionesConReservas,
};

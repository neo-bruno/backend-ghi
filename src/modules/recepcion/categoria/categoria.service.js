const { pool } = require("../../../config/database");
const categoriaRepository = require("./categoria.repository");

const crearError = (mensaje, status = 400) => {
	const error = new Error(mensaje);
	error.status = status;
	return error;
};

const ejecutarTransaccion = async (operacion) => {
	const cliente = await pool.connect();
	let iniciada = false;

	try {
		await cliente.query("BEGIN");
		iniciada = true;

		const resultado = await operacion(cliente);

		await cliente.query("COMMIT");
		iniciada = false;

		return resultado;
	} catch (error) {
		if (iniciada) {
			try {
				await cliente.query("ROLLBACK");
			} catch (errorRollback) {
				error.rollbackError = errorRollback;
			}
		}

		if (error.code === "23505") {
			throw crearError(
				"Ya existe un registro con alguno de los datos únicos.",
				409,
			);
		}

		throw error;
	} finally {
		cliente.release();
	}
};

const validarId = (id) => {
	const numero = Number(id);

	if (!Number.isInteger(numero) || numero <= 0) {
		throw crearError("ID de categoría no válido.");
	}

	return numero;
};

const validarDatosCategoria = (datos) => {
	const { nombre, descripcion, precio_antes, precio_ahora } = datos;

	if (typeof nombre !== "string" || !nombre.trim()) {
		throw crearError("El nombre de la categoría es obligatorio.");
	}

	if (nombre.trim().length > 255) {
		throw crearError("El nombre no puede superar los 255 caracteres.");
	}

	if (
		descripcion !== undefined &&
		descripcion !== null &&
		typeof descripcion !== "string"
	) {
		throw crearError("La descripción no es válida.");
	}

	const precioAntes = Number(precio_antes);
	const precioAhora = Number(precio_ahora);

	if (
		precio_antes === undefined ||
		precio_antes === null ||
		precio_antes === "" ||
		!Number.isFinite(precioAntes) ||
		precioAntes < 0
	) {
		throw crearError(
			"El precio anterior debe ser un número válido mayor o igual a cero.",
		);
	}

	if (
		precio_ahora === undefined ||
		precio_ahora === null ||
		precio_ahora === "" ||
		!Number.isFinite(precioAhora) ||
		precioAhora < 0
	) {
		throw crearError(
			"El precio actual debe ser un número válido mayor o igual a cero.",
		);
	}

	return {
		nombre: nombre.trim(),
		descripcion: descripcion?.trim() || null,
		precio_antes: precioAntes,
		precio_ahora: precioAhora,
	};
};

// =====================================================
// LISTAR CATEGORIAS
// =====================================================

const listarCategorias = async () => {
	return categoriaRepository.listarCategorias();
};

// =====================================================
// REGISTRAR CATEGORIA
// =====================================================

const registrarCategoria = async (datos) => {
	const datosNormalizados = validarDatosCategoria(datos);

	return ejecutarTransaccion(async (cliente) => {
		return categoriaRepository.crearCategoria(cliente, datosNormalizados);
	});
};

// =====================================================
// EDITAR CATEGORIA
// =====================================================

const editarCategoria = async (categoriaId, datos) => {
	categoriaId = validarId(categoriaId);

	const datosNormalizados = validarDatosCategoria(datos);

	return ejecutarTransaccion(async (cliente) => {
		const categoria = await categoriaRepository.buscarCategoriaPorId(
			cliente,
			categoriaId,
		);

		if (!categoria) {
			throw crearError("La categoría no existe.", 404);
		}

		return categoriaRepository.editarCategoria(
			cliente,
			categoriaId,
			datosNormalizados,
		);
	});
};

// =====================================================
// ACTIVAR / DESACTIVAR CATEGORIA
// =====================================================

const cambiarEstadoCategoria = async (categoriaId, estado) => {
	categoriaId = validarId(categoriaId);

	if (!["ACTIVO", "INACTIVO"].includes(estado)) {
		throw crearError("El estado debe ser ACTIVO o INACTIVO.");
	}

	return ejecutarTransaccion(async (cliente) => {
		const categoria = await categoriaRepository.buscarCategoriaPorId(
			cliente,
			categoriaId,
		);

		if (!categoria) {
			throw crearError("La categoría no existe.", 404);
		}

		if (categoria.estado === estado) {
			throw crearError(
				estado === "ACTIVO"
					? "La categoría ya está activa."
					: "La categoría ya está inactiva.",
			);
		}

		return categoriaRepository.cambiarEstadoCategoria(
			cliente,
			categoriaId,
			estado,
		);
	});
};

module.exports = {
	listarCategorias,
	registrarCategoria,
	editarCategoria,
	cambiarEstadoCategoria,
};

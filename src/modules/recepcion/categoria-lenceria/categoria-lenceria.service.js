const { pool } = require("../../../config/database");

const repository = require("./categoria-lenceria.repository");

// =====================================================
// VALIDAR ID
// =====================================================
const validarId = (id) => {
	const valor = Number(id);

	if (!Number.isInteger(valor) || valor <= 0) {
		throw new Error("El ID de la categoría no es válido.");
	}

	return valor;
};

// =====================================================
// VALIDAR DATOS
// =====================================================
const validarDatos = (datos) => {
	if (typeof datos.nombre !== "string" || !datos.nombre.trim()) {
		throw new Error("El nombre de la categoría es obligatorio.");
	}

	const nombre = datos.nombre.trim();

	if (nombre.length > 100) {
		throw new Error("El nombre no puede superar los 100 caracteres.");
	}

	let descripcion = datos.descripcion ?? null;

	if (descripcion !== null) {
		if (typeof descripcion !== "string") {
			throw new Error("La descripción debe ser un texto.");
		}

		descripcion = descripcion.trim();

		if (descripcion === "") {
			descripcion = null;
		}
	}

	return {
		nombre,
		descripcion,
	};
};

// =====================================================
// VALIDAR ESTADO
// =====================================================
const validarEstado = (estado) => {
	if (!["ACTIVO", "INACTIVO"].includes(estado)) {
		throw new Error("El estado debe ser ACTIVO o INACTIVO.");
	}

	return estado;
};

// =====================================================
// LISTAR CATEGORÍAS
// =====================================================
const listarCategoriasLenceria = async () => {
	return await repository.listarCategoriasLenceria();
};

// =====================================================
// CREAR CATEGORÍA
// =====================================================
const crearCategoriaLenceria = async (datos) => {
	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const categoria = await repository.crearCategoriaLenceria(
			cliente,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return categoria;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// EDITAR CATEGORÍA
// =====================================================
const editarCategoriaLenceria = async (categoriaLenceriaId, datos) => {
	const id = validarId(categoriaLenceriaId);
	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const categoriaExistente = await repository.buscarCategoriaLenceriaPorId(
			cliente,
			id,
		);

		if (!categoriaExistente) {
			throw new Error("La categoría de lencería no existe.");
		}

		const categoria = await repository.editarCategoriaLenceria(
			cliente,
			id,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return categoria;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// CAMBIAR ESTADO
// =====================================================
const cambiarEstadoCategoriaLenceria = async (categoriaLenceriaId, estado) => {
	const id = validarId(categoriaLenceriaId);
	const nuevoEstado = validarEstado(estado);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const categoriaExistente = await repository.buscarCategoriaLenceriaPorId(
			cliente,
			id,
		);

		if (!categoriaExistente) {
			throw new Error("La categoría de lencería no existe.");
		}

		if (categoriaExistente.estado === nuevoEstado) {
			throw new Error(`La categoría ya está ${nuevoEstado.toLowerCase()}.`);
		}

		const categoria = await repository.cambiarEstadoCategoriaLenceria(
			cliente,
			id,
			nuevoEstado,
		);

		await cliente.query("COMMIT");

		return categoria;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

module.exports = {
	listarCategoriasLenceria,
	crearCategoriaLenceria,
	editarCategoriaLenceria,
	cambiarEstadoCategoriaLenceria,
};

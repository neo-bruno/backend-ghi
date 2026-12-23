const { pool } = require("../../../config/database");

const repository = require("./composicion-cama.repository");

// =====================================================
// VALIDAR ID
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
	const cama_id = validarId(datos.cama_id, "El ID de la cama");

	const lenceria_id = validarId(datos.lenceria_id, "El ID de la lencería");

	const cantidad_requerida = Number(datos.cantidad_requerida);

	if (
		!Number.isInteger(cantidad_requerida) ||
		cantidad_requerida <= 0 ||
		cantidad_requerida > 32767
	) {
		throw new Error(
			"La cantidad requerida debe ser un entero entre 1 y 32767.",
		);
	}

	const obligatorio = datos.obligatorio ?? true;

	if (typeof obligatorio !== "boolean") {
		throw new Error("El campo obligatorio debe ser verdadero o falso.");
	}

	return {
		cama_id,
		lenceria_id,
		cantidad_requerida,
		obligatorio,
	};
};

// =====================================================
// LISTAR COMPOSICIONES
// =====================================================
const listarComposicionesCama = async () => {
	return await repository.listarComposicionesCama();
};

// =====================================================
// CREAR COMPOSICIÓN
// =====================================================
const crearComposicionCama = async (datos) => {
	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const composicion = await repository.crearComposicionCama(
			cliente,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return composicion;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// EDITAR COMPOSICIÓN
// =====================================================
const editarComposicionCama = async (composicionCamaId, datos) => {
	const id = validarId(composicionCamaId, "El ID de la composición");

	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const composicionExistente = await repository.buscarComposicionCamaPorId(
			cliente,
			id,
		);

		if (!composicionExistente) {
			throw new Error("La composición de cama no existe.");
		}

		const composicion = await repository.editarComposicionCama(
			cliente,
			id,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return composicion;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// ELIMINAR COMPOSICIÓN
// =====================================================
const eliminarComposicionCama = async (composicionCamaId) => {
	const id = validarId(composicionCamaId, "El ID de la composición");

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const composicionExistente = await repository.buscarComposicionCamaPorId(
			cliente,
			id,
		);

		if (!composicionExistente) {
			throw new Error("La composición de cama no existe.");
		}

		const composicion = await repository.eliminarComposicionCama(cliente, id);

		await cliente.query("COMMIT");

		return composicion;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

module.exports = {
	listarComposicionesCama,
	crearComposicionCama,
	editarComposicionCama,
	eliminarComposicionCama,
};

const { pool } = require("../../../config/database");

const repository = require("./lenceria.repository");

// =====================================================
// ENUMS PERMITIDOS
// =====================================================
const ESTADOS_CONSERVACION = [
	"NUEVA",
	"SEMINUEVA",
	"BUEN_ESTADO",
	"REGULAR",
	"MAL_ESTADO",
	"PESIMO_ESTADO",
	"FUERA_SERVICIO",
];

const ESTADOS_LIMPIEZA = ["LIMPIA", "SUCIA", "EN_LAVANDERIA", "EN_ALMACEN"];

const ESTADOS_MANTENIMIENTO = [
	"NO_REQUIERE",
	"REQUIRE",
	"EN_MANTENIMIENTO",
	"REPARADA",
];

// =====================================================
// VALIDAR ID
// =====================================================
const validarId = (id, campo = "El ID") => {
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
	const categoria_lenceria_id = validarId(
		datos.categoria_lenceria_id,
		"El ID de la categoría de lencería",
	);

	if (typeof datos.nombre !== "string" || !datos.nombre.trim()) {
		throw new Error("El nombre de la lencería es obligatorio.");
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

	const controla_por_unidad = datos.controla_por_unidad ?? true;

	if (typeof controla_por_unidad !== "boolean") {
		throw new Error("controla_por_unidad debe ser verdadero o falso.");
	}

	const estado_conservacion = datos.estado_conservacion ?? "NUEVA";

	if (!ESTADOS_CONSERVACION.includes(estado_conservacion)) {
		throw new Error("El estado de conservación no es válido.");
	}

	const estado_limpieza = datos.estado_limpieza ?? "LIMPIA";

	if (!ESTADOS_LIMPIEZA.includes(estado_limpieza)) {
		throw new Error("El estado de limpieza no es válido.");
	}

	const estado_mantenimiento = datos.estado_mantenimiento ?? "NO_REQUIERE";

	if (!ESTADOS_MANTENIMIENTO.includes(estado_mantenimiento)) {
		throw new Error("El estado de mantenimiento no es válido.");
	}

	return {
		categoria_lenceria_id,
		nombre,
		descripcion,
		controla_por_unidad,
		estado_conservacion,
		estado_limpieza,
		estado_mantenimiento,
	};
};

// =====================================================
// VALIDAR ESTADO GENERAL
// =====================================================
const validarEstado = (estado) => {
	if (!["ACTIVO", "INACTIVO"].includes(estado)) {
		throw new Error("El estado debe ser ACTIVO o INACTIVO.");
	}

	return estado;
};

// =====================================================
// LISTAR LENCERÍA
// =====================================================
const listarLenceria = async () => {
	return await repository.listarLenceria();
};

// =====================================================
// CREAR LENCERÍA
// =====================================================
const crearLenceria = async (datos) => {
	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const lenceria = await repository.crearLenceria(cliente, datosValidados);

		await cliente.query("COMMIT");

		return lenceria;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// EDITAR LENCERÍA
// =====================================================
const editarLenceria = async (lenceriaId, datos) => {
	const id = validarId(lenceriaId, "El ID de la lencería");
	const datosValidados = validarDatos(datos);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const lenceriaExistente = await repository.buscarLenceriaPorId(cliente, id);

		if (!lenceriaExistente) {
			throw new Error("El registro de lencería no existe.");
		}

		const lenceria = await repository.editarLenceria(
			cliente,
			id,
			datosValidados,
		);

		await cliente.query("COMMIT");

		return lenceria;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// =====================================================
// CAMBIAR ESTADO GENERAL
// =====================================================
const cambiarEstadoLenceria = async (lenceriaId, estado) => {
	const id = validarId(lenceriaId, "El ID de la lencería");
	const nuevoEstado = validarEstado(estado);

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const lenceriaExistente = await repository.buscarLenceriaPorId(cliente, id);

		if (!lenceriaExistente) {
			throw new Error("El registro de lencería no existe.");
		}

		if (lenceriaExistente.estado === nuevoEstado) {
			throw new Error(`La lencería ya está ${nuevoEstado.toLowerCase()}.`);
		}

		const lenceria = await repository.cambiarEstadoLenceria(
			cliente,
			id,
			nuevoEstado,
		);

		await cliente.query("COMMIT");

		return lenceria;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

module.exports = {
	listarLenceria,
	crearLenceria,
	editarLenceria,
	cambiarEstadoLenceria,
};

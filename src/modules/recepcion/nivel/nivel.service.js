const { pool } = require("../../../config/database");
const nivelRepository = require("./nivel.repository");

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
		throw crearError("ID de nivel no válido.");
	}

	return numero;
};

const validarDatosNivel = (datos) => {
	const { nombre, descripcion, icono_nivel } = datos;

	if (typeof nombre !== "string" || !nombre.trim()) {
		throw crearError("El nombre del nivel es obligatorio.");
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

	if (
		icono_nivel !== undefined &&
		icono_nivel !== null &&
		typeof icono_nivel !== "string"
	) {
		throw crearError("El icono del nivel no es válido.");
	}

	if (typeof icono_nivel === "string" && icono_nivel.trim().length > 255) {
		throw crearError("El icono no puede superar los 255 caracteres.");
	}

	return {
		nombre: nombre.trim(),
		descripcion: descripcion?.trim() || null,
		icono_nivel: icono_nivel?.trim() || null,
	};
};

// =====================================================
// LISTAR NIVELES
// =====================================================
const listarNiveles = async () => {
	return nivelRepository.listarNiveles();
};

// =====================================================
// REGISTRAR NIVEL
// =====================================================
const registrarNivel = async (datos) => {
	const datosNormalizados = validarDatosNivel(datos);

	return ejecutarTransaccion(async (cliente) => {
		return nivelRepository.crearNivel(cliente, datosNormalizados);
	});
};

// =====================================================
// EDITAR NIVEL
// =====================================================
const editarNivel = async (nivelId, datos) => {
	nivelId = validarId(nivelId);

	const datosNormalizados = validarDatosNivel(datos);

	return ejecutarTransaccion(async (cliente) => {
		const nivel = await nivelRepository.buscarNivelPorId(cliente, nivelId);

		if (!nivel) {
			throw crearError("El nivel no existe.", 404);
		}

		return nivelRepository.editarNivel(cliente, nivelId, datosNormalizados);
	});
};

// =====================================================
// ACTIVAR / DESACTIVAR NIVEL
// =====================================================
const cambiarEstadoNivel = async (nivelId, estado) => {
	nivelId = validarId(nivelId);

	if (!["ACTIVO", "INACTIVO"].includes(estado)) {
		throw crearError("El estado debe ser ACTIVO o INACTIVO.");
	}

	return ejecutarTransaccion(async (cliente) => {
		const nivel = await nivelRepository.buscarNivelPorId(cliente, nivelId);

		if (!nivel) {
			throw crearError("El nivel no existe.", 404);
		}

		if (nivel.estado === estado) {
			throw crearError(
				estado === "ACTIVO"
					? "El nivel ya está activo."
					: "El nivel ya está inactivo.",
			);
		}

		return nivelRepository.cambiarEstadoNivel(cliente, nivelId, estado);
	});
};

module.exports = {
	listarNiveles,
	registrarNivel,
	editarNivel,
	cambiarEstadoNivel,
};

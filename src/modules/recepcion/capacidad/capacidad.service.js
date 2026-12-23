const { pool } = require("../../../config/database");
const capacidadRepository = require("./capacidad.repository");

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
		throw crearError("ID de capacidad no válido.");
	}

	return numero;
};

const validarDatosCapacidad = (datos) => {
	const { tipo, detalle, icono_capacidad } = datos;

	if (typeof tipo !== "string" || !tipo.trim()) {
		throw crearError("El tipo de capacidad es obligatorio.");
	}

	if (tipo.trim().length > 255) {
		throw crearError(
			"El tipo de capacidad no puede superar los 255 caracteres.",
		);
	}

	if (
		detalle !== undefined &&
		detalle !== null &&
		typeof detalle !== "string"
	) {
		throw crearError("El detalle de la capacidad no es válido.");
	}

	if (
		icono_capacidad !== undefined &&
		icono_capacidad !== null &&
		typeof icono_capacidad !== "string"
	) {
		throw crearError("El icono de la capacidad no es válido.");
	}

	if (
		typeof icono_capacidad === "string" &&
		icono_capacidad.trim().length > 255
	) {
		throw crearError("El icono no puede superar los 255 caracteres.");
	}

	if (typeof detalle === "string" && detalle.trim().length > 255) {
		throw crearError("El detalle no puede superar los 255 caracteres.");
	}

	return {
		tipo: tipo.trim(),
		detalle: detalle?.trim() || null,
		icono_capacidad: icono_capacidad?.trim() || null,
	};
};

// =====================================================
// LISTAR CAPACIDADES
// =====================================================

const listarCapacidades = async () => {
	return capacidadRepository.listarCapacidades();
};

// =====================================================
// REGISTRAR CAPACIDAD
// =====================================================

const registrarCapacidad = async (datos) => {
	const datosNormalizados = validarDatosCapacidad(datos);

	return ejecutarTransaccion(async (cliente) => {
		return capacidadRepository.crearCapacidad(cliente, datosNormalizados);
	});
};

// =====================================================
// EDITAR CAPACIDAD
// =====================================================

const editarCapacidad = async (capacidadId, datos) => {
	capacidadId = validarId(capacidadId);

	const datosNormalizados = validarDatosCapacidad(datos);

	return ejecutarTransaccion(async (cliente) => {
		const capacidad = await capacidadRepository.buscarCapacidadPorId(
			cliente,
			capacidadId,
		);

		if (!capacidad) {
			throw crearError("La capacidad no existe.", 404);
		}

		return capacidadRepository.editarCapacidad(
			cliente,
			capacidadId,
			datosNormalizados,
		);
	});
};

// =====================================================
// ACTIVAR / DESACTIVAR CAPACIDAD
// =====================================================

const cambiarEstadoCapacidad = async (capacidadId, estado) => {
	capacidadId = validarId(capacidadId);

	if (!["ACTIVO", "INACTIVO"].includes(estado)) {
		throw crearError("El estado debe ser ACTIVO o INACTIVO.");
	}

	return ejecutarTransaccion(async (cliente) => {
		const capacidad = await capacidadRepository.buscarCapacidadPorId(
			cliente,
			capacidadId,
		);

		if (!capacidad) {
			throw crearError("La capacidad no existe.", 404);
		}

		if (capacidad.estado === estado) {
			throw crearError(
				estado === "ACTIVO"
					? "La capacidad ya está activa."
					: "La capacidad ya está inactiva.",
			);
		}

		return capacidadRepository.cambiarEstadoCapacidad(
			cliente,
			capacidadId,
			estado,
		);
	});
};

module.exports = {
	listarCapacidades,
	registrarCapacidad,
	editarCapacidad,
	cambiarEstadoCapacidad,
};

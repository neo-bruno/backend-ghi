const { pool } = require("../../config/database");
const rolesRepository = require("./roles.repository");

const ROL_ADMINISTRADOR = "ADMINISTRADOR";
const ESTADOS_PERMISO = ["ACTIVO", "INACTIVO"];

const crearError = (mensaje, status = 400) => {
	const error = new Error(mensaje);
	error.status = status;
	return error;
};

const validarId = (id) => {
	const numero = Number(id);

	if (!Number.isInteger(numero) || numero <= 0) {
		throw crearError("El identificador proporcionado no es válido.");
	}

	return numero;
};

const normalizarDescripcion = (valor) =>
	typeof valor === "string" && valor.trim() ? valor.trim() : null;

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
			await cliente.query("ROLLBACK");
		}

		if (error.code === "23505") {
			throw crearError("Ya existe un registro con esos datos.", 409);
		}

		throw error;
	} finally {
		cliente.release();
	}
};

// ==========================================
// ROLES
// ==========================================

const listarRoles = async () => {
	return await rolesRepository.listarRoles();
};

const crearRol = async ({ codigo, nombre, descripcion }) => {
	if (
		typeof codigo !== "string" ||
		!codigo.trim() ||
		typeof nombre !== "string" ||
		!nombre.trim()
	) {
		throw crearError("El código y el nombre son obligatorios.");
	}

	const codigoNormalizado = codigo.trim().toUpperCase();

	if (!/^[A-Z][A-Z0-9_]*$/.test(codigoNormalizado)) {
		throw crearError(
			"El código solo puede contener letras mayúsculas, números y guion bajo.",
		);
	}

	return await ejecutarTransaccion(async (cliente) => {
		const existente = await rolesRepository.buscarRolPorCodigo(
			cliente,
			codigoNormalizado,
		);

		if (existente) {
			throw crearError("El código del rol ya está registrado.", 409);
		}

		return await rolesRepository.crearRol(cliente, {
			codigo: codigoNormalizado,
			nombre: nombre.trim(),
			descripcion: normalizarDescripcion(descripcion),
		});
	});
};

const editarRol = async (rolId, { nombre, descripcion }) => {
	rolId = validarId(rolId);

	if (typeof nombre !== "string" || !nombre.trim()) {
		throw crearError("El nombre del rol es obligatorio.");
	}

	return await ejecutarTransaccion(async (cliente) => {
		const rol = await rolesRepository.buscarRolPorId(cliente, rolId);

		if (!rol) {
			throw crearError("El rol solicitado no existe.", 404);
		}

		return await rolesRepository.editarRol(cliente, rolId, {
			nombre: nombre.trim(),
			descripcion: normalizarDescripcion(descripcion),
		});
	});
};

const cambiarEstadoRol = async (rolId, activo) => {
	rolId = validarId(rolId);

	if (typeof activo !== "boolean") {
		throw crearError("El estado debe ser verdadero o falso.");
	}

	return await ejecutarTransaccion(async (cliente) => {
		const rol = await rolesRepository.buscarRolPorId(cliente, rolId);

		if (!rol) {
			throw crearError("El rol solicitado no existe.", 404);
		}

		if (rol.codigo === ROL_ADMINISTRADOR && activo === false) {
			throw crearError("No se puede desactivar el rol ADMINISTRADOR.", 403);
		}

		if (rol.activo === activo) {
			throw crearError(
				`El rol ya se encuentra ${activo ? "activo" : "inactivo"}.`,
			);
		}

		return await rolesRepository.cambiarEstadoRol(cliente, rolId, activo);
	});
};

// ==========================================
// CATÁLOGO DE PERMISOS
// ==========================================

const listarPermisos = async () => {
	return await rolesRepository.listarPermisos();
};

const crearPermiso = async ({ codigo, nombre, modulo, descripcion }) => {
	if (
		typeof codigo !== "string" ||
		!codigo.trim() ||
		typeof nombre !== "string" ||
		!nombre.trim() ||
		typeof modulo !== "string" ||
		!modulo.trim()
	) {
		throw crearError("El código, nombre y módulo son obligatorios.");
	}

	const codigoNormalizado = codigo.trim().toUpperCase();
	const moduloNormalizado = modulo.trim().toUpperCase();

	if (!/^[A-Z][A-Z0-9_]*$/.test(codigoNormalizado)) {
		throw crearError(
			"El código solo puede contener letras mayúsculas, números y guion bajo.",
		);
	}

	if (!/^[A-Z][A-Z0-9_]*$/.test(moduloNormalizado)) {
		throw crearError(
			"El módulo solo puede contener letras mayúsculas, números y guion bajo.",
		);
	}

	return await ejecutarTransaccion(async (cliente) => {
		const existente = await rolesRepository.buscarPermisoPorCodigo(
			cliente,
			codigoNormalizado,
		);

		if (existente) {
			throw crearError("El código del permiso ya está registrado.", 409);
		}

		const permiso = await rolesRepository.crearPermiso(cliente, {
			codigo: codigoNormalizado,
			nombre: nombre.trim(),
			modulo: moduloNormalizado,
			descripcion: normalizarDescripcion(descripcion),
		});

		const administrador = await rolesRepository.buscarRolPorCodigo(
			cliente,
			ROL_ADMINISTRADOR,
		);

		if (!administrador) {
			throw crearError(
				"No existe el rol ADMINISTRADOR. No se pudo registrar el permiso.",
				409,
			);
		}

		await rolesRepository.asignarPermiso(
			cliente,
			administrador.rol_id,
			permiso.permiso_id,
		);

		return {
			...permiso,
			asignado_a_administrador: true,
		};
	});
};

const editarPermiso = async (permisoId, { nombre, modulo, descripcion }) => {
	permisoId = validarId(permisoId);

	if (
		typeof nombre !== "string" ||
		!nombre.trim() ||
		typeof modulo !== "string" ||
		!modulo.trim()
	) {
		throw crearError("El nombre y módulo son obligatorios.");
	}

	const moduloNormalizado = modulo.trim().toUpperCase();

	if (!/^[A-Z][A-Z0-9_]*$/.test(moduloNormalizado)) {
		throw crearError(
			"El módulo solo puede contener letras mayúsculas, números y guion bajo.",
		);
	}

	return await ejecutarTransaccion(async (cliente) => {
		const permiso = await rolesRepository.buscarPermisoPorId(
			cliente,
			permisoId,
		);

		if (!permiso) {
			throw crearError("El permiso solicitado no existe.", 404);
		}

		return await rolesRepository.editarPermiso(cliente, permisoId, {
			nombre: nombre.trim(),
			modulo: moduloNormalizado,
			descripcion: normalizarDescripcion(descripcion),
		});
	});
};

const cambiarEstadoPermiso = async (permisoId, estado) => {
	permisoId = validarId(permisoId);

	if (!ESTADOS_PERMISO.includes(estado)) {
		throw crearError("El estado debe ser ACTIVO o INACTIVO.");
	}

	return await ejecutarTransaccion(async (cliente) => {
		const permiso = await rolesRepository.buscarPermisoPorId(
			cliente,
			permisoId,
		);

		if (!permiso) {
			throw crearError("El permiso solicitado no existe.", 404);
		}

		if (permiso.estado === estado) {
			throw crearError(`El permiso ya se encuentra ${estado.toLowerCase()}.`);
		}

		return await rolesRepository.cambiarEstadoPermiso(
			cliente,
			permisoId,
			estado,
		);
	});
};

// ==========================================
// PERMISOS ASIGNADOS A ROLES
// ==========================================

const listarPermisosPorRol = async (rolId) => {
	rolId = validarId(rolId);

	return await ejecutarTransaccion(async (cliente) => {
		const rol = await rolesRepository.buscarRolPorId(cliente, rolId);

		if (!rol) {
			throw crearError("El rol solicitado no existe.", 404);
		}

		return await rolesRepository.listarPermisosPorRol(rolId);
	});
};

const asignarPermisos = async (rolId, permisoIds) => {
	rolId = validarId(rolId);

	if (
		!Array.isArray(permisoIds) ||
		permisoIds.length === 0 ||
		!permisoIds.every((id) => Number.isInteger(Number(id)) && Number(id) > 0)
	) {
		throw crearError("Debes proporcionar identificadores de permisos válidos.");
	}

	const idsNormalizados = permisoIds.map(Number);

	if (new Set(idsNormalizados).size !== idsNormalizados.length) {
		throw crearError("No puedes repetir identificadores de permisos.");
	}

	return await ejecutarTransaccion(async (cliente) => {
		const rol = await rolesRepository.buscarRolPorId(cliente, rolId);

		if (!rol) {
			throw crearError("El rol solicitado no existe.", 404);
		}

		const permisos = await rolesRepository.buscarPermisosPorIds(
			cliente,
			idsNormalizados,
		);

		if (permisos.length !== idsNormalizados.length) {
			throw crearError("Uno o varios permisos no existen o están inactivos.");
		}

		for (const permiso of permisos) {
			await rolesRepository.asignarPermiso(cliente, rolId, permiso.permiso_id);
		}

		return {
			rol_id: rolId,
			permisos_asignados: permisos.length,
			permisos,
		};
	});
};

const retirarPermiso = async (rolId, permisoId) => {
	rolId = validarId(rolId);
	permisoId = validarId(permisoId);

	return await ejecutarTransaccion(async (cliente) => {
		const rol = await rolesRepository.buscarRolPorId(cliente, rolId);

		if (!rol) {
			throw crearError("El rol solicitado no existe.", 404);
		}

		if (rol.codigo === ROL_ADMINISTRADOR) {
			throw crearError(
				"No se pueden retirar permisos del rol ADMINISTRADOR.",
				403,
			);
		}

		const permiso = await rolesRepository.buscarPermisoPorId(
			cliente,
			permisoId,
		);

		if (!permiso) {
			throw crearError("El permiso solicitado no existe.", 404);
		}

		const resultado = await rolesRepository.retirarPermiso(
			cliente,
			rolId,
			permisoId,
		);

		if (!resultado) {
			throw crearError("El permiso no estaba asignado a este rol.", 404);
		}

		return {
			rol_id: rolId,
			permiso_id: permisoId,
			retirado: true,
		};
	});
};

module.exports = {
	listarRoles,
	crearRol,
	editarRol,
	cambiarEstadoRol,
	listarPermisos,
	crearPermiso,
	editarPermiso,
	cambiarEstadoPermiso,
	listarPermisosPorRol,
	asignarPermisos,
	retirarPermiso,
};

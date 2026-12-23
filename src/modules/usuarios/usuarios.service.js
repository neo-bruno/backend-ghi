const bcrypt = require("bcrypt");
const { pool } = require("../../config/database");
const usuariosRepository = require("./usuarios.repository");

const SALT_ROUNDS = 12;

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

const validarId = (id, campo = "ID") => {
	const numero = Number(id);

	if (!Number.isInteger(numero) || numero <= 0) {
		throw crearError(`${campo} no válido.`);
	}

	return numero;
};

const validarDatosPersonales = ({ nombres, apellidos }) => {
	if (
		typeof nombres !== "string" ||
		!nombres.trim() ||
		typeof apellidos !== "string" ||
		!apellidos.trim()
	) {
		throw crearError("Nombres y apellidos son obligatorios.");
	}
};

const validarUsername = (username) => {
	if (
		typeof username !== "string" ||
		username.trim().length < 4 ||
		username.trim().length > 80
	) {
		throw crearError("El username debe tener entre 4 y 80 caracteres.");
	}

	return username.trim();
};

const normalizarRolIds = (rolIds) => {
	if (!Array.isArray(rolIds) || rolIds.length === 0) {
		throw crearError("Debes seleccionar al menos un rol.");
	}

	const ids = rolIds.map((id) => validarId(id, "Rol"));

	if (new Set(ids).size !== ids.length) {
		throw crearError("No puedes repetir roles.");
	}

	return ids;
};

// =====================================================
// REGISTRAR USUARIO
// =====================================================

const registrarUsuario = async ({
	nombres,
	apellidos,
	username,
	password,
	roles,
}) => {
	validarDatosPersonales({ nombres, apellidos });

	username = validarUsername(username);

	if (typeof password !== "string" || password.length < 12) {
		throw crearError("La contraseña debe tener al menos 12 caracteres.");
	}

	if (
		!Array.isArray(roles) ||
		roles.length === 0 ||
		!roles.every((rol) => typeof rol === "string" && rol.trim())
	) {
		throw crearError("Debes seleccionar al menos un rol.");
	}

	const rolesNormalizados = roles.map((rol) => rol.trim().toUpperCase());

	if (new Set(rolesNormalizados).size !== rolesNormalizados.length) {
		throw crearError("No puedes repetir roles.");
	}

	return ejecutarTransaccion(async (cliente) => {
		const rolesEncontrados = await usuariosRepository.obtenerRolesActivos(
			cliente,
			rolesNormalizados,
		);

		if (rolesEncontrados.length !== rolesNormalizados.length) {
			throw crearError("Uno o varios roles no existen o están inactivos.");
		}

		const usuarioExistente = await usuariosRepository.buscarPorUsername(
			cliente,
			username,
		);

		if (usuarioExistente) {
			throw crearError("El username ya está registrado.", 409);
		}

		const passwordHash = await bcrypt.hash(password, SALT_ROUNDS);

		const persona = await usuariosRepository.crearPersona(cliente, {
			nombres: nombres.trim(),
			apellidos: apellidos.trim(),
		});

		const usuario = await usuariosRepository.crearUsuario(cliente, {
			persona_id: persona.persona_id,
			username,
			password: passwordHash,
		});

		for (const rol of rolesEncontrados) {
			await usuariosRepository.asignarRol(
				cliente,
				usuario.usuario_id,
				rol.rol_id,
			);
		}

		return {
			usuario_id: usuario.usuario_id,
			persona_id: persona.persona_id,
			username: usuario.username,
			activo: usuario.activo,
			roles: rolesEncontrados,
		};
	});
};

// =====================================================
// LISTAR USUARIOS
// =====================================================

const listarUsuarios = async () => {
	return usuariosRepository.listarUsuarios();
};

// =====================================================
// EDITAR USUARIO
// =====================================================

const editarUsuario = async (usuarioId, datos) => {
	usuarioId = validarId(usuarioId, "Usuario");

	validarDatosPersonales(datos);

	const username = validarUsername(datos.username);

	return ejecutarTransaccion(async (cliente) => {
		const usuario = await usuariosRepository.buscarUsuarioPorId(
			cliente,
			usuarioId,
		);

		if (!usuario) {
			throw crearError("El usuario no existe.", 404);
		}

		const existente = await usuariosRepository.buscarPorUsername(
			cliente,
			username,
			usuarioId,
		);

		if (existente) {
			throw crearError("El username ya está registrado.", 409);
		}

		await usuariosRepository.editarPersona(cliente, usuario.persona_id, {
			nombres: datos.nombres.trim(),
			apellidos: datos.apellidos.trim(),
		});

		const actualizado = await usuariosRepository.editarUsuario(
			cliente,
			usuarioId,
			username,
		);

		return {
			...actualizado,
			nombres: datos.nombres.trim(),
			apellidos: datos.apellidos.trim(),
		};
	});
};

// =====================================================
// ACTIVAR / DESACTIVAR USUARIO
// =====================================================
const cambiarEstadoUsuario = async (
	usuarioId,
	activo,
	usuarioSolicitanteId,
) => {
	usuarioId = validarId(usuarioId, "Usuario");
	usuarioSolicitanteId = validarId(usuarioSolicitanteId, "Usuario solicitante");

	if (typeof activo !== "boolean") {
		throw crearError("El estado debe ser verdadero o falso.");
	}

	if (!activo && usuarioId === usuarioSolicitanteId) {
		throw crearError("No puedes desactivar tu propia cuenta.");
	}

	return ejecutarTransaccion(async (cliente) => {
		const usuario = await usuariosRepository.buscarUsuarioPorId(
			cliente,
			usuarioId,
		);

		if (!usuario) {
			throw crearError("El usuario no existe.", 404);
		}

		if (usuario.activo === activo) {
			throw crearError(
				activo ? "El usuario ya está activo." : "El usuario ya está inactivo.",
			);
		}

		if (!activo) {
			const esAdministrador = await usuariosRepository.tieneRolAdministrador(
				cliente,
				usuarioId,
			);

			if (esAdministrador) {
				const administradores =
					await usuariosRepository.contarAdministradoresActivos(
						cliente,
						usuarioId,
					);

				if (administradores === 0) {
					throw crearError(
						"No puedes desactivar la última cuenta administradora.",
						409,
					);
				}
			}
		}

		return usuariosRepository.cambiarEstadoUsuario(cliente, usuarioId, activo);
	});
};

// =====================================================
// ASIGNAR ROLES
// =====================================================

const asignarRoles = async (usuarioId, rolIds) => {
	usuarioId = validarId(usuarioId, "Usuario");
	const ids = normalizarRolIds(rolIds);

	return ejecutarTransaccion(async (cliente) => {
		const usuario = await usuariosRepository.buscarUsuarioPorId(
			cliente,
			usuarioId,
		);

		if (!usuario) {
			throw crearError("El usuario no existe.", 404);
		}

		const roles = await usuariosRepository.buscarRolesPorIds(cliente, ids);

		if (roles.length !== ids.length) {
			throw crearError("Uno o varios roles no existen o están inactivos.");
		}

		for (const rol of roles) {
			await usuariosRepository.asignarRol(cliente, usuarioId, rol.rol_id);
		}

		return {
			usuario_id: usuarioId,
			roles,
		};
	});
};

// =====================================================
// RETIRAR ROL
// =====================================================

const retirarRol = async (usuarioId, rolId) => {
	usuarioId = validarId(usuarioId, "Usuario");
	rolId = validarId(rolId, "Rol");

	return ejecutarTransaccion(async (cliente) => {
		const usuario = await usuariosRepository.buscarUsuarioPorId(
			cliente,
			usuarioId,
		);

		if (!usuario) {
			throw crearError("El usuario no existe.", 404);
		}

		const asignacion = await usuariosRepository.buscarAsignacionRol(
			cliente,
			usuarioId,
			rolId,
		);

		if (!asignacion) {
			throw crearError("El usuario no tiene asignado ese rol.", 404);
		}

		if (asignacion.codigo === "ADMINISTRADOR" && usuario.activo) {
			const administradores =
				await usuariosRepository.contarAdministradoresActivos(
					cliente,
					usuarioId,
				);

			if (administradores === 0) {
				throw crearError(
					"No puedes retirar el rol del último administrador activo.",
					409,
				);
			}
		}

		await usuariosRepository.retirarRol(cliente, usuarioId, rolId);

		return {
			usuario_id: usuarioId,
			rol_id: rolId,
			rol_retirado: true,
		};
	});
};

module.exports = {
	registrarUsuario,
	listarUsuarios,
	editarUsuario,
	cambiarEstadoUsuario,
	asignarRoles,
	retirarRol,
};

const usuariosService = require("./usuarios.service");

// =====================================================
// REGISTRAR USUARIO
// =====================================================

const registrarUsuario = async (req, res, next) => {
	try {
		const usuario = await usuariosService.registrarUsuario(req.body);

		return res.status(201).json({
			success: true,
			message: "Usuario registrado correctamente.",
			data: usuario,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// LISTAR USUARIOS
// =====================================================

const listarUsuarios = async (req, res, next) => {
	try {
		const usuarios = await usuariosService.listarUsuarios();

		return res.status(200).json({
			success: true,
			message: "Usuarios consultados correctamente.",
			data: usuarios,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// EDITAR USUARIO
// =====================================================

const editarUsuario = async (req, res, next) => {
	try {
		const usuario = await usuariosService.editarUsuario(
			req.params.usuarioId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Usuario actualizado correctamente.",
			data: usuario,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ACTIVAR / DESACTIVAR USUARIO
// =====================================================

const cambiarEstadoUsuario = async (req, res, next) => {
	try {
		const usuario = await usuariosService.cambiarEstadoUsuario(
			req.params.usuarioId,
			req.body.activo,
			req.usuario.usuario_id,
		);

		return res.status(200).json({
			success: true,
			message: usuario.activo
				? "Usuario activado correctamente."
				: "Usuario desactivado correctamente.",
			data: usuario,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// ASIGNAR ROLES
// =====================================================

const asignarRoles = async (req, res, next) => {
	try {
		const resultado = await usuariosService.asignarRoles(
			req.params.usuarioId,
			req.body.rolIds,
		);

		return res.status(200).json({
			success: true,
			message: "Roles asignados correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

// =====================================================
// RETIRAR ROL
// =====================================================

const retirarRol = async (req, res, next) => {
	try {
		const resultado = await usuariosService.retirarRol(
			req.params.usuarioId,
			req.params.rolId,
		);

		return res.status(200).json({
			success: true,
			message: "Rol retirado correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	registrarUsuario,
	listarUsuarios,
	editarUsuario,
	cambiarEstadoUsuario,
	asignarRoles,
	retirarRol,
};

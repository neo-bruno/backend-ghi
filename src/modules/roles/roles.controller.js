const rolesService = require("./roles.service");

// ==========================================
// ROLES
// ==========================================

const listarRoles = async (req, res, next) => {
	try {
		const data = await rolesService.listarRoles();

		return res.status(200).json({
			success: true,
			message: "Roles consultados correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const crearRol = async (req, res, next) => {
	try {
		const data = await rolesService.crearRol(req.body);

		return res.status(201).json({
			success: true,
			message: "Rol creado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const editarRol = async (req, res, next) => {
	try {
		const data = await rolesService.editarRol(req.params.rolId, req.body);

		return res.status(200).json({
			success: true,
			message: "Rol actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const cambiarEstadoRol = async (req, res, next) => {
	try {
		const data = await rolesService.cambiarEstadoRol(
			req.params.rolId,
			req.body.activo,
		);

		return res.status(200).json({
			success: true,
			message: "Estado del rol actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

// ==========================================
// CATÁLOGO DE PERMISOS
// ==========================================

const listarPermisos = async (req, res, next) => {
	try {
		const data = await rolesService.listarPermisos();

		return res.status(200).json({
			success: true,
			message: "Permisos consultados correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const crearPermiso = async (req, res, next) => {
	try {
		const data = await rolesService.crearPermiso(req.body);

		return res.status(201).json({
			success: true,
			message: "Permiso registrado y asignado al rol ADMINISTRADOR.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const editarPermiso = async (req, res, next) => {
	try {
		const data = await rolesService.editarPermiso(
			req.params.permisoId,
			req.body,
		);

		return res.status(200).json({
			success: true,
			message: "Permiso actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const cambiarEstadoPermiso = async (req, res, next) => {
	try {
		const data = await rolesService.cambiarEstadoPermiso(
			req.params.permisoId,
			req.body.estado,
		);

		return res.status(200).json({
			success: true,
			message: "Estado del permiso actualizado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

// ==========================================
// PERMISOS ASIGNADOS A ROLES
// ==========================================

const listarPermisosPorRol = async (req, res, next) => {
	try {
		const data = await rolesService.listarPermisosPorRol(req.params.rolId);

		return res.status(200).json({
			success: true,
			message: "Permisos del rol consultados correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const asignarPermisos = async (req, res, next) => {
	try {
		const data = await rolesService.asignarPermisos(
			req.params.rolId,
			req.body.permisoIds,
		);

		return res.status(200).json({
			success: true,
			message: "Permisos asignados correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
};

const retirarPermiso = async (req, res, next) => {
	try {
		const data = await rolesService.retirarPermiso(
			req.params.rolId,
			req.params.permisoId,
		);

		return res.status(200).json({
			success: true,
			message: "Permiso retirado correctamente.",
			data,
		});
	} catch (error) {
		next(error);
	}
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

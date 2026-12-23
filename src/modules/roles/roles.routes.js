const express = require("express");
const router = express.Router();

const autenticar = require("../../middlewares/autenticacion");
const autorizar = require("../../middlewares/autorizacion");

const rolesController = require("./roles.controller");

// Todas las rutas requieren autenticación
router.use(autenticar);

// ==========================================
// ROLES
// ==========================================

router.get("/", autorizar("ROL_CONSULTAR"), rolesController.listarRoles);

router.post("/", autorizar("ROL_CREAR"), rolesController.crearRol);

router.put("/:rolId", autorizar("ROL_EDITAR"), rolesController.editarRol);

router.patch("/:rolId/estado", autorizar("ROL_GESTIONAR_ESTADO"), rolesController.cambiarEstadoRol);

// ==========================================
// CATÁLOGO DE PERMISOS
// ==========================================

router.get("/permisos", autorizar("PERMISO_CONSULTAR"), rolesController.listarPermisos);

router.post("/permisos", autorizar("PERMISO_CREAR"), rolesController.crearPermiso);

router.put("/permisos/:permisoId", autorizar("PERMISO_EDITAR"), rolesController.editarPermiso);

router.patch("/permisos/:permisoId/estado", autorizar("PERMISO_GESTIONAR_ESTADO"), rolesController.cambiarEstadoPermiso);

// ==========================================
// ASIGNACIÓN DE PERMISOS A ROLES
// ==========================================

router.get("/:rolId/permisos", autorizar("ROL_CONSULTAR"), rolesController.listarPermisosPorRol);

router.post("/:rolId/permisos", autorizar("ROL_GESTIONAR_PERMISOS"), rolesController.asignarPermisos);

router.delete("/:rolId/permisos/:permisoId", autorizar("ROL_GESTIONAR_PERMISOS"), rolesController.retirarPermiso,);

module.exports = router;

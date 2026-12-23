const express = require("express");

const router = express.Router();

const controller = require("./habitacion-grupo.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// ============================================================
// GHI - MÓDULO HABITACIÓN GRUPO
// Capa: routes
// ============================================================

router.use(autenticar);

// ============================================================
// LISTAR ASIGNACIONES
// GET /api/recepcion/habitacion-grupo
// ============================================================

router.get(
	"/",
	autorizar("HABITACION_GRUPO_CONSULTAR"),
	controller.listarHabitacionesGrupos,
);

// ============================================================
// CREAR ASIGNACIÓN
// POST /api/recepcion/habitacion-grupo
// ============================================================

router.post(
	"/",
	autorizar("HABITACION_GRUPO_CREAR"),
	controller.crearHabitacionGrupo,
);

// ============================================================
// EDITAR ASIGNACIÓN
// PUT /api/recepcion/habitacion-grupo/:habitacionGrupoId
// ============================================================

router.put(
	"/:habitacionGrupoId",
	autorizar("HABITACION_GRUPO_EDITAR"),
	controller.editarHabitacionGrupo,
);

// ============================================================
// ELIMINAR ASIGNACIÓN
// DELETE /api/recepcion/habitacion-grupo/:habitacionGrupoId
// ============================================================

router.delete(
	"/:habitacionGrupoId",
	autorizar("HABITACION_GRUPO_ELIMINAR"),
	controller.eliminarHabitacionGrupo,
);

// ============================================================
// EXPORTAR ROUTER
// ============================================================

module.exports = router;

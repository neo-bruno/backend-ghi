const express = require("express");

const router = express.Router();

const controller = require("./capacidad-grupo.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// ============================================================
// GHI - MÓDULO CAPACIDAD GRUPO
// Capa: routes
// ============================================================

router.use(autenticar);

// ============================================================
// LISTAR CAPACIDADES DE GRUPOS
// GET /api/recepcion/capacidad-grupo
// ============================================================
router.get("/", autorizar("CAPACIDAD_GRUPO_CONSULTAR"), controller.listarCapacidadesGrupo);

// ============================================================
// REGISTRAR CAPACIDAD EN GRUPO
// POST /api/recepcion/capacidad-grupo
// ============================================================
router.post("/", autorizar("CAPACIDAD_GRUPO_CREAR"), controller.crearCapacidadGrupo);

// ============================================================
// EDITAR CAPACIDAD DE GRUPO
// PUT /api/recepcion/capacidad-grupo/:capacidadHabitacionId
// ============================================================
router.put("/:capacidadHabitacionId", autorizar("CAPACIDAD_GRUPO_EDITAR"), controller.editarCapacidadGrupo);

// ============================================================
// EXPORTAR ROUTER
// ============================================================
module.exports = router;

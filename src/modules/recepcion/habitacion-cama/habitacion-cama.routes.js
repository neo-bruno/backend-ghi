const express = require("express");
const router = express.Router();

const controller = require("./habitacion-cama.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// =====================================================
// CONSULTAR ASIGNACIONES
// =====================================================
router.get("/", autenticar, autorizar("HABITACION_CAMA_CONSULTAR"), controller.listarHabitacionesCamas);

// =====================================================
// CREAR ASIGNACIÓN
// =====================================================
router.post("/", autenticar, autorizar("HABITACION_CAMA_CREAR"), controller.crearHabitacionCama);

// =====================================================
// EDITAR ASIGNACIÓN
// =====================================================
router.put("/:habitacionCamaId", autenticar, autorizar("HABITACION_CAMA_EDITAR"), controller.editarHabitacionCama);

// =====================================================
// ELIMINAR ASIGNACIÓN
// =====================================================
router.delete("/:habitacionCamaId", autenticar, autorizar("HABITACION_CAMA_ELIMINAR"), controller.eliminarHabitacionCama);

module.exports = router;

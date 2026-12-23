const express = require("express");
const router = express.Router();

const controller = require("./habitacion-cama-lenceria.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// =====================================================
// CONSULTAR CONFIGURACIONES
// =====================================================
router.get("/", autenticar, autorizar("HABITACION_CAMA_LENCERIA_CONSULTAR"), controller.listarHabitacionesCamasLenceria,);

// =====================================================
// CREAR CONFIGURACIÓN
// =====================================================
router.post("/", autenticar, autorizar("HABITACION_CAMA_LENCERIA_CREAR"), controller.crearHabitacionCamaLenceria,);

// =====================================================
// ACTUALIZAR CONFIGURACIÓN
// =====================================================
router.put("/:habitacionCamaLenceriaId", autenticar, autorizar("HABITACION_CAMA_LENCERIA_EDITAR"), controller.actualizarHabitacionCamaLenceria,);

// =====================================================
// ELIMINAR CONFIGURACIÓN
// =====================================================
router.delete("/:habitacionCamaLenceriaId", autenticar, autorizar("HABITACION_CAMA_LENCERIA_ELIMINAR"), controller.eliminarHabitacionCamaLenceria,);

module.exports = router;

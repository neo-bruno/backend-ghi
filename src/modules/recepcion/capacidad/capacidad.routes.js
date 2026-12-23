const express = require("express");

const router = express.Router();

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

const capacidadController = require("./capacidad.controller");

// =====================================================
// CONSULTAR CAPACIDADES
// =====================================================
router.get("/", autenticar, autorizar("CAPACIDAD_CONSULTAR"), capacidadController.listarCapacidades);

// =====================================================
// REGISTRAR CAPACIDAD
// =====================================================
router.post("/", autenticar, autorizar("CAPACIDAD_CREAR"), capacidadController.registrarCapacidad);

// =====================================================
// EDITAR CAPACIDAD
// =====================================================
router.put("/:capacidadId", autenticar, autorizar("CAPACIDAD_EDITAR"), capacidadController.editarCapacidad);

// =====================================================
// ACTIVAR / DESACTIVAR CAPACIDAD
// =====================================================
router.patch("/:capacidadId/estado", autenticar, autorizar("CAPACIDAD_GESTIONAR_ESTADO"), capacidadController.cambiarEstadoCapacidad);

module.exports = router;

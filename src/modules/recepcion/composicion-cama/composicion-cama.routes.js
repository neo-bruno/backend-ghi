const express = require("express");
const router = express.Router();

const controller = require("./composicion-cama.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// =====================================================
// CONSULTAR COMPOSICIONES
// =====================================================
router.get("/", autenticar, autorizar("COMPOSICION_CAMA_CONSULTAR"), controller.listarComposicionesCama);

// =====================================================
// CREAR COMPOSICIÓN
// =====================================================
router.post("/", autenticar, autorizar("COMPOSICION_CAMA_CREAR"), controller.crearComposicionCama);

// =====================================================
// EDITAR COMPOSICIÓN
// =====================================================
router.put("/:composicionCamaId", autenticar, autorizar("COMPOSICION_CAMA_EDITAR"), controller.editarComposicionCama);

// =====================================================
// ELIMINAR COMPOSICIÓN
// =====================================================
router.delete("/:composicionCamaId", autenticar, autorizar("COMPOSICION_CAMA_ELIMINAR"), controller.eliminarComposicionCama);

module.exports = router;

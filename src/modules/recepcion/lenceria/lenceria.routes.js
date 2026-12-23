const express = require("express");
const router = express.Router();

const controller = require("./lenceria.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// =====================================================
// CONSULTAR LENCERÍA
// =====================================================
router.get("/", autenticar, autorizar("LENCERIA_CONSULTAR"), controller.listarLenceria);

// =====================================================
// CREAR LENCERÍA
// =====================================================
router.post("/", autenticar, autorizar("LENCERIA_CREAR"), controller.crearLenceria);

// =====================================================
// EDITAR LENCERÍA
// =====================================================
router.put("/:lenceriaId", autenticar, autorizar("LENCERIA_EDITAR"), controller.editarLenceria);

// =====================================================
// CAMBIAR ESTADO GENERAL
// =====================================================
router.patch("/:lenceriaId/estado", autenticar, autorizar("LENCERIA_GESTIONAR_ESTADO"), controller.cambiarEstadoLenceria);

module.exports = router;

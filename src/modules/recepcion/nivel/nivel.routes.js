const express = require("express");

const router = express.Router();

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

const nivelController = require("./nivel.controller");

// =====================================================
// CONSULTAR NIVELES
// =====================================================
router.get("/", autenticar, autorizar("NIVEL_CONSULTAR"), nivelController.listarNiveles);

// =====================================================
// REGISTRAR NIVEL
// =====================================================
router.post("/", autenticar, autorizar("NIVEL_CREAR"), nivelController.registrarNivel);

// =====================================================
// EDITAR NIVEL
// =====================================================
router.put("/:nivelId", autenticar, autorizar("NIVEL_EDITAR"), nivelController.editarNivel);

// =====================================================
// ACTIVAR / DESACTIVAR NIVEL
// =====================================================
router.patch("/:nivelId/estado", autenticar, autorizar("NIVEL_GESTIONAR_ESTADO"), nivelController.cambiarEstadoNivel);

module.exports = router;

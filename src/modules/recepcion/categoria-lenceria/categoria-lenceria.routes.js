const express = require("express");
const router = express.Router();

const controller = require("./categoria-lenceria.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// =====================================================
// CONSULTAR CATEGORÍAS
// =====================================================
router.get("/", autenticar, autorizar("CATEGORIA_LENCERIA_CONSULTAR"), controller.listarCategoriasLenceria);

// =====================================================
// CREAR CATEGORÍA
// =====================================================
router.post("/", autenticar, autorizar("CATEGORIA_LENCERIA_CREAR"), controller.crearCategoriaLenceria,);

// =====================================================
// EDITAR CATEGORÍA
// =====================================================
router.put("/:categoriaLenceriaId", autenticar, autorizar("CATEGORIA_LENCERIA_EDITAR"), controller.editarCategoriaLenceria,);

// =====================================================
// CAMBIAR ESTADO
// =====================================================
router.patch("/:categoriaLenceriaId/estado", autenticar, autorizar("CATEGORIA_LENCERIA_GESTIONAR_ESTADO"), controller.cambiarEstadoCategoriaLenceria);

module.exports = router;

const express = require("express");

const router = express.Router();

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

const categoriaController = require("./categoria.controller");

// =====================================================
// CONSULTAR CATEGORIAS
// =====================================================
router.get("/", autenticar, autorizar("CATEGORIA_CONSULTAR"), categoriaController.listarCategorias);

// =====================================================
// REGISTRAR CATEGORIA
// =====================================================
router.post("/", autenticar, autorizar("CATEGORIA_CREAR"), categoriaController.registrarCategoria);

// =====================================================
// EDITAR CATEGORIA
// =====================================================
router.put("/:categoriaId", autenticar, autorizar("CATEGORIA_EDITAR"), categoriaController.editarCategoria);

// =====================================================
// ACTIVAR / DESACTIVAR CATEGORIA
// =====================================================
router.patch("/:categoriaId/estado", autenticar, autorizar("CATEGORIA_GESTIONAR_ESTADO"), categoriaController.cambiarEstadoCategoria);

module.exports = router;

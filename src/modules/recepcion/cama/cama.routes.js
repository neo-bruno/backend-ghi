const express = require("express");
const router = express.Router();

const controller = require("./cama.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

router.use(autenticar);

router.get("/", autorizar("CAMA_CONSULTAR"), controller.listarCamas);

router.post("/", autorizar("CAMA_CREAR"), controller.crearCama);

router.put("/:camaId", autorizar("CAMA_EDITAR"), controller.editarCama);

router.patch("/:camaId/estado", autorizar("CAMA_GESTIONAR_ESTADO"), controller.cambiarEstadoCama);

module.exports = router;

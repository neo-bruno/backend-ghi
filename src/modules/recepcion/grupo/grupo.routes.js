const express = require("express");
const router = express.Router();

const controller = require("./grupo.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

router.use(autenticar);

router.get("/", autorizar("GRUPO_CONSULTAR"), controller.listarGrupos);

router.post("/", autorizar("GRUPO_CREAR"), controller.crearGrupo);

router.put("/:grupoId", autorizar("GRUPO_EDITAR"), controller.editarGrupo);

module.exports = router;

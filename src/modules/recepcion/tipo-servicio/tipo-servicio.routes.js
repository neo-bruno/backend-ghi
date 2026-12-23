const express = require("express");
const router = express.Router();

const controller = require("./tipo-servicio.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

router.use(autenticar);

router.get("/", autorizar("TIPO_SERVICIO_CONSULTAR"), controller.listarTiposServicio);

router.post("/", autorizar("TIPO_SERVICIO_CREAR"), controller.crearTipoServicio);

router.put("/:tipoServicioId", autorizar("TIPO_SERVICIO_EDITAR"), controller.editarTipoServicio);

router.patch("/:tipoServicioId/estado", autorizar("TIPO_SERVICIO_GESTIONAR_ESTADO"), controller.cambiarEstadoTipoServicio);

module.exports = router;

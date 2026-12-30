const express = require("express");
const router = express.Router();

const controller = require("./anticipos.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// PROTEGER TODAS LAS RUTAS DE ANTICIPOS
router.use(autenticar);

// REGISTRAR ANTICIPO DE UNA RESERVA
router.post("/", autorizar("ANTICIPO_REGISTRAR"), controller.registrarAnticipo);

module.exports = router;

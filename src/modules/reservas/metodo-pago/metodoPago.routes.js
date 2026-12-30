const express = require("express");
const router = express.Router();

const controller = require("./metodoPago.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

router.use(autenticar);

// LISTAR MÉTODOS DE PAGO ACTIVOS PARA ANTICIPOS
router.get("/", autorizar("RESERVA_CONSULTAR"), controller.listarMetodosPago);

module.exports = router;

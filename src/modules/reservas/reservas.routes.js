const express = require("express");
const router = express.Router();

const controller = require("./reservas.controller");

const autenticar = require("../../middlewares/autenticacion");
const autorizar = require("../../middlewares/autorizacion");

router.use(autenticar);

// CONSULTA DE DISPONIBILIDAD POR FECHA Y HORA
router.get("/disponibilidad", autorizar("RESERVA_CONSULTAR"), controller.consultarDisponibilidad,);

// LISTAR RESERVAS
router.get("/", autorizar("RESERVA_CONSULTAR"), controller.listarReservas);

// CONSULTAR DETALLE DE UNA RESERVA
router.get("/:reservaId", autorizar("RESERVA_CONSULTAR"), controller.obtenerReservaPorId,);

// REGISTRAR RESERVA INDIVIDUAL
router.post("/", autorizar("RESERVA_REGISTRAR"), controller.registrarReserva);

module.exports = router;

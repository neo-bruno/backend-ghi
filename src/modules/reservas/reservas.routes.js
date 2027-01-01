const express = require("express");
const router = express.Router();

const controller = require("./reservas.controller");

const anticiposRoutes = require("./anticipos/anticipos.routes");

const autenticar = require("../../middlewares/autenticacion");
const autorizar = require("../../middlewares/autorizacion");

router.use(autenticar);
// ==========================================
// PAGOS Y ANTICIPOS DE RESERVAS
// ==========================================
router.use("/anticipos", anticiposRoutes);


// CONSULTA DE DISPONIBILIDAD POR FECHA Y HORA
router.get("/disponibilidad", autorizar("RESERVA_CONSULTAR"), controller.consultarDisponibilidad,);

// LISTAR RESERVAS
router.get("/", autorizar("RESERVA_CONSULTAR"), controller.listarReservas);

// CONSULTAR DETALLE DE UNA RESERVA
router.get("/:reservaId", autorizar("RESERVA_CONSULTAR"), controller.obtenerReservaPorId,);

// CONSULTAR HABITACIONES DISPONIBLES PARA CAMBIAR UNA RESERVA
router.get("/:reservaId/habitaciones-disponibles", autorizar("RECEPCION_RESERVA_EDITAR"), controller.consultarHabitacionesDisponibles);

// REGISTRAR RESERVA INDIVIDUAL
router.post("/", autorizar("RESERVA_REGISTRAR"), controller.registrarReserva);

// MODIFICAR FECHAS Y HORAS DE UNA RESERVA
router.put("/:reservaId/periodo", autorizar("RECEPCION_RESERVA_EDITAR"), controller.modificarPeriodoReserva,);

// CAMBIAR HABITACIÓN DE UNA RESERVA
router.put("/:reservaId/habitacion", autorizar("RECEPCION_RESERVA_EDITAR"), controller.cambiarHabitacion);

// CAMBIAR ESTADO DE UNA RESERVA
router.put("/:reservaId/estado", autorizar("RECEPCION_RESERVA_EDITAR"), controller.cambiarEstadoReserva);

module.exports = router;

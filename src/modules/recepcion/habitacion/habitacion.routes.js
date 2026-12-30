const express = require("express");
const router = express.Router();

const controller = require("./habitacion.controller");
const cargarImagenesHabitacion = require("../../../middlewares/imagenHabitacion");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

router.use(autenticar);

router.get("/", autorizar("HABITACION_CONSULTAR"), controller.listarHabitaciones,);

router.get("/reservas", autorizar("HABITACION_CONSULTAR"), controller.listarHabitacionesConReservas,);

router.post("/", autorizar("HABITACION_CREAR"), controller.crearHabitacion);

router.put("/:habitacionId", autorizar("HABITACION_EDITAR"), controller.editarHabitacion);

router.patch("/:habitacionId/estado", autorizar("HABITACION_GESTIONAR_ESTADO"), controller.cambiarEstadoHabitacion);

router.patch("/:habitacionId/activo", autorizar("HABITACION_GESTIONAR_ESTADO"), controller.cambiarActivoHabitacion);

// ==========================================
// IMÁGENES DE HABITACIONES
// ==========================================
router.get("/:habitacionId/imagenes", autorizar("HABITACION_CONSULTAR"), controller.listarImagenesHabitacion);
router.post("/:habitacionId/imagenes", autorizar("HABITACION_EDITAR"), cargarImagenesHabitacion, controller.subirImagenesHabitacion,);
router.delete("/:habitacionId/imagenes/:imagenHabitacionId", autorizar("HABITACION_EDITAR"), controller.eliminarImagenHabitacion,);

module.exports = router;

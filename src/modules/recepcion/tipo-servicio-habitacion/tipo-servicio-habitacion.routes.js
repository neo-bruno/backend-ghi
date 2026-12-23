const express = require("express");
const router = express.Router();

const {
	listar,
	crear,
	eliminar,
} = require("./tipo-servicio-habitacion.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// Todas las rutas requieren autenticación
router.use(autenticar);

// Consultar relaciones
router.get("/", autorizar("TIPO_SERVICIO_HABITACION_CONSULTAR"), listar);

// Crear relación
router.post("/", autorizar("TIPO_SERVICIO_HABITACION_CREAR"), crear);

// Eliminar relación
router.delete("/:id", autorizar("TIPO_SERVICIO_HABITACION_ELIMINAR"), eliminar);

module.exports = router;

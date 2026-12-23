const express = require("express");
const router = express.Router();

const {listar, crear, editar, eliminar} = require("./config-habitacion-lenceria.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// Todas las rutas requieren autenticación
router.use(autenticar);

// Consultar configuraciones
router.get("/", autorizar("CONFIG_HABITACION_LENCERIA_CONSULTAR"), listar);

// Crear configuración
router.post("/", autorizar("CONFIG_HABITACION_LENCERIA_CREAR"), crear);

// Editar configuración
router.put("/:id", autorizar("CONFIG_HABITACION_LENCERIA_EDITAR"), editar);

// Eliminar configuración
router.delete("/:id", autorizar("CONFIG_HABITACION_LENCERIA_ELIMINAR"), eliminar);

module.exports = router;

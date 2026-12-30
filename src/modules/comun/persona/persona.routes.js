const express = require("express");
const router = express.Router();

const controller = require("./persona.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

router.use(autenticar);

// BUSCAR PERSONAS
router.get("/buscar", autorizar("PERSONA_CONSULTAR"), controller.buscarPersonas,);

// CONSULTAR PERSONA POR ID
router.get("/:personaId", autorizar("PERSONA_CONSULTAR"), controller.buscarPersonaPorId,);

// REGISTRAR PERSONA
router.post("/", autorizar("PERSONA_REGISTRAR"), controller.registrarPersona);

module.exports = router;

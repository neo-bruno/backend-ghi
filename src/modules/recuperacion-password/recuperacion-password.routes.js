const express = require("express");

const router = express.Router();

const controller = require("./recuperacion-password.controller");

// Solicitar recuperación de contraseña.
router.post("/solicitar", controller.solicitarRecuperacion);

// Restablecer contraseña.
router.post("/restablecer", controller.restablecerPassword);

module.exports = router;

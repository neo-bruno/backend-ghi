const express = require("express");

const router = express.Router();

const autenticacionController = require("./autenticacion.controller");
const validar = require("../../middlewares/validacion");

// Validación de los datos de inicio de sesión.
const validarInicioSesion = validar([
	{
		campo: "username",
		requerido: true,
		tipo: "string",
		minimo: 4,
		mensaje:
			"El nombre de usuario es obligatorio y debe tener al menos 4 caracteres",
	},
	{
		campo: "password",
		requerido: true,
		tipo: "string",
		minimo: 1,
		mensaje: "La contraseña es obligatoria",
	},
]);

// POST /api/autenticacion/login
router.post("/login", validarInicioSesion, autenticacionController.iniciarSesion);

module.exports = router;

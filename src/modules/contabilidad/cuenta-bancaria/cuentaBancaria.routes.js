const express = require("express");
const router = express.Router();

const cuentaBancariaController = require("./cuentaBancaria.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// ============================================================
// ROUTES: CUENTAS BANCARIAS
// GHI - Gestión Hotelera Itzel
// ============================================================

router.use(autenticar);

// ============================================================
// LISTAR CUENTAS BANCARIAS ACTIVAS
// ============================================================
router.get("/", autorizar("CONTABILIDAD_CAJA_GESTIONAR"), cuentaBancariaController.listarCuentasBancarias,);

module.exports = router;

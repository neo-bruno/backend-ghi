const express = require("express");
const router = express.Router();
const controller = require("../tesoreria/tesoreria.controller");
const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

router.use(autenticar);

router.get("/cuentas", autorizar("CONTABILIDAD_CUENTA_TESORERIA_CONSULTAR"), controller.listarCuentas);
router.get("/metodos-pago", autorizar("CONTABILIDAD_CUENTA_TESORERIA_CONSULTAR"), controller.listarMetodosPago);
router.get("/movimientos", autorizar("CONTABILIDAD_CUENTA_TESORERIA_CONSULTAR"), controller.listarMovimientos);
router.post("/movimientos/manuales", autorizar("CONTABILIDAD_MOVIMIENTO_TESORERIA_REGISTRAR"), controller.registrarMovimientoManual);
router.post("/transferencias", autorizar("CONTABILIDAD_TRANSFERENCIA_REGISTRAR"), controller.registrarTransferencia);
module.exports = router;

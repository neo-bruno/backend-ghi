const express = require("express");
const router = express.Router();

const planCuentaRoutes = require("./planCuenta.routes");
const periodoContableRoutes = require("./periodoContable.routes");
const centroCostoRoutes = require("./centroCosto.routes");
const reglaContableRoutes = require("./reglaContable.routes");

router.use("/plan-cuentas", planCuentaRoutes);
router.use("/periodos", periodoContableRoutes);
router.use("/centros-costo", centroCostoRoutes);
router.use("/reglas-contables", reglaContableRoutes);

module.exports = router;

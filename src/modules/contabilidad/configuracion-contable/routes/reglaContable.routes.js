const express = require("express");
const controller = require("../controllers/reglaContable.controller");
const autenticar = require("../../../../middlewares/autenticacion");
const authorize = require("../../../../middlewares/autorizacion");
const router = express.Router();

router.use(autenticar);

router.get("/", authorize("CONTABILIDAD_REGLA_CONTABLE_CONSULTAR"), controller.getAll);
router.get("/:id", authorize("CONTABILIDAD_REGLA_CONTABLE_CONSULTAR"), controller.getById);
router.post("/", authorize("CONTABILIDAD_REGLA_CONTABLE_ADMINISTRAR"), controller.create);
router.put("/:id", authorize("CONTABILIDAD_REGLA_CONTABLE_ADMINISTRAR"), controller.update);
router.patch("/:id/estado", authorize("CONTABILIDAD_REGLA_CONTABLE_ADMINISTRAR"), controller.setActivo);

module.exports = router;

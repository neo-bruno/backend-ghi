const express = require("express");
const controller = require("../controllers/planCuenta.controller");
const authorize = require("../../../../middlewares/autorizacion");
const router = express.Router();

router.get("/", authorize("CONTABILIDAD_PLAN_CUENTA_CONSULTAR"), controller.getAll);
router.get("/arbol", authorize("CONTABILIDAD_PLAN_CUENTA_CONSULTAR"), controller.getTree);
router.get("/:id", authorize("CONTABILIDAD_PLAN_CUENTA_CONSULTAR"), controller.getById);
router.post("/", authorize("CONTABILIDAD_PLAN_CUENTA_CREAR"), controller.create);
router.put("/:id", authorize("CONTABILIDAD_PLAN_CUENTA_MODIFICAR"), controller.update);
router.patch("/:id/estado", authorize("CONTABILIDAD_PLAN_CUENTA_CAMBIAR_ESTADO"), controller.setActivo);

module.exports = router;

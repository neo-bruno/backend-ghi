const express = require("express");
const controller = require("../controllers/periodoContable.controller");
const authorize = require("../../../../middlewares/autorizacion");
const router = express.Router();

router.get("/", authorize("CONTABILIDAD_PERIODO_CONSULTAR"), controller.getAll);
router.get("/:id", authorize("CONTABILIDAD_PERIODO_CONSULTAR"), controller.getById);
router.post("/", authorize("CONTABILIDAD_PERIODO_CREAR"), controller.create);
router.put("/:id", authorize("CONTABILIDAD_PERIODO_MODIFICAR"), controller.update);
router.patch("/:id/cerrar", authorize("CONTABILIDAD_PERIODO_CERRAR"), controller.cerrar);

module.exports = router;

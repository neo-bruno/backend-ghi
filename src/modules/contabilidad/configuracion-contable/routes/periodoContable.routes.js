const express = require("express");
const controller = require("../controllers/periodoContable.controller");
const autenticar = require("../../../../middlewares/autenticacion");
const authorize = require("../../../../middlewares/autorizacion");
const router = express.Router();

router.use(autenticar);

router.get("/", authorize("CONTABILIDAD_PERIODO_CONSULTAR"), controller.getAll);
// Debe declararse antes de /:id para que Express no interprete "detalle" como ID.
router.get("/:id/detalle", authorize("CONTABILIDAD_PERIODO_CONSULTAR"), controller.getDetalleById);
router.get("/:id", authorize("CONTABILIDAD_PERIODO_CONSULTAR"), controller.getById);
router.post("/", authorize("CONTABILIDAD_PERIODO_CREAR"), controller.create);
router.put("/:id", authorize("CONTABILIDAD_PERIODO_MODIFICAR"), controller.update);
router.patch("/:id/cerrar", authorize("CONTABILIDAD_PERIODO_CERRAR"), controller.cerrar);

module.exports = router;

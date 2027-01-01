const express = require("express");
const controller = require("../controllers/centroCosto.controller");
const autenticar = require("../../../../middlewares/autenticacion");
const authorize = require("../../../../middlewares/autorizacion");
const router = express.Router();

router.use(autenticar);

router.get("/", authorize("CONTABILIDAD_CENTRO_COSTO_CONSULTAR"), controller.getAll);
router.get("/:id", authorize("CONTABILIDAD_CENTRO_COSTO_CONSULTAR"), controller.getById);
router.post("/", authorize("CONTABILIDAD_CENTRO_COSTO_ADMINISTRAR"), controller.create);
router.put("/:id", authorize("CONTABILIDAD_CENTRO_COSTO_ADMINISTRAR"), controller.update);
router.patch("/:id/estado", authorize("CONTABILIDAD_CENTRO_COSTO_ADMINISTRAR"), controller.setActivo);
module.exports = router;

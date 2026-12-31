const express = require("express");
const controller = require("../controllers/motorContable.controller");
const autorizar = require("../../../../middlewares/autorizacion");
const router = express.Router();
router.post("/generar", autorizar("CONTABILIDAD_ASIENTO_CREAR"), controller.generar);
module.exports = router;

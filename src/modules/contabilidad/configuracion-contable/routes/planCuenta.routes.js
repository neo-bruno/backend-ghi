const express = require("express");
const controller = require("../controllers/planCuenta.controller");

const autenticar = require("../../../../middlewares/autenticacion");
const autorizar = require("../../../../middlewares/autorizacion");

const router = express.Router();

// Primero autenticar el token.
// Después comprobar el permiso.
router.get("/", autenticar, autorizar("CONTABILIDAD_PLAN_CUENTA_CONSULTAR"), controller.getAll,);

router.get("/arbol", autenticar, autorizar("CONTABILIDAD_PLAN_CUENTA_CONSULTAR"), controller.getTree,);

router.get("/:id", autenticar, autorizar("CONTABILIDAD_PLAN_CUENTA_CONSULTAR"), controller.getById,);

router.post("/", autenticar, autorizar("CONTABILIDAD_PLAN_CUENTA_CREAR"), controller.create,);

router.put("/:id", autenticar, autorizar("CONTABILIDAD_PLAN_CUENTA_MODIFICAR"), controller.update,);

router.patch("/:id/estado", autenticar, autorizar("CONTABILIDAD_PLAN_CUENTA_CAMBIAR_ESTADO"), controller.setActivo,);

module.exports = router;

const express = require("express");

const router = express.Router();

const autenticar = require("../../middlewares/autenticacion");
const autorizar = require("../../middlewares/autorizacion");

const usuariosController = require("./usuarios.controller");

// =====================================================
// CONSULTAR USUARIOS
// =====================================================
router.get("/", autenticar, autorizar("USUARIO_CONSULTAR"), usuariosController.listarUsuarios);

// =====================================================
// REGISTRAR USUARIO
// =====================================================
router.post("/", autenticar, autorizar("USUARIO_CREAR"), usuariosController.registrarUsuario);

// =====================================================
// EDITAR USUARIO
// =====================================================
router.put("/:usuarioId", autenticar, autorizar("USUARIO_EDITAR"), usuariosController.editarUsuario);

// =====================================================
// ACTIVAR / DESACTIVAR USUARIO
// =====================================================
router.patch("/:usuarioId/estado", autenticar, autorizar("USUARIO_GESTIONAR_ESTADO"), usuariosController.cambiarEstadoUsuario);

// =====================================================
// ASIGNAR ROLES
// =====================================================
router.post("/:usuarioId/roles", autenticar, autorizar("USUARIO_ASIGNAR_ROL"), usuariosController.asignarRoles);

// =====================================================
// RETIRAR ROL
// =====================================================
router.delete("/:usuarioId/roles/:rolId", autenticar, autorizar("USUARIO_QUITAR_ROL"), usuariosController.retirarRol);

module.exports = router;

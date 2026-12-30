// ============================================================
// ROUTES: MÓDULO CAJA
// GHI - Gestión Hotelera Itzel
// ============================================================

const express = require("express");
const router = express.Router();

const cajaController = require("./caja.controller");

const autenticar = require("../../../middlewares/autenticacion");
const autorizar = require("../../../middlewares/autorizacion");

// ============================================================
// AUTENTICACIÓN
// ============================================================

router.use(autenticar);

// ============================================================
// CONFIGURACIÓN DE CUENTA QR
// ============================================================

// Consultar configuración y cuentas bancarias disponibles.
router.get(
	"/configuracion-qr",
	autorizar("CONTABILIDAD_CAJA_GESTIONAR"),
	cajaController.consultarConfiguracionQr,
);

// Configurar o cambiar la cuenta bancaria QR.
router.put(
	"/configuracion-qr",
	autorizar("CONTABILIDAD_CAJA_GESTIONAR"),
	cajaController.actualizarConfiguracionQr,
);

// ============================================================
// CAJAS DISPONIBLES
// ============================================================

router.get(
	"/opciones",
	autorizar("CONTABILIDAD_CAJA_CONSULTAR"),
	cajaController.listarCajasDisponibles,
);

// ============================================================
// APERTURA DE CAJA
// ============================================================

router.post(
	"/abrir",
	autorizar("CONTABILIDAD_APERTURA_CAJA_ABRIR"),
	cajaController.abrirCaja,
);

// ============================================================
// CONSULTAR CAJA ACTUAL
// ============================================================

router.get(
	"/actual",
	autorizar("CONTABILIDAD_APERTURA_CAJA_CONSULTAR"),
	cajaController.consultarCajaActual,
);

// ============================================================
// CIERRE DE CAJA
// ============================================================

router.post(
	"/cerrar",
	autorizar("CONTABILIDAD_APERTURA_CAJA_CERRAR"),
	cajaController.cerrarCaja,
);

// ============================================================
// HISTORIAL DE APERTURAS Y CIERRES
// ============================================================

router.get(
	"/historial",
	autorizar("CONTABILIDAD_APERTURA_CAJA_CONSULTAR"),
	cajaController.listarHistorialAperturas,
);

// ============================================================
// EXPORTACIÓN
// ============================================================

module.exports = router;

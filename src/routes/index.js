const express = require("express");

const router = express.Router();

// Módulos
const autenticacionRoutes = require("../modules/autenticacion/autenticacion.routes");
const usuariosRoutes = require("../modules/usuarios/usuarios.routes");
const rolesRoutes = require("../modules/roles/roles.routes");
const recuperacionPasswordRoutes = require("../modules/recuperacion-password/recuperacion-password.routes");
const categoriaRoutes = require("../modules/recepcion/categoria/categoria.routes");
const nivelRoutes = require("../modules/recepcion/nivel/nivel.routes");
const capacidadRoutes = require("../modules/recepcion/capacidad/capacidad.routes");
const capacidadGrupoRoutes = require("../modules/recepcion/capacidad-grupo/capacidad-grupo.routes");
const grupoRoutes = require("../modules/recepcion/grupo/grupo.routes");
const tipoServicioRoutes = require("../modules/recepcion/tipo-servicio/tipo-servicio.routes");
const habitacionRoutes = require("../modules/recepcion/habitacion/habitacion.routes");
const camaRoutes = require("../modules/recepcion/cama/cama.routes");
const habitacionCamaRoutes = require("../modules/recepcion/habitacion-cama/habitacion-cama.routes");
const categoriaLenceriaRoutes = require("../modules/recepcion/categoria-lenceria/categoria-lenceria.routes");
const lenceriaRoutes = require("../modules/recepcion/lenceria/lenceria.routes");
const composicionCamaRoutes = require("../modules/recepcion/composicion-cama/composicion-cama.routes");
const configHabitacionLenceriaRoutes = require("../modules/recepcion/config-habitacion-lenceria/config-habitacion-lenceria.routes");
const tipoServicioHabitacionRoutes = require("../modules/recepcion/tipo-servicio-habitacion/tipo-servicio-habitacion.routes");
const habitacionGrupoRoutes = require("../modules/recepcion/habitacion-grupo/habitacion-grupo.routes");
const habitacionCamaLenceriaRoutes = require("../modules/recepcion/habitacion-cama-lenceria/habitacion-cama-lenceria.routes");

const reservasRoutes = require("../modules/reservas/reservas.routes");
const anticiposRoutes = require("../modules/reservas/anticipos/anticipos.routes");
const cajaRouter = require("../modules/contabilidad/caja/caja.routes");
const personaRoutes = require("../modules/comun/persona/persona.routes");
const metodoPagoRouter = require("../modules/reservas/metodo-pago/metodoPago.routes");

const cuentaBancariaRoutes = require("../modules/contabilidad/cuenta-bancaria/cuentaBancaria.routes");

const configuracionContableRoutes = require("../modules/contabilidad/configuracion-contable/routes");

// RUTAS
router.use("/autenticacion", autenticacionRoutes);
router.use("/usuarios", usuariosRoutes);
router.use("/roles", rolesRoutes);
// RUTAS DE RECEPCION
router.use("/recuperacion-password", recuperacionPasswordRoutes);
router.use("/recepcion/categorias", categoriaRoutes);
router.use("/recepcion/nivel", nivelRoutes);
router.use("/recepcion/capacidad", capacidadRoutes);
router.use("/recepcion/capacidad-grupo", capacidadGrupoRoutes);
router.use("/recepcion/grupo", grupoRoutes);
router.use("/recepcion/tipo-servicio", tipoServicioRoutes);
router.use("/recepcion/habitacion", habitacionRoutes);
router.use("/recepcion/cama", camaRoutes);
router.use("/recepcion/habitacion-cama", habitacionCamaRoutes);
router.use("/recepcion/categoria-lenceria", categoriaLenceriaRoutes);
router.use("/recepcion/lenceria", lenceriaRoutes);
router.use("/recepcion/composicion-cama", composicionCamaRoutes);
router.use(
	"/recepcion/config-habitacion-lenceria",
	configHabitacionLenceriaRoutes,
);
router.use("/recepcion/tipo-servicio-habitacion", tipoServicioHabitacionRoutes);
router.use("/recepcion/habitacion-grupo", habitacionGrupoRoutes);
router.use("/recepcion/habitacion-cama-lenceria", habitacionCamaLenceriaRoutes);
// RUTAS DE RESERVAS
router.use("/reservas/metodo-pago", metodoPagoRouter);
router.use("/reservas", reservasRoutes);
router.use("/reservas/anticipos", anticiposRoutes);
// RUTAS DE CONTABILIDAD
router.use("/contabilidad/caja", cajaRouter);
router.use("/contabilidad/cuenta-bancaria", cuentaBancariaRoutes);
// RUTAS DE COMUN
router.use("/comun/persona", personaRoutes);

router.use("/contabilidad/configuracion-contable", configuracionContableRoutes);

module.exports = router;

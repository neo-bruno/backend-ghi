const express = require("express");
const cors = require("cors");
const helmet = require("helmet");
const morgan = require("morgan");
const manejarErrores = require("./middlewares/errores");
const routes = require("./routes");

const environment = require("./config/environment");

const path = require("path");
const { rutaImagenesHabitaciones } = require("./config/almacenamiento");

const app = express();

// ==========================================
// 1. CONFIGURACIÓN GENERAL
// ==========================================

app.disable("x-powered-by");

// ==========================================
// 2. SEGURIDAD HTTP
// ==========================================

app.use(helmet());

// ==========================================
// 3. CONFIGURACIÓN CORS
// ==========================================

app.use(
	cors({
		origin: environment.frontendUrl,
		credentials: true,
		methods: ["GET", "POST", "PUT", "PATCH", "DELETE"],
		allowedHeaders: ["Content-Type", "Authorization", "X-CSRF-Token"],
	}),
);

// ==========================================
// 4. PARSERS
// ==========================================

app.use(
	express.json({
		limit: "2mb",
	}),
);

app.use(
	express.urlencoded({
		extended: true,
		limit: "2mb",
	}),
);

// ==========================================
// 5. ARCHIVOS ESTÁTICOS
// ==========================================

app.use(
	"/uploads/habitaciones",
	(req, res, next) => {
		res.setHeader("Cross-Origin-Resource-Policy", "cross-origin");

		next();
	},
	express.static(rutaImagenesHabitaciones, {
		dotfiles: "deny",
		index: false,
	}),
);

// ==========================================
// 5. REGISTRO DE SOLICITUDES
// ==========================================
if (environment.nodeEnv === "development") {
	app.use(morgan("dev"));
}

// ==========================================
// 6. RUTAS
// ==========================================
app.use("/api", routes);

// ==========================================
// 7. RUTA PRINCIPAL
// ==========================================
app.get("/", (req, res) => {
	res.status(200).json({
		success: true,
		message: "API de Gestión de Hoteles Itzel (GHI)",
		version: "1.0.0",
	});
});

// ==========================================
// 8. VERIFICACIÓN DEL SERVIDOR
// ==========================================
app.get("/api/health", (req, res) => {
	res.status(200).json({
		success: true,
		message: "Servidor GHI funcionando correctamente",
		environment: environment.nodeEnv,
	});
});

// ==========================================
// 9. RUTAS DE LOS MÓDULOS
// ==========================================

// Se registrarán progresivamente:
// Autenticación
// Usuarios
// Roles
// Permisos
// Recepción
// Limpieza
// Inventarios
// Planillas
// Contabilidad

// ==========================================
// 10. RUTA NO ENCONTRADA
// ==========================================
app.use((req, res) => {
	res.status(404).json({
		success: false,
		message: "La ruta solicitada no existe",
	});
});

// ==========================================
// 11. MANEJO CENTRALIZADO DE ERRORES
// ==========================================
app.use(manejarErrores);

module.exports = app;

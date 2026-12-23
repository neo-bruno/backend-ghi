require("dotenv").config();

const app = require("./app");
const environment = require("./config/environment");
const { verificarConexion, pool } = require("./config/database");

let server;

const iniciarServidor = async () => {
	try {
		// Verificar conexión con PostgreSQL
		const database = await verificarConexion();

		console.log("======================================");
		console.log(" GHI - GESTIÓN DE HOTELES ITZEL");
		console.log("======================================");
		console.log(`Base de datos: ${database.base_datos}`);
		console.log(`Usuario BD: ${database.usuario}`);
		console.log("PostgreSQL: CONECTADO");
		console.log("======================================");

		// Iniciar servidor HTTP
		server = app.listen(environment.port, environment.host, () => {
			console.log(
				`Servidor activo: http://${environment.host}:${environment.port}`,
			);

			console.log(`Entorno: ${environment.nodeEnv}`);
		});
	} catch (error) {
		console.error("No fue posible iniciar GHI:", error.message);

		await pool.end();
		process.exitCode = 1;
	}
};

// ==========================================
// CIERRE CONTROLADO
// ==========================================

const cerrarServidor = async (signal) => {
	console.log(`Señal recibida: ${signal}`);

	if (server) {
		server.close(async () => {
			console.log("Servidor HTTP cerrado.");

			await pool.end();

			console.log("Conexiones PostgreSQL cerradas.");
		});
	} else {
		await pool.end();
	}
};

process.on("SIGINT", () => cerrarServidor("SIGINT"));
process.on("SIGTERM", () => cerrarServidor("SIGTERM"));

iniciarServidor();

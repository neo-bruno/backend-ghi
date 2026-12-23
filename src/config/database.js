const { Pool } = require("pg");
const environment = require("./environment");

const pool = new Pool({
	...environment.database,

	application_name: "BACKEND-GHI",
});

// ==========================================
// EVENTOS DE CONEXIÓN
// ==========================================

pool.on("connect", () => {
	console.log("Nueva conexión establecida con PostgreSQL.");
});

pool.on("error", (error) => {
	console.error("Error inesperado en el pool de PostgreSQL:", error);
});

// ==========================================
// CONSULTA DE VERIFICACIÓN
// ==========================================

const verificarConexion = async () => {
	const client = await pool.connect();

	try {
		const resultado = await client.query(`
      SELECT
        current_database() AS base_datos,
        current_user AS usuario,
        version() AS version_postgresql
    `);

		return resultado.rows[0];
	} finally {
		client.release();
	}
};

module.exports = {
	pool,
	verificarConexion,
};

const requiredVariables = [
	"DB_HOST",
	"DB_PORT",
	"DB_NAME",
	"DB_USER",
	"DB_PASSWORD",
];

for (const variable of requiredVariables) {
	if (!process.env[variable]) {
		throw new Error(`Falta configurar la variable de entorno: ${variable}`);
	}
}

const environment = {
	nodeEnv: process.env.NODE_ENV || "development",
	host: process.env.HOST || "localhost",
	port: Number(process.env.PORT || 3000),

	frontendUrl: process.env.FRONTEND_URL,

	database: {
		host: process.env.DB_HOST,
		port: Number(process.env.DB_PORT),
		database: process.env.DB_NAME,
		user: process.env.DB_USER,
		password: process.env.DB_PASSWORD,

		max: Number(process.env.DB_POOL_MAX || 10),
		idleTimeoutMillis: Number(process.env.DB_IDLE_TIMEOUT || 30000),
		connectionTimeoutMillis: Number(process.env.DB_CONNECTION_TIMEOUT || 5000),
	},
};

module.exports = environment;

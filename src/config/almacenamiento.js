const fs = require("fs");
const path = require("path");

// ==========================================
// ALMACENAMIENTO LOCAL DE ARCHIVOS
// ==========================================

const rutaUploads = path.resolve(__dirname, "../../uploads");

const rutaImagenesHabitaciones = path.join(rutaUploads, "habitaciones");

// ==========================================
// CREACIÓN AUTOMÁTICA DE DIRECTORIOS
// ==========================================

fs.mkdirSync(rutaImagenesHabitaciones, {
	recursive: true,
});

module.exports = {
	rutaUploads,
	rutaImagenesHabitaciones,
};

const multer = require("multer");
const environment = require("../config/environment");

const manejarErrores = (err, req, res, next) => {
	console.error("Error en GHI:", err);

	let status = err.status || err.statusCode || 500;
	let mensaje = err.message || "Error interno del servidor";

	// ==========================================
	// ERRORES DE CARGA DE ARCHIVOS (MULTER)
	// ==========================================

	if (err instanceof multer.MulterError) {
		status = 400;

		switch (err.code) {
			case "LIMIT_FILE_SIZE":
				mensaje = "La imagen supera el tamaño máximo permitido de 5 MB.";
				break;

			case "LIMIT_FILE_COUNT":
				mensaje = "No puedes cargar más de 10 imágenes por solicitud.";
				break;

			case "LIMIT_UNEXPECTED_FILE":
				mensaje = "El campo de carga de imágenes no es válido.";
				break;

			default:
				mensaje = "No fue posible procesar las imágenes.";
				break;
		}
	}

	// ==========================================
	// VALIDACIÓN DEL FORMATO DE IMAGEN
	// ==========================================

	if (err.message === "Formato de imagen no permitido. Utiliza JPG, PNG o WEBP.") {
		status = 400;
		mensaje = err.message;
	}
	
	if (err.status === 400) {
		status = 400;
		mensaje = err.message;
	}

	res.status(status).json({
		success: false,
		message:
			environment.nodeEnv === "production" && status >= 500
				? "Error interno del servidor"
				: mensaje,
	});
};

module.exports = manejarErrores;

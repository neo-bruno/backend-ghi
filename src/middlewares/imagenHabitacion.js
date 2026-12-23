const multer = require("multer");
const path = require("path");
const crypto = require("crypto");
const fs = require("fs");
const fileType = require("file-type");

const { rutaImagenesHabitaciones } = require("../config/almacenamiento");

// ==========================================
// CONFIGURACIÓN DE ARCHIVOS PERMITIDOS
// ==========================================

const TIPOS_PERMITIDOS = ["image/jpeg", "image/png", "image/webp"];

const EXTENSIONES_PERMITIDAS = [".jpg", ".jpeg", ".png", ".webp"];

const TAMANO_MAXIMO = 5 * 1024 * 1024;

// ==========================================
// ALMACENAMIENTO
// ==========================================

const storage = multer.diskStorage({
	destination: (req, file, callback) => {
		const { habitacionId } = req.params;

		if (!/^\d+$/.test(habitacionId)) {
			const error = new Error("Identificador de habitación inválido.");
			error.status = 400;
			return callback(error);
		}

		const directorio = path.join(rutaImagenesHabitaciones, habitacionId);

		fs.mkdir(directorio, { recursive: true }, (error) => {
			if (error) {
				return callback(error);
			}

			callback(null, directorio);
		});
	},

	filename: (req, file, callback) => {
		const extension = path.extname(file.originalname).toLowerCase();

		const nombreArchivo = `${crypto.randomUUID()}${extension}`;

		callback(null, nombreArchivo);
	},
});

// ==========================================
// VALIDACIÓN INICIAL
// ==========================================

const fileFilter = (req, file, callback) => {
	const extension = path.extname(file.originalname).toLowerCase();

	const tipoValido = TIPOS_PERMITIDOS.includes(file.mimetype);
	const extensionValida = EXTENSIONES_PERMITIDAS.includes(extension);

	if (!tipoValido || !extensionValida) {
		const error = new Error(
			"Formato de imagen no permitido. Utiliza JPG, PNG o WEBP.",
		);
		error.status = 400;
		return callback(error, false);
	}

	callback(null, true);
};

// ==========================================
// PROCESAMIENTO MULTER
// ==========================================

const procesarImagenes = multer({
	storage,
	fileFilter,
	limits: {
		fileSize: TAMANO_MAXIMO,
		files: 10,
	},
}).array("imagenes", 10);

// ==========================================
// VALIDACIÓN DEL CONTENIDO REAL
// ==========================================

const validarContenidoImagen = async (archivo) => {
	const extension = path.extname(archivo.originalname).toLowerCase();

	const tipoDetectado = await fileType.fromFile(archivo.path);

	if (!tipoDetectado) {
		throw new Error("El archivo seleccionado no contiene una imagen válida.");
	}

	const tipoValido = TIPOS_PERMITIDOS.includes(tipoDetectado.mime);
	const extensionValida = EXTENSIONES_PERMITIDAS.includes(extension);

	if (!tipoValido || !extensionValida) {
		throw new Error(
			"El contenido de la imagen no coincide con su formato declarado.",
		);
	}

	if (archivo.mimetype !== tipoDetectado.mime) {
		throw new Error(
			"El tipo de contenido de la imagen no coincide con el archivo.",
		);
	}
};

// ==========================================
// LIMPIEZA DE ARCHIVOS
// ==========================================

const eliminarArchivos = async (archivos) => {
	await Promise.all(
		archivos.map(async (archivo) => {
			try {
				await fs.promises.unlink(archivo.path);
			} catch (error) {
				if (error.code !== "ENOENT") {
					throw error;
				}
			}
		}),
	);
};

// ==========================================
// MIDDLEWARE PRINCIPAL
// ==========================================

const cargarImagenesHabitacion = (req, res, next) => {
	procesarImagenes(req, res, async (error) => {
		if (error) {
			return next(error);
		}

		try {
			for (const archivo of req.files || []) {
				await validarContenidoImagen(archivo);
			}

			next();
		} catch (errorValidacion) {
			try {
				await eliminarArchivos(req.files || []);
			} catch (errorLimpieza) {
				console.error("Error al limpiar imágenes rechazadas:", errorLimpieza);
			}

			errorValidacion.status = 400;
			next(errorValidacion);
		}
	});
};

// ==========================================
// EXPORTACIÓN
// ==========================================

module.exports = cargarImagenesHabitacion;

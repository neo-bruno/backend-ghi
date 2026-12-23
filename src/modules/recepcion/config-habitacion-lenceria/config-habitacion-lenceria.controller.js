const {
	obtenerConfiguraciones,
	registrarConfiguracion,
	actualizarConfiguracion,
	retirarConfiguracion,
} = require("./config-habitacion-lenceria.service");

// GET: Listar configuraciones
const listar = async (req, res, next) => {
	try {
		const configuraciones = await obtenerConfiguraciones();

		return res.status(200).json({
			success: true,
			mensaje: "Configuraciones de lencería obtenidas correctamente.",
			data: configuraciones,
		});
	} catch (error) {
		next(error);
	}
};

// POST: Crear configuración
const crear = async (req, res, next) => {
	try {
		const configuracion = await registrarConfiguracion(req.body);

		return res.status(201).json({
			success: true,
			mensaje: "Configuración de lencería creada correctamente.",
			data: configuracion,
		});
	} catch (error) {
		next(error);
	}
};

// PUT: Editar configuración
const editar = async (req, res, next) => {
	try {
		const { id } = req.params;

		const configuracion = await actualizarConfiguracion(id, req.body);

		return res.status(200).json({
			success: true,
			mensaje: "Configuración de lencería actualizada correctamente.",
			data: configuracion,
		});
	} catch (error) {
		next(error);
	}
};

// DELETE: Eliminar configuración
const eliminar = async (req, res, next) => {
	try {
		const { id } = req.params;

		const resultado = await retirarConfiguracion(id);

		return res.status(200).json({
			success: true,
			mensaje: "Configuración de lencería eliminada correctamente.",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	listar,
	crear,
	editar,
	eliminar,
};

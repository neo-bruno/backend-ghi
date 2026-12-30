const anticiposService = require("./anticipos.service");

// ============================================================================
// ANTICIPOS - CONTROLLER
// ============================================================================

const registrarAnticipo = async (req, res) => {
	try {
		const usuarioId = req.usuario?.usuario_id;

		if (!usuarioId) {
			return res.status(401).json({
				success: false,
				message: "No se pudo identificar al usuario autenticado.",
			});
		}

		const resultado = await anticiposService.registrarAnticipo(
			req.body,
			usuarioId,
		);

		return res.status(201).json({
			success: true,
			message: "Anticipo registrado correctamente.",
			data: resultado,
		});
	} catch (error) {
		console.error("Error al registrar anticipo:", error);

		const statusCode = error.statusCode || 500;

		return res.status(statusCode).json({
			success: false,
			message:
				statusCode < 500
					? error.message
					: "Ocurrió un error al registrar el anticipo.",
		});
	}
};

module.exports = {
	registrarAnticipo,
};

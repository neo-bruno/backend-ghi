const service = require("./recuperacion-password.service");

// Solicitar recuperación de contraseña.
const solicitarRecuperacion = async (req, res, next) => {
	try {
		const { correo } = req.body;

		if (!correo || typeof correo !== "string" || !correo.trim()) {
			return res.status(400).json({
				success: false,
				message: "Debes proporcionar un correo electrónico válido.",
			});
		}

		await service.solicitarRecuperacion(correo.trim());

		// La respuesta no revela si el correo existe.
		return res.status(200).json({
			success: true,
			message:
				"Si el correo está registrado, recibirás instrucciones para recuperar tu contraseña.",
		});
	} catch (error) {
		next(error);
	}
};

// Restablecer contraseña.
const restablecerPassword = async (req, res, next) => {
	try {
		const { token, nuevaPassword } = req.body;

		if (
			typeof token !== "string" ||
			!token.trim() ||
			typeof nuevaPassword !== "string" ||
			!nuevaPassword
		) {
			return res.status(400).json({
				success: false,
				message: "Debes proporcionar el token y la nueva contraseña.",
			});
		}

		const resultado = await service.restablecerPassword(
			token.trim(),
			nuevaPassword,
		);

		if (!resultado) {
			return res.status(400).json({
				success: false,
				message:
					"El enlace de recuperación no es válido, ha expirado o ya fue utilizado.",
			});
		}

		return res.status(200).json({
			success: true,
			message:
				"Tu contraseña fue restablecida correctamente. Inicia sesión nuevamente.",
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	solicitarRecuperacion,
	restablecerPassword,
};

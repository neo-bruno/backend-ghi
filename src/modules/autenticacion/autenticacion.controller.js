const autenticacionService = require("./autenticacion.service");

const iniciarSesion = async (req, res, next) => {
	try {
		const { username, password } = req.body;

		const resultado = await autenticacionService.iniciarSesion({
			username,
			password,
			dispositivo: req.headers["user-agent"] || null,
		});

		return res.status(200).json({
			success: true,
			message: "Inicio de sesión exitoso",
			data: resultado,
		});
	} catch (error) {
		next(error);
	}
};

module.exports = {
	iniciarSesion,
};

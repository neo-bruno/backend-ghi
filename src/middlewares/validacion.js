const validar = (reglas) => {
	return (req, res, next) => {
		const errores = [];

		for (const regla of reglas) {
			const valor = req.body[regla.campo];

			if (regla.requerido && (valor === undefined || valor === null || valor === "")) {
				errores.push({
					campo: regla.campo,
					mensaje: regla.mensaje || `El campo ${regla.campo} es obligatorio`,
				});
				continue;
			}

			if (valor !== undefined && valor !== null && regla.tipo && typeof valor !== regla.tipo) {
				errores.push({
					campo: regla.campo,
					mensaje: `El campo ${regla.campo} debe ser de tipo ${regla.tipo}`,
				});
			}

			if (typeof valor === "string" && regla.minimo && valor.length < regla.minimo) {
				errores.push({
					campo: regla.campo,
					mensaje: `El campo ${regla.campo} debe tener al menos ${regla.minimo} caracteres`,
				});
			}
		}

		if (errores.length > 0) {
			return res.status(400).json({
				success: false,
				message: "Error de validación",
				errores,
			});
		}

		next();
	};
};

module.exports = validar;
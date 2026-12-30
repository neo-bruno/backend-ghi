const service = require("./persona.service");

async function buscarPersonas(req, res) {
	try {
		const data = await service.buscarPersonas({
			nombres: req.query.nombres,
			apellidos: req.query.apellidos,
			numero_documento: req.query.numero_documento,
			telefono: req.query.telefono,
			limite: 10,
		});

		return res.status(200).json({
			success: true,
			message: "Personas consultadas correctamente.",
			data,
		});
	} catch (error) {
		console.error("Error al buscar personas:", error);

		return res.status(500).json({
			success: false,
			message: "Error al consultar las personas.",
		});
	}
}

async function buscarPersonaPorId(req, res) {
	try {
		const data = await service.buscarPersonaPorId(Number(req.params.personaId));

		return res.status(200).json({
			success: true,
			message: "Persona consultada correctamente.",
			data,
		});
	} catch (error) {
		return res.status(404).json({
			success: false,
			message: error.message,
		});
	}
}

async function registrarPersona(req, res) {
	try {
		const data = await service.registrarPersona(req.body);

		return res.status(201).json({
			success: true,
			message: "Persona registrada correctamente.",
			data,
		});
	} catch (error) {
		console.error("Error al registrar persona:", error);

		if (error.code === "23505") {
			return res.status(409).json({
				success: false,
				message: "Ya existe una persona con ese tipo y número de documento.",
			});
		}

		if (error.message === "El nombre de la persona es obligatorio.") {
			return res.status(400).json({
				success: false,
				message: error.message,
			});
		}

		return res.status(500).json({
			success: false,
			message: "Error al registrar la persona.",
		});
	}
}

module.exports = {
	buscarPersonas,
	buscarPersonaPorId,
	registrarPersona,
};

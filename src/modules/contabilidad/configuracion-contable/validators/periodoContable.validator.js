const Joi = require("joi");

const esquemaPeriodoContable = Joi.object({
	nombre: Joi.string().trim().min(1).max(50).required(),

	anio: Joi.number().integer().min(2000).max(9999).required(),

	mes: Joi.number().integer().min(1).max(12).required(),

	fecha_inicio: Joi.date().iso().raw().required(), // raw(): conserva "YYYY-MM-DD" (evita corrimiento por zona horaria)

	fecha_fin: Joi.date().iso().greater(Joi.ref("fecha_inicio")).raw().required(),
}).unknown(false);

const validarCreacion = (datos) => {
	const { error, value } = esquemaPeriodoContable.validate(datos, {
		abortEarly: false,
		convert: true,
	});

	if (error) {
		const err = new Error(
			error.details.map((detalle) => detalle.message).join("; "),
		);

		err.statusCode = 400;
		err.details = error.details;

		throw err;
	}

	return value;
};

const validarActualizacion = (datos) => {
	const { error, value } = esquemaPeriodoContable.validate(datos, {
		abortEarly: false,
		convert: true,
	});

	if (error) {
		const err = new Error(
			error.details.map((detalle) => detalle.message).join("; "),
		);

		err.statusCode = 400;
		err.details = error.details;

		throw err;
	}

	return value;
};

module.exports = {
	validarCreacion,
	validarActualizacion,
};

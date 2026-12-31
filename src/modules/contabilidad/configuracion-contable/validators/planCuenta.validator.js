const Joi = require("joi");

const esquemaPlanCuenta = Joi.object({
	cuenta_padre_id: Joi.number().integer().positive().allow(null).default(null),

	codigo: Joi.string().trim().min(1).max(20).required(),

	nombre: Joi.string().trim().min(1).max(120).required(),

	tipo_cuenta: Joi.string()
		.valid("ACTIVO", "PASIVO", "PATRIMONIO", "INGRESO", "GASTO")
		.required(),

	naturaleza: Joi.string().valid("DEUDORA", "ACREEDORA").required(),

	nivel: Joi.number().integer().min(1).required(),

	acepta_movimientos: Joi.boolean().default(false),

	requiere_centro_costo: Joi.boolean().default(false),

	descripcion: Joi.string().allow(null, "").default(null),

	activo: Joi.boolean().default(true),
}).unknown(false);

const validar = (datos) => {
	const { error, value } = esquemaPlanCuenta.validate(datos, {
		abortEarly: false,
		convert: true,
	});

	if (error) {
		const errores = error.details.map((detalle) => detalle.message);

		const err = new Error("Los datos de la cuenta no son válidos.");
		err.statusCode = 400;
		err.details = errores;

		throw err;
	}

	return value;
};

const validarCreacion = (datos) => validar(datos);

const validarActualizacion = (datos) => validar(datos);

module.exports = {
	validarCreacion,
	validarActualizacion,
};

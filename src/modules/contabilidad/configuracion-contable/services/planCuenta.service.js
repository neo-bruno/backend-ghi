const repository = require("../repositories/planCuenta.repository");
const validator = require("../validators/planCuenta.validator");

const crearError = (mensaje, statusCode = 400) => {
	const error = new Error(mensaje);
	error.statusCode = statusCode;
	return error;
};

// Validaciones de reglas de negocio.
const validarReglasJerarquia = async (datos, cuentaId = null) => {
	const {
		cuenta_padre_id,
		tipo_cuenta,
		naturaleza,
		nivel,
		acepta_movimientos,
	} = datos;

	// Validar cuenta padre.
	if (cuenta_padre_id !== null) {
		const padre = await repository.getById(cuenta_padre_id);

		if (!padre) {
			throw crearError("La cuenta padre no existe.", 404);
		}

		if (!padre.activo) {
			throw crearError("La cuenta padre está inactiva.");
		}

		if (padre.acepta_movimientos) {
			throw crearError("La cuenta padre no puede aceptar movimientos.");
		}

		if (Number(nivel) !== Number(padre.nivel) + 1) {
			throw crearError(
				"El nivel debe ser exactamente uno superior al de la cuenta padre.",
			);
		}

		if (tipo_cuenta !== padre.tipo_cuenta) {
			throw crearError(
				"La cuenta hija debe conservar el tipo de su cuenta padre.",
			);
		}

		if (naturaleza !== padre.naturaleza) {
			throw crearError(
				"La cuenta hija debe conservar la naturaleza de su cuenta padre.",
			);
		}

		// Evitar ciclos en la jerarquía.
		let padreActual = padre;

		while (padreActual) {
			if (
				cuentaId !== null &&
				Number(padreActual.cuenta_id) === Number(cuentaId)
			) {
				throw crearError(
					"La modificación produciría un ciclo en la jerarquía.",
				);
			}

			if (!padreActual.cuenta_padre_id) {
				break;
			}

			padreActual = await repository.getById(padreActual.cuenta_padre_id);
		}
	} else if (Number(nivel) !== 1) {
		throw crearError("Una cuenta principal debe tener nivel 1.");
	}

	// Una cuenta con hijas no puede aceptar movimientos.
	if (acepta_movimientos) {
		const hijas = cuentaId ? await repository.getChildren(cuentaId) : [];

		if (hijas.length > 0) {
			throw crearError(
				"Una cuenta con cuentas hijas no puede aceptar movimientos.",
			);
		}
	}

	// Comprobar coherencia de las cuentas hijas.
	if (cuentaId !== null) {
		const hijas = await repository.getChildren(cuentaId);

		for (const hija of hijas) {
			const cuentaHija = await repository.getById(hija.cuenta_id);

			if (
				cuentaHija &&
				(cuentaHija.tipo_cuenta !== tipo_cuenta ||
					cuentaHija.naturaleza !== naturaleza ||
					Number(cuentaHija.nivel) !== Number(nivel) + 1)
			) {
				throw crearError(
					"La modificación es incompatible con las cuentas hijas existentes.",
				);
			}
		}
	}
};

// Consultar todas las cuentas.
const getAll = async (filtros = {}) => {
	return repository.getAll(filtros);
};

// Consultar cuenta por ID.
const getById = async (cuentaId) => {
	const cuenta = await repository.getById(cuentaId);

	if (!cuenta) {
		throw crearError("La cuenta contable no existe.", 404);
	}

	return cuenta;
};

// Consultar jerarquía de cuentas.
const getTree = async () => {
	const cuentas = await repository.getAll({
		activo: true,
	});

	const mapa = new Map();

	cuentas.forEach((cuenta) => {
		mapa.set(Number(cuenta.cuenta_id), {
			...cuenta,
			hijos: [],
		});
	});

	const raices = [];

	mapa.forEach((cuenta) => {
		if (cuenta.cuenta_padre_id) {
			const padre = mapa.get(Number(cuenta.cuenta_padre_id));

			if (padre) {
				padre.hijos.push(cuenta);
			}
		} else {
			raices.push(cuenta);
		}
	});

	return raices;
};

// Registrar cuenta.
const create = async (datos) => {
	const cuenta = validator.validarCreacion(datos);

	const existente = await repository.getByCodigo(cuenta.codigo);

	if (existente) {
		throw crearError("Ya existe una cuenta con ese código.", 409);
	}

	await validarReglasJerarquia(cuenta);

	return repository.create(cuenta);
};

// Modificar cuenta.
const update = async (cuentaId, datos) => {
	await getById(cuentaId);

	const cuenta = validator.validarActualizacion(datos);

	const existente = await repository.getByCodigo(cuenta.codigo);

	if (existente && Number(existente.cuenta_id) !== Number(cuentaId)) {
		throw crearError("Ya existe una cuenta con ese código.", 409);
	}

	await validarReglasJerarquia(cuenta, cuentaId);

	return repository.update(cuentaId, cuenta);
};

// Activar o desactivar cuenta.
const setActivo = async (cuentaId, activo) => {
	await getById(cuentaId);

	if (typeof activo !== "boolean") {
		throw crearError("El estado debe ser verdadero o falso.");
	}

	if (!activo) {
		const hijas = await repository.getChildren(cuentaId);

		for (const hija of hijas) {
			const cuentaHija = await repository.getById(hija.cuenta_id);

			if (cuentaHija?.activo) {
				throw crearError(
					"No se puede desactivar una cuenta con cuentas hijas activas.",
				);
			}
		}
	}

	return repository.setActivo(cuentaId, activo);
};

module.exports = {
	getAll,
	getById,
	getTree,
	create,
	update,
	setActivo,
};

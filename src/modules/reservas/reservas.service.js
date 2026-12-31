const { pool } = require("../../config/database");
const repository = require("./reservas.repository");
const anticiposService = require("./anticipos/anticipos.service");

const crearError = (mensaje, status = 400) => {
	const error = new Error(mensaje);
	error.status = status;
	error.statusCode = status;
	return error;
};

// VALIDAR FECHA
const validarFecha = (valor, campo) => {
	if (typeof valor !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(valor)) {
		throw crearError(`${campo} debe tener el formato YYYY-MM-DD.`);
	}

	const fecha = new Date(`${valor}T00:00:00.000Z`);

	if (
		Number.isNaN(fecha.getTime()) ||
		fecha.toISOString().slice(0, 10) !== valor
	) {
		throw crearError(`${campo} no es una fecha válida.`);
	}

	return valor;
};

// VALIDAR HORA
const validarHora = (valor, campo) => {
	if (
		typeof valor !== "string" ||
		!/^([01]\d|2[0-3]):[0-5]\d(:[0-5]\d)?$/.test(valor)
	) {
		throw crearError(`${campo} debe tener el formato HH:mm o HH:mm:ss.`);
	}

	return valor.length === 5 ? `${valor}:00` : valor;
};

// VALIDAR PERIODO
const validarPeriodo = (datos) => {
	const fechaInicial = validarFecha(datos.fecha_inicial, "fecha_inicial");
	const horaInicial = validarHora(datos.hora_inicial, "hora_inicial");
	const fechaFinal = validarFecha(datos.fecha_final, "fecha_final");
	const horaFinal = validarHora(datos.hora_final, "hora_final");

	const inicio = Date.parse(`${fechaInicial}T${horaInicial}Z`);
	const fin = Date.parse(`${fechaFinal}T${horaFinal}Z`);

	if (fin <= inicio) {
		throw crearError(
			"La fecha y hora final deben ser posteriores a la fecha y hora inicial.",
		);
	}

	return {
		fecha_inicial: fechaInicial,
		hora_inicial: horaInicial,
		fecha_final: fechaFinal,
		hora_final: horaFinal,
	};
};

// VALIDAR ENTEROS
const validarEntero = (valor, campo, minimo = 0) => {
	const numero = Number(valor);

	if (!Number.isInteger(numero) || numero < minimo) {
		throw crearError(
			`${campo} debe ser un número entero mayor o igual a ${minimo}.`,
		);
	}

	return numero;
};

// VALIDAR PERSONAS
const validarPersonas = (personas) => {
	if (!Array.isArray(personas) || personas.length === 0) {
		throw crearError("Debe registrar al menos un titular.");
	}

	const titulares = personas.filter((persona) => persona.es_titular === true);

	if (titulares.length !== 1) {
		throw crearError("La reserva debe tener exactamente un titular.");
	}

	return personas.map((persona, index) => {
		if (!persona || typeof persona !== "object") {
			throw crearError(`Los datos de la persona ${index + 1} no son válidos.`);
		}

		if (persona.persona_id !== undefined && persona.persona_id !== null) {
			return {
				persona_id: validarEntero(
					persona.persona_id,
					`personas[${index}].persona_id`,
					1,
				),
				es_titular: persona.es_titular === true,
				observaciones: persona.observaciones || null,
			};
		}

		if (typeof persona.nombres !== "string" || !persona.nombres.trim()) {
			throw crearError(`La persona ${index + 1} debe tener nombres.`);
		}

		return {
			persona_id: null,
			datos: {
				nombres: persona.nombres.trim(),
				apellidos: persona.apellidos?.trim() || null,
				tipo_documento: persona.tipo_documento || "CARNET_IDENTIDAD",
				numero_documento: persona.numero_documento?.trim() || null,
				expedicion: persona.expedicion || null,
				fecha_nacimiento: persona.fecha_nacimiento || null,
				telefono: persona.telefono || null,
				email: persona.email || null,
				direccion: persona.direccion || null,
				es_titular: persona.es_titular === true,
			},
			es_titular: persona.es_titular === true,
			observaciones: persona.observaciones || null,
		};
	});
};

// NORMALIZAR FILTROS DE TEXTO
const normalizarFiltroTexto = (valor, campo) => {
	if (valor === undefined || valor === null || valor === "") {
		return null;
	}

	if (typeof valor !== "string") {
		throw crearError(`${campo} debe ser un texto válido.`);
	}

	const texto = valor.trim();

	return texto || null;
};

// CONSULTAR DISPONIBILIDAD
const consultarDisponibilidad = async (datos) => {
	const periodo = validarPeriodo(datos);
	const client = await pool.connect();

	try {
		return await repository.consultarDisponibilidad(client, periodo);
	} finally {
		client.release();
	}
};

// REGISTRAR RESERVA
const registrarReserva = async (datos, usuarioId) => {
	const habitacionId = validarEntero(datos.habitacion_id, "habitacion_id", 1);

	const periodo = validarPeriodo(datos);

	const cantidadAdultos = validarEntero(
		datos.cantidad_adultos ?? 1,
		"cantidad_adultos",
		1,
	);

	const cantidadNinos = validarEntero(
		datos.cantidad_ninos ?? 0,
		"cantidad_ninos",
		0,
	);

	const personas = validarPersonas(datos.personas);

	const tipo = datos.tipo || "NORMAL";
	const origen = datos.origen || "RECEPCION";

	if (!["NORMAL", "DELEGACION", "ESPECIAL"].includes(tipo)) {
		throw crearError("El tipo de reserva no es válido.");
	}

	if (!["RECEPCION", "SITIO_WEB"].includes(origen)) {
		throw crearError("El origen de la reserva no es válido.");
	}

	const precioNoche =
		datos.precio_noche === undefined || datos.precio_noche === null
			? null
			: Number(datos.precio_noche);

	if (
		precioNoche !== null &&
		(!Number.isFinite(precioNoche) || precioNoche < 0)
	) {
		throw crearError("El precio por noche no es válido.");
	}

	const anticipoDatos = datos.anticipo ?? null;
	const realizaAnticipo =
		Boolean(anticipoDatos) && anticipoDatos.realiza_anticipo !== false;

	if (realizaAnticipo) {
		if (typeof anticipoDatos !== "object" || Array.isArray(anticipoDatos)) {
			throw crearError("Los datos del anticipo no son válidos.");
		}
		const importeAnticipo = Number(anticipoDatos.importe);
		if (!Number.isFinite(importeAnticipo) || importeAnticipo <= 0) {
			throw crearError("El importe del anticipo debe ser mayor que cero.");
		}
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const resultado = await repository.registrarReserva(client, {
			habitacion_id: habitacionId,
			usuario_id: validarEntero(usuarioId, "usuario_id", 1),
			...periodo,
			cantidad_adultos: cantidadAdultos,
			cantidad_ninos: cantidadNinos,
			observaciones: datos.observaciones?.trim() || null,
			tipo,
			origen,
			precio_noche: precioNoche,
			personas,
		});

		let resultadoAnticipo = null;
		if (realizaAnticipo) {
			if (Number(anticipoDatos.importe) > Number(resultado.importe_hospedaje)) {
				throw crearError(
					"El anticipo no puede superar el importe total del hospedaje.",
				);
			}

			resultadoAnticipo = await anticiposService.registrarAnticipo(
				{
					reserva_id: resultado.reserva_id,
					metodo_pago_id: anticipoDatos.metodo_pago_id,
					importe: anticipoDatos.importe,
					referencia: anticipoDatos.referencia ?? null,
					comprobante_url: anticipoDatos.comprobante_url ?? null,
					observaciones: anticipoDatos.observaciones ?? null,
				},
				validarEntero(usuarioId, "usuario_id", 1),
				client,
			);
		}

		await client.query("COMMIT");

		return { ...resultado, anticipo: resultadoAnticipo };
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

// VALIDAR FILTROS DEL LISTADO
const validarFiltrosReservas = (datos = {}) => {
	const busqueda = normalizarFiltroTexto(datos.busqueda, "busqueda");
	const estado = normalizarFiltroTexto(datos.estado, "estado");
	const tipo = normalizarFiltroTexto(datos.tipo, "tipo");

	if (
		estado !== null &&
		!["PENDIENTE", "CONFIRMADA", "LLEGO", "NO_LLEGO", "CANCELADA"].includes(
			estado,
		)
	) {
		throw crearError("El estado de reserva no es válido.");
	}

	if (tipo !== null && !["NORMAL", "DELEGACION", "ESPECIAL"].includes(tipo)) {
		throw crearError("El tipo de reserva no es válido.");
	}

	const fechaDesde =
		datos.fecha_desde === undefined ||
		datos.fecha_desde === null ||
		datos.fecha_desde === ""
			? null
			: validarFecha(datos.fecha_desde, "fecha_desde");

	const fechaHasta =
		datos.fecha_hasta === undefined ||
		datos.fecha_hasta === null ||
		datos.fecha_hasta === ""
			? null
			: validarFecha(datos.fecha_hasta, "fecha_hasta");

	if (fechaDesde && fechaHasta && fechaDesde > fechaHasta) {
		throw crearError("fecha_desde no puede ser posterior a fecha_hasta.");
	}

	const habitacionId =
		datos.habitacion_id === undefined ||
		datos.habitacion_id === null ||
		datos.habitacion_id === ""
			? null
			: validarEntero(datos.habitacion_id, "habitacion_id", 1);

	const limite =
		datos.limite === undefined || datos.limite === null
			? 20
			: validarEntero(datos.limite, "limite", 1);

	if (limite > 100) {
		throw crearError("El límite máximo de registros es 100.");
	}

	const desplazamiento =
		datos.desplazamiento === undefined || datos.desplazamiento === null
			? 0
			: validarEntero(datos.desplazamiento, "desplazamiento", 0);

	return {
		busqueda,
		estado,
		tipo,
		fecha_desde: fechaDesde,
		fecha_hasta: fechaHasta,
		habitacion_id: habitacionId,
		limite,
		desplazamiento,
	};
};

// LISTAR RESERVAS
const listarReservas = async (datos = {}) => {
	const filtros = validarFiltrosReservas(datos);
	const client = await pool.connect();

	try {
		return await repository.listarReservas(client, filtros);
	} finally {
		client.release();
	}
};

// OBTENER DETALLE DE UNA RESERVA
const obtenerReservaPorId = async (reservaId) => {
	const id = validarEntero(reservaId, "reservaId", 1);
	const client = await pool.connect();

	try {
		const reserva = await repository.obtenerReservaPorId(client, id);

		if (!reserva) {
			throw crearError("La reserva solicitada no existe.", 404);
		}

		return reserva;
	} finally {
		client.release();
	}
};

// MODIFICAR PERÍODO DE UNA RESERVA
const modificarPeriodoReserva = async (reservaId, datos) => {
	const id = validarEntero(reservaId, "reservaId", 1);
	const periodo = validarPeriodo(datos);

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const resultado = await repository.modificarPeriodoReserva(
			client,
			id,
			periodo,
		);

		await client.query("COMMIT");

		return resultado;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

// CONSULTAR HABITACIONES DISPONIBLES PARA CAMBIAR UNA RESERVA
const consultarHabitacionesDisponibles = async (reservaId) => {
	const id = validarEntero(reservaId, "reservaId", 1);

	const client = await pool.connect();

	try {
		const resultado = await repository.consultarHabitacionesDisponibles(
			client,
			id,
		);

		if (!resultado) {
			throw crearError("La reserva solicitada no existe.", 404);
		}

		return resultado;
	} finally {
		client.release();
	}
};

// CAMBIAR HABITACIÓN Y TARIFA DE UNA RESERVA
const cambiarHabitacion = async (reservaId, datos) => {
	const id = validarEntero(reservaId, "reservaId", 1);

	const habitacionId = validarEntero(datos.habitacion_id, "habitacion_id", 1);

	const precioNoche = Number(datos.precio_noche);

	if (
		datos.precio_noche === undefined ||
		datos.precio_noche === null ||
		datos.precio_noche === "" ||
		!Number.isFinite(precioNoche) ||
		precioNoche <= 0
	) {
		throw crearError("El precio por noche no es válido.");
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const resultado = await repository.cambiarHabitacion(
			client,
			id,
			habitacionId,
			precioNoche,
		);

		await client.query("COMMIT");

		return resultado;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

// CAMBIAR ESTADO DE UNA RESERVA
const cambiarEstadoReserva = async (reservaId, datos, usuarioId) => {
	const id = validarEntero(reservaId, "reservaId", 1);

	const usuario = validarEntero(usuarioId, "usuario_id", 1);

	const estadosPermitidos = [
		"PENDIENTE",
		"CONFIRMADA",
		"LLEGO",
		"NO_LLEGO",
		"CANCELADA",
	];

	if (!datos || typeof datos !== "object" || Array.isArray(datos)) {
		throw crearError("Los datos para cambiar el estado no son válidos.");
	}

	const estado = datos.estado?.trim().toUpperCase();

	if (
		typeof estado !== "string" ||
		!estadosPermitidos.includes(estado)
	) {
		throw crearError("El estado de la reserva no es válido.");
	}

	let observaciones = null;

	if (datos.observaciones !== undefined && datos.observaciones !== null) {
		if (typeof datos.observaciones !== "string") {
			throw crearError("Las observaciones deben ser un texto válido.");
		}

		observaciones = datos.observaciones.trim() || null;
	}

	const client = await pool.connect();

	try {
		await client.query("BEGIN");

		const resultado = await repository.cambiarEstadoReserva(client, id, {
			estado: estado,
			usuario_id: usuario,
			observaciones,
		});

		if (!resultado) {
			throw crearError("La reserva solicitada no existe.", 404);
		}

		await client.query("COMMIT");

		return resultado;
	} catch (error) {
		await client.query("ROLLBACK");
		throw error;
	} finally {
		client.release();
	}
};

module.exports = {
	consultarDisponibilidad,
	registrarReserva,
	listarReservas,
	obtenerReservaPorId,

	modificarPeriodoReserva,
	consultarHabitacionesDisponibles,
	cambiarHabitacion,
	cambiarEstadoReserva,
};

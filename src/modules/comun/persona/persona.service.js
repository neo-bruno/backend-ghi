const repository = require("./persona.repository");

async function buscarPersonas(filtros) {
	const tieneFiltro = [
		filtros.nombres,
		filtros.apellidos,
		filtros.numero_documento,
		filtros.telefono,
	].some((valor) => valor && String(valor).trim() !== "");

	if (!tieneFiltro) {
		return [];
	}

	return repository.buscarPersonas(filtros);
}

async function buscarPersonaPorId(personaId) {
	const persona = await repository.buscarPersonaPorId(personaId);

	if (!persona) {
		throw new Error("La persona solicitada no existe.");
	}

	return persona;
}

async function registrarPersona(datos) {
	if (!datos.nombres || !datos.nombres.trim()) {
		throw new Error("El nombre de la persona es obligatorio.");
	}

	return repository.registrarPersona({
		nombres: datos.nombres.trim(),
		apellidos: datos.apellidos?.trim() || null,
		tipo_documento: datos.tipo_documento || "CARNET_IDENTIDAD",
		numero_documento: datos.numero_documento?.trim() || null,
		telefono: datos.telefono?.trim() || null,
	});
}

module.exports = {
	buscarPersonas,
	buscarPersonaPorId,
	registrarPersona,
};

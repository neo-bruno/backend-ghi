const { pool } = require("../../../config/database");

// BUSCAR PERSONAS
async function buscarPersonas(filtros) {
	const {
		nombres,
		apellidos,
		numero_documento,
		telefono,
		limite = 10,
	} = filtros;

	const condiciones = ["p.estado = 'ACTIVO'"];
	const valores = [];
	let posicion = 1;

	if (nombres) {
		condiciones.push(`p.nombres ILIKE $${posicion}`);
		valores.push(`%${normalizarTexto(nombres)}%`);
		posicion++;
	}

	if (apellidos) {
		condiciones.push(`p.apellidos ILIKE $${posicion}`);
		valores.push(`%${normalizarTexto(apellidos)}%`);
		posicion++;
	}

	if (numero_documento) {
		condiciones.push(`p.numero_documento ILIKE $${posicion}`);
		valores.push(`%${numero_documento.trim()}%`);
		posicion++;
	}

	if (telefono) {
		condiciones.push(`p.telefono ILIKE $${posicion}`);
		valores.push(`%${telefono.trim()}%`);
		posicion++;
	}

	valores.push(limite);

	const consulta = `
    SELECT
      p.persona_id,
      p.nombres,
      p.apellidos,
      p.tipo_documento,
      p.numero_documento,
      p.expedicion,
      p.telefono,
      p.email,
      p.estado
    FROM comun.persona p
    WHERE ${condiciones.join(" AND ")}
    ORDER BY p.nombres ASC, p.apellidos ASC
    LIMIT $${posicion}
  `;

	const { rows } = await pool.query(consulta, valores);
	return rows;
}

function normalizarTexto(valor) {
	return String(valor || "")
		.normalize("NFD")
		.replace(/[\u0300-\u036f]/g, "")
		.toUpperCase()
		.trim();
}

// BUSCAR PERSONA POR ID
async function buscarPersonaPorId(personaId) {
	const consulta = `
    SELECT
      persona_id,
      nombres,
      apellidos,
      tipo_documento,
      numero_documento,
      expedicion,
      telefono,
      email,
      estado
    FROM comun.persona
    WHERE persona_id = $1
  `;

	const { rows } = await pool.query(consulta, [personaId]);
	return rows[0] || null;
}

// REGISTRAR PERSONA
async function registrarPersona(datos) {
	const consulta = `
    INSERT INTO comun.persona (
      nombres,
      apellidos,
      tipo_documento,
      numero_documento,
      telefono
    )
    VALUES ($1, $2, $3, $4, $5)
    RETURNING
      persona_id,
      nombres,
      apellidos,
      tipo_documento,
      numero_documento,
      telefono,
      estado
  `;

	const valores = [
		normalizarTexto(datos.nombres),
		normalizarTexto(datos.apellidos),
		datos.tipo_documento || "CARNET_IDENTIDAD",
		datos.numero_documento || null,
		datos.telefono || null,
	];

	const { rows } = await pool.query(consulta, valores);
	return rows[0];
}

module.exports = {
	buscarPersonas,
	buscarPersonaPorId,
	registrarPersona,
};

const listarCamas = async (client) => {
	const query = `
        SELECT
            cama_id,
            nombre,
            detalle,
            descripcion,
            icono,
            estado
        FROM recepcion.cama
        ORDER BY cama_id;
    `;

	const resultado = await client.query(query);
	return resultado.rows;
};

const buscarCamaPorId = async (client, camaId) => {
	const query = `
        SELECT
            cama_id,
            nombre,
            detalle,
            descripcion,
            icono,
            estado
        FROM recepcion.cama
        WHERE cama_id = $1;
    `;

	const resultado = await client.query(query, [camaId]);
	return resultado.rows[0] || null;
};

const crearCama = async (client, nombre, detalle, descripcion, icono) => {
	const query = `
        INSERT INTO recepcion.cama (
            nombre,
            detalle,
            descripcion,
            icono
        )
        VALUES ($1, $2, $3, $4)
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		nombre,
		detalle,
		descripcion,
		icono,
	]);

	return resultado.rows[0];
};

const editarCama = async (
	client,
	camaId,
	nombre,
	detalle,
	descripcion,
	icono,
) => {
	const query = `
        UPDATE recepcion.cama
        SET
            nombre = $2,
            detalle = $3,
            descripcion = $4,
            icono = $5
        WHERE cama_id = $1
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		camaId,
		nombre,
		detalle,
		descripcion,
		icono,
	]);

	return resultado.rows[0] || null;
};

const cambiarEstadoCama = async (client, camaId, estado) => {
	const query = `
        UPDATE recepcion.cama
        SET estado = $2
        WHERE cama_id = $1
        RETURNING *;
    `;

	const resultado = await client.query(query, [camaId, estado]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarCamas,
	buscarCamaPorId,
	crearCama,
	editarCama,
	cambiarEstadoCama,
};

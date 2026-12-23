const listarTiposServicio = async (client) => {
	const query = `
        SELECT
            tipo_servicio_id,
            nombre,
            descripcion,
            icono_servicio,
            estado
        FROM recepcion.tipo_servicio
        ORDER BY tipo_servicio_id;
    `;

	const resultado = await client.query(query);
	return resultado.rows;
};

const buscarTipoServicioPorId = async (client, tipoServicioId) => {
	const query = `
        SELECT
            tipo_servicio_id,
            nombre,
            descripcion,
            icono_servicio,
            estado
        FROM recepcion.tipo_servicio
        WHERE tipo_servicio_id = $1;
    `;

	const resultado = await client.query(query, [tipoServicioId]);
	return resultado.rows[0] || null;
};

const crearTipoServicio = async (
	client,
	nombre,
	descripcion,
	iconoServicio,
) => {
	const query = `
        INSERT INTO recepcion.tipo_servicio (
            nombre,
            descripcion,
            icono_servicio
        )
        VALUES ($1, $2, $3)
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		nombre,
		descripcion,
		iconoServicio,
	]);

	return resultado.rows[0];
};

const editarTipoServicio = async (
	client,
	tipoServicioId,
	nombre,
	descripcion,
	iconoServicio,
) => {
	const query = `
        UPDATE recepcion.tipo_servicio
        SET
            nombre = $2,
            descripcion = $3,
            icono_servicio = $4
        WHERE tipo_servicio_id = $1
        RETURNING *;
    `;

	const resultado = await client.query(query, [
		tipoServicioId,
		nombre,
		descripcion,
		iconoServicio,
	]);

	return resultado.rows[0] || null;
};

const cambiarEstadoTipoServicio = async (client, tipoServicioId, estado) => {
	const query = `
        UPDATE recepcion.tipo_servicio
        SET estado = $2
        WHERE tipo_servicio_id = $1
        RETURNING *;
    `;

	const resultado = await client.query(query, [tipoServicioId, estado]);

	return resultado.rows[0] || null;
};

module.exports = {
	listarTiposServicio,
	buscarTipoServicioPorId,
	crearTipoServicio,
	editarTipoServicio,
	cambiarEstadoTipoServicio,
};

const listarGrupos = async (client) => {
	const query = `
        SELECT
            g.grupo_id,
            g.nombre,
            COALESCE(capacidades.cantidad_total, 0) AS cantidad_total,
            COALESCE(capacidades.lista, '[]'::JSON) AS capacidades

        FROM recepcion.grupo g

        LEFT JOIN LATERAL (
            SELECT
                COALESCE(SUM(cg.cantidad), 0) AS cantidad_total,

                COALESCE(
                    json_agg(
                        json_build_object(
                            'capacidad_habitacion_id', cg.capacidad_habitacion_id,
                            'capacidad_id', cg.capacidad_id,
                            'cantidad', cg.cantidad,
                            'tipo', c.tipo,
                            'detalle', c.detalle,
                            'icono_capacidad', c.icono_capacidad
                        )
                        ORDER BY c.tipo
                    ),
                    '[]'::JSON
                ) AS lista

            FROM recepcion.capacidad_grupo cg

            INNER JOIN recepcion.capacidad c
                ON c.capacidad_id = cg.capacidad_id

            WHERE cg.grupo_id = g.grupo_id
              AND c.estado = 'ACTIVO'

        ) capacidades ON TRUE

        ORDER BY g.grupo_id;
    `;

	const resultado = await client.query(query);
	return resultado.rows;
};

// ============================================================
// BUSCAR GRUPO POR ID
// ============================================================

const buscarGrupoPorId = async (client, grupoId) => {
	const query = `
        SELECT
            grupo_id,
            nombre,
            cantidad_total
        FROM recepcion.grupo
        WHERE grupo_id = $1;
    `;

	const resultado = await client.query(query, [grupoId]);
	return resultado.rows[0] || null;
};

// ============================================================
// REGISTRAR GRUPO
// ============================================================

const crearGrupo = async (client, nombre, cantidadTotal) => {
	const query = `
        INSERT INTO recepcion.grupo (
            nombre,
            cantidad_total
        )
        VALUES ($1, $2)
        RETURNING
            grupo_id,
            nombre,
            cantidad_total;
    `;

	const resultado = await client.query(query, [nombre, cantidadTotal]);

	return resultado.rows[0];
};

// ============================================================
// EDITAR GRUPO
// ============================================================

const editarGrupo = async (client, grupoId, nombre, cantidadTotal) => {
	const query = `
        UPDATE recepcion.grupo
        SET
            nombre = $2,
            cantidad_total = $3
        WHERE grupo_id = $1
        RETURNING
            grupo_id,
            nombre,
            cantidad_total;
    `;

	const resultado = await client.query(query, [grupoId, nombre, cantidadTotal]);

	return resultado.rows[0] || null;
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	listarGrupos,
	buscarGrupoPorId,
	crearGrupo,
	editarGrupo,
};

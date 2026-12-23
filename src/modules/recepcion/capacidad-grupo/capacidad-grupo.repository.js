const { pool } = require("../../../config/database");

// ============================================================
// GHI - MÓDULO CAPACIDAD GRUPO
// CAPA: REPOSITORY
// ============================================================

// ============================================================
// LISTAR CAPACIDADES DE GRUPOS
// ============================================================

const listarCapacidadesGrupo = async (client = pool) => {
	const query = `
        SELECT
            cg.capacidad_habitacion_id,
            cg.capacidad_id,
            cg.grupo_id,
            cg.cantidad,

            c.tipo AS capacidad_tipo,
            c.detalle AS capacidad_detalle,
            c.icono_capacidad,
            c.estado AS capacidad_estado,

            g.nombre AS grupo_nombre,
            g.cantidad_total

        FROM recepcion.capacidad_grupo cg

        INNER JOIN recepcion.capacidad c
            ON c.capacidad_id = cg.capacidad_id

        INNER JOIN recepcion.grupo g
            ON g.grupo_id = cg.grupo_id

        ORDER BY
            g.grupo_id,
            cg.capacidad_habitacion_id;
    `;

	const resultado = await client.query(query);
	return resultado.rows;
};

// ============================================================
// BUSCAR CAPACIDAD DE GRUPO POR ID
// ============================================================

const buscarCapacidadGrupoPorId = async (client, capacidadHabitacionId) => {
	const query = `
        SELECT
            capacidad_habitacion_id,
            capacidad_id,
            grupo_id,
            cantidad
        FROM recepcion.capacidad_grupo
        WHERE capacidad_habitacion_id = $1;
    `;

	const resultado = await client.query(query, [capacidadHabitacionId]);

	return resultado.rows[0] || null;
};

// ============================================================
// BUSCAR CAPACIDAD ACTIVA
// ============================================================

const buscarCapacidadActivaPorId = async (client, capacidadId) => {
	const query = `
        SELECT
            capacidad_id,
            tipo,
            detalle,
            icono_capacidad
        FROM recepcion.capacidad
        WHERE capacidad_id = $1
          AND estado = 'ACTIVO';
    `;

	const resultado = await client.query(query, [capacidadId]);

	return resultado.rows[0] || null;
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
// BUSCAR RELACIÓN DUPLICADA
// ============================================================

const buscarCapacidadGrupoDuplicada = async (
	client,
	capacidadId,
	grupoId,
	capacidadHabitacionId = null,
) => {
	const query = `
        SELECT capacidad_habitacion_id
        FROM recepcion.capacidad_grupo
        WHERE capacidad_id = $1
          AND grupo_id = $2
          AND (
              $3::INTEGER IS NULL
              OR capacidad_habitacion_id <> $3
          );
    `;

	const resultado = await client.query(query, [
		capacidadId,
		grupoId,
		capacidadHabitacionId,
	]);

	return resultado.rows[0] || null;
};

// ============================================================
// REGISTRAR CAPACIDAD EN GRUPO
// ============================================================

const crearCapacidadGrupo = async (client, capacidadId, grupoId, cantidad) => {
	const query = `
        INSERT INTO recepcion.capacidad_grupo (
            capacidad_id,
            grupo_id,
            cantidad
        )
        VALUES ($1, $2, $3)
        RETURNING
            capacidad_habitacion_id,
            capacidad_id,
            grupo_id,
            cantidad;
    `;

	const resultado = await client.query(query, [capacidadId, grupoId, cantidad]);

	return resultado.rows[0];
};

// ============================================================
// ELIMINAR CAPACIDADES DE UN GRUPO
// Se utiliza al actualizar la configuración del grupo.
// ============================================================

const eliminarCapacidadesGrupo = async (client, grupoId) => {
	const query = `
        DELETE FROM recepcion.capacidad_grupo
        WHERE grupo_id = $1;
    `;

	await client.query(query, [grupoId]);
};

// ============================================================
// EDITAR UNA CAPACIDAD DE GRUPO
// Se conserva para las operaciones independientes del módulo.
// ============================================================

const editarCapacidadGrupo = async (
	client,
	capacidadHabitacionId,
	capacidadId,
	grupoId,
	cantidad,
) => {
	const query = `
        UPDATE recepcion.capacidad_grupo
        SET
            capacidad_id = $2,
            grupo_id = $3,
            cantidad = $4
        WHERE capacidad_habitacion_id = $1
        RETURNING
            capacidad_habitacion_id,
            capacidad_id,
            grupo_id,
            cantidad;
    `;

	const resultado = await client.query(query, [
		capacidadHabitacionId,
		capacidadId,
		grupoId,
		cantidad,
	]);

	return resultado.rows[0] || null;
};

// ============================================================
// EXPORTACIONES
// ============================================================

module.exports = {
	listarCapacidadesGrupo,
	buscarCapacidadGrupoPorId,
	buscarCapacidadActivaPorId,
	buscarGrupoPorId,
	buscarCapacidadGrupoDuplicada,
	crearCapacidadGrupo,
	eliminarCapacidadesGrupo,
	editarCapacidadGrupo,
};

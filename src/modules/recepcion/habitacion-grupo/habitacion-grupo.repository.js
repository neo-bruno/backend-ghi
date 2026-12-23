const { pool } = require("../../../config/database");

// =====================================================
// GHI - MÓDULO HABITACIÓN GRUPO
// Capa: repository
// =====================================================

// =====================================================
// LISTAR GRUPOS ASIGNADOS A HABITACIONES
// =====================================================

const listarHabitacionesGrupos = async (cliente = pool) => {
	const consulta = `
        SELECT
            hg.habitacion_grupo_id,
            hg.habitacion_id,
            h.numero AS habitacion_numero,
            h.nombre AS habitacion_nombre,

            hg.grupo_id,
            g.nombre AS grupo_nombre,
            g.cantidad_total,

            hg.prioridad

        FROM recepcion.habitacion_grupo hg

        INNER JOIN recepcion.habitacion h
            ON h.habitacion_id = hg.habitacion_id

        INNER JOIN recepcion.grupo g
            ON g.grupo_id = hg.grupo_id

        ORDER BY
            h.numero,
            hg.prioridad DESC,
            g.nombre;
    `;

	const resultado = await cliente.query(consulta);

	return resultado.rows;
};

// =====================================================
// BUSCAR ASIGNACIÓN POR ID
// =====================================================

const buscarHabitacionGrupoPorId = async (cliente, habitacionGrupoId) => {
	const consulta = `
        SELECT
            habitacion_grupo_id,
            habitacion_id,
            grupo_id,
            prioridad
        FROM recepcion.habitacion_grupo
        WHERE habitacion_grupo_id = $1;
    `;

	const resultado = await cliente.query(consulta, [habitacionGrupoId]);

	return resultado.rows[0] || null;
};

// =====================================================
// VERIFICAR EXISTENCIA DE HABITACIÓN
// =====================================================

const buscarHabitacionPorId = async (cliente, habitacionId) => {
	const consulta = `
        SELECT habitacion_id
        FROM recepcion.habitacion
        WHERE habitacion_id = $1;
    `;

	const resultado = await cliente.query(consulta, [habitacionId]);

	return resultado.rows[0] || null;
};

// =====================================================
// VERIFICAR EXISTENCIA DE GRUPO
// =====================================================

const buscarGrupoPorId = async (cliente, grupoId) => {
	const consulta = `
        SELECT
            grupo_id,
            nombre,
            cantidad_total
        FROM recepcion.grupo
        WHERE grupo_id = $1;
    `;

	const resultado = await cliente.query(consulta, [grupoId]);

	return resultado.rows[0] || null;
};

// =====================================================
// BUSCAR ASIGNACIÓN DUPLICADA
// =====================================================

const buscarAsignacionDuplicada = async (
	cliente,
	habitacionId,
	grupoId,
	habitacionGrupoId = null,
) => {
	const consulta = `
        SELECT habitacion_grupo_id
        FROM recepcion.habitacion_grupo
        WHERE habitacion_id = $1
          AND grupo_id = $2
          AND (
              $3::INTEGER IS NULL
              OR habitacion_grupo_id <> $3
          );
    `;

	const resultado = await cliente.query(consulta, [
		habitacionId,
		grupoId,
		habitacionGrupoId,
	]);

	return resultado.rows[0] || null;
};

// =====================================================
// REGISTRAR GRUPO EN HABITACIÓN
// =====================================================

const crearHabitacionGrupo = async (cliente, datos) => {
	const consulta = `
        INSERT INTO recepcion.habitacion_grupo (
            habitacion_id,
            grupo_id,
            prioridad
        )
        VALUES ($1, $2, $3)
        RETURNING
            habitacion_grupo_id,
            habitacion_id,
            grupo_id,
            prioridad;
    `;

	const resultado = await cliente.query(consulta, [
		datos.habitacion_id,
		datos.grupo_id,
		datos.prioridad,
	]);

	return resultado.rows[0];
};

// =====================================================
// EDITAR ASIGNACIÓN
// =====================================================

const editarHabitacionGrupo = async (cliente, habitacionGrupoId, datos) => {
	const consulta = `
        UPDATE recepcion.habitacion_grupo
        SET
            habitacion_id = $1,
            grupo_id = $2,
            prioridad = $3
        WHERE habitacion_grupo_id = $4
        RETURNING
            habitacion_grupo_id,
            habitacion_id,
            grupo_id,
            prioridad;
    `;

	const resultado = await cliente.query(consulta, [
		datos.habitacion_id,
		datos.grupo_id,
		datos.prioridad,
		habitacionGrupoId,
	]);

	return resultado.rows[0] || null;
};

// =====================================================
// ELIMINAR ASIGNACIÓN
// =====================================================

const eliminarHabitacionGrupo = async (cliente, habitacionGrupoId) => {
	const consulta = `
        DELETE FROM recepcion.habitacion_grupo
        WHERE habitacion_grupo_id = $1
        RETURNING habitacion_grupo_id;
    `;

	const resultado = await cliente.query(consulta, [habitacionGrupoId]);

	return resultado.rows[0] || null;
};

// =====================================================
// EXPORTACIONES
// =====================================================

module.exports = {
	listarHabitacionesGrupos,
	buscarHabitacionGrupoPorId,
	buscarHabitacionPorId,
	buscarGrupoPorId,
	buscarAsignacionDuplicada,
	crearHabitacionGrupo,
	editarHabitacionGrupo,
	eliminarHabitacionGrupo,
};

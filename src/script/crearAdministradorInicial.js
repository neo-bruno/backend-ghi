require("dotenv").config({
	path: require("path").resolve(__dirname, "../../.env"),
});

const bcrypt = require("bcrypt");
const { pool } = require("../config/database");

const USERNAME_ADMIN = "bruno";
const ROL_ADMIN = "ADMINISTRADOR";
const SALT_ROUNDS = 12;

const obtenerVariable = (nombre) => {
	const valor = process.env[nombre];

	if (!valor || !valor.trim()) {
		throw new Error(`Falta configurar la variable de entorno ${nombre}.`);
	}

	return valor.trim();
};

const crearAdministradorInicial = async () => {
	const nombres = obtenerVariable("ADMIN_NOMBRES");
	const apellidos = obtenerVariable("ADMIN_APELLIDOS");
	const password = obtenerVariable("ADMIN_PASSWORD");

	if (password.length < 12) {
		throw new Error("ADMIN_PASSWORD debe tener al menos 12 caracteres.");
	}

	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		// 1. Verificar que exista el rol ADMINISTRADOR
		const resultadoRol = await cliente.query(
			`SELECT rol_id, activo
			 FROM comun.rol
			 WHERE codigo = $1
			 FOR UPDATE`,
			[ROL_ADMIN],
		);

		if (resultadoRol.rowCount === 0) {
			throw new Error("No existe el rol ADMINISTRADOR.");
		}

		const rol = resultadoRol.rows[0];

		if (!rol.activo) {
			throw new Error("El rol ADMINISTRADOR está inactivo.");
		}

		// 2. Comprobar que no exista otro administrador
		const administradorExistente = await cliente.query(
			`SELECT u.usuario_id
			 FROM comun.usuario u
			 INNER JOIN comun.usuario_rol ur
				ON ur.usuario_id = u.usuario_id
			 INNER JOIN comun.rol r
				ON r.rol_id = ur.rol_id
			 WHERE r.codigo = $1
			 LIMIT 1`,
			[ROL_ADMIN],
		);

		if (administradorExistente.rowCount > 0) {
			throw new Error("Ya existe un usuario con el rol ADMINISTRADOR.");
		}

		// 3. Verificar que el username esté disponible
		const usuarioExistente = await cliente.query(
			`SELECT usuario_id
			 FROM comun.usuario
			 WHERE username = $1
			 LIMIT 1`,
			[USERNAME_ADMIN],
		);

		if (usuarioExistente.rowCount > 0) {
			throw new Error(`El usuario ${USERNAME_ADMIN} ya está registrado.`);
		}

		// 4. Encriptar contraseña
		const passwordHash = await bcrypt.hash(password, SALT_ROUNDS);

		// 5. Crear persona
		const resultadoPersona = await cliente.query(
			`INSERT INTO comun.persona (
				nombres,
				apellidos
			)
			VALUES ($1, $2)
			RETURNING persona_id`,
			[nombres, apellidos],
		);

		const personaId = resultadoPersona.rows[0].persona_id;

		// 6. Crear usuario administrador
		const resultadoUsuario = await cliente.query(
			`INSERT INTO comun.usuario (
				persona_id,
				username,
				password,
				activo
			)
			VALUES ($1, $2, $3, TRUE)
			RETURNING usuario_id`,
			[personaId, USERNAME_ADMIN, passwordHash],
		);

		const usuarioId = resultadoUsuario.rows[0].usuario_id;

		// 7. Asignar rol ADMINISTRADOR
		await cliente.query(
			`INSERT INTO comun.usuario_rol (
				usuario_id,
				rol_id
			)
			VALUES ($1, $2)`,
			[usuarioId, rol.rol_id],
		);

		// 8. Confirmar transacción
		await cliente.query("COMMIT");

		console.log("Administrador inicial creado correctamente.");
		console.log(`Usuario: ${USERNAME_ADMIN}`);
		console.log(`Usuario ID: ${usuarioId}`);
		console.log(`Persona ID: ${personaId}`);
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
		await pool.end();
	}
};

crearAdministradorInicial().catch((error) => {
	console.error("No fue posible crear el administrador inicial:");
	console.error(error.message);
	process.exitCode = 1;
});

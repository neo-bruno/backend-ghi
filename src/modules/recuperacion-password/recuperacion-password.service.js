const crypto = require("crypto");
const bcrypt = require("bcrypt");

const { pool } = require("../../config/database");

const repository = require("./recuperacion-password.repository");

const SALT_ROUNDS = 12;
const DURACION_TOKEN_MINUTOS = 15;

// Ejecutar operaciones dentro de una transacción.
const ejecutarTransaccion = async (operacion) => {
	const cliente = await pool.connect();

	try {
		await cliente.query("BEGIN");

		const resultado = await operacion(cliente);

		await cliente.query("COMMIT");

		return resultado;
	} catch (error) {
		await cliente.query("ROLLBACK");
		throw error;
	} finally {
		cliente.release();
	}
};

// Solicitar recuperación de contraseña.
const solicitarRecuperacion = async (correo) => {
	const usuario = await repository.buscarUsuarioPorCorreo(correo);

	// No revelar si el correo está registrado.
	if (!usuario) {
		return null;
	}

	// Generar token aleatorio y su hash.
	const token = crypto.randomBytes(32).toString("hex");

	const tokenHash = crypto.createHash("sha256").update(token).digest("hex");

	const fechaExpiracion = new Date(
		Date.now() + DURACION_TOKEN_MINUTOS * 60 * 1000,
	);

	await ejecutarTransaccion(async (cliente) => {
		await repository.revocarRecuperacionesAnteriores(
			usuario.usuario_id,
			cliente,
		);

		await repository.crearRecuperacion(
			usuario.usuario_id,
			tokenHash,
			fechaExpiracion,
			cliente,
		);
	});

	// El token original se entrega únicamente al controller.
	// Nunca debe incluirse directamente en la respuesta HTTP.
	return {
		correo: usuario.email,
		token,
		fechaExpiracion,
	};
};

// Restablecer contraseña.
const restablecerPassword = async (token, nuevaPassword) => {
	if (!token || !nuevaPassword) {
		throw new Error("El token y la nueva contraseña son obligatorios.");
	}

	if (nuevaPassword.length < 12) {
		throw new Error("La contraseña debe tener al menos 12 caracteres.");
	}

	const tokenHash = crypto.createHash("sha256").update(token).digest("hex");

	return await ejecutarTransaccion(async (cliente) => {
		// Buscar y bloquear la recuperación para impedir
		// que dos solicitudes utilicen simultáneamente el mismo token.
		const recuperacion = await repository.buscarRecuperacionPorToken(
			tokenHash,
			cliente,
		);

		if (!recuperacion) {
			return false;
		}

		const passwordHash = await bcrypt.hash(nuevaPassword, SALT_ROUNDS);

		const usuarioActualizado = await repository.actualizarPassword(
			recuperacion.usuario_id,
			passwordHash,
			cliente,
		);

		if (!usuarioActualizado) {
			throw new Error("No fue posible actualizar la contraseña.");
		}

		await repository.marcarRecuperacionUtilizada(
			recuperacion.recuperacion_password_id,
			cliente,
		);

		await repository.revocarSesionesUsuario(recuperacion.usuario_id, cliente);

		return true;
	});
};

module.exports = {
	solicitarRecuperacion,
	restablecerPassword,
};

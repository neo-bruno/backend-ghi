const repository = require("../repositories/reglaContable.repository");
const AppError = require("../errors");
const fail = (message, status = 400, code = "BUSINESS_RULE_VIOLATION", details) => {
  throw new AppError(message, status, code, details);
};

const OPERACIONES = ["TESORERIA", "INGRESO", "GASTO", "COMPRA", "ANTICIPO", "DEVOLUCION", "TRANSFERENCIA", "AJUSTE", "APERTURA", "CIERRE"];
const LADOS = ["DEBE", "HABER"];
const BASES = ["IMPORTE_TOTAL", "IMPORTE_NETO", "IMPUESTO", "PORCENTAJE", "IMPORTE_ORIGEN"];

const validarId = (value) => {
  const id = Number(value);
  if (!Number.isSafeInteger(id) || id <= 0) fail("Identificador de regla contable inválido.");
  return id;
};

const validarDatos = async (data) => {
  if (!data || typeof data !== "object" || Array.isArray(data)) fail("Debe enviar los datos de la regla contable.");
  const allowed = ["codigo_evento", "nombre", "descripcion", "tipo_operacion", "detalles"];
  const unknown = Object.keys(data).filter((key) => !allowed.includes(key));
  if (unknown.length) fail("La solicitud contiene campos no permitidos.", 400, "INVALID_RULE_FIELDS", unknown);

  const codigo_evento = String(data.codigo_evento || "").trim().toUpperCase();
  const nombre = String(data.nombre || "").trim();
  const descripcion = data.descripcion == null || data.descripcion === "" ? null : String(data.descripcion).trim();
  const tipo_operacion = String(data.tipo_operacion || "").trim().toUpperCase();
  if (!/^[A-Z][A-Z0-9_]{1,49}$/.test(codigo_evento)) fail("El código del evento debe tener entre 2 y 50 caracteres; use letras, números y guion bajo.");
  if (!nombre || nombre.length > 120) fail("El nombre es obligatorio y admite hasta 120 caracteres.");
  if (descripcion && descripcion.length > 10000) fail("La descripción es demasiado extensa.");
  if (!OPERACIONES.includes(tipo_operacion)) fail("El tipo de operación no es válido.", 400, "INVALID_OPERATION_TYPE");
  if (!Array.isArray(data.detalles) || data.detalles.length < 2 || data.detalles.length > 100) fail("La regla debe contener entre 2 y 100 detalles contables.");

  const detalles = data.detalles.map((item, index) => {
    if (!item || typeof item !== "object" || Array.isArray(item)) fail(`El detalle ${index + 1} no es válido.`);
    const detailAllowed = ["cuenta_id", "lado", "orden", "base_calculo", "porcentaje", "condicion", "descripcion"];
    if (Object.keys(item).some((key) => !detailAllowed.includes(key))) fail(`El detalle ${index + 1} contiene campos no permitidos.`);
    const cuenta_id = Number(item.cuenta_id);
    const orden = Number(item.orden);
    const lado = String(item.lado || "").toUpperCase();
    const base_calculo = String(item.base_calculo || "").toUpperCase();
    const porcentaje = item.porcentaje == null || item.porcentaje === "" ? null : Number(item.porcentaje);
    if (!Number.isSafeInteger(cuenta_id) || cuenta_id <= 0) fail(`La cuenta del detalle ${index + 1} no es válida.`);
    if (!Number.isSafeInteger(orden) || orden <= 0 || orden > 32767) fail(`El orden del detalle ${index + 1} debe ser un entero positivo.`);
    if (!LADOS.includes(lado)) fail(`El lado del detalle ${index + 1} debe ser DEBE o HABER.`);
    if (!BASES.includes(base_calculo)) fail(`La base de cálculo del detalle ${index + 1} no es válida.`);
    if (base_calculo === "PORCENTAJE" && (!Number.isFinite(porcentaje) || porcentaje < 0 || porcentaje > 100)) fail(`El detalle ${index + 1} requiere un porcentaje entre 0 y 100.`);
    if (base_calculo !== "PORCENTAJE" && porcentaje !== null) fail(`El detalle ${index + 1} no debe enviar porcentaje cuando la base no es PORCENTAJE.`);
    if (item.condicion != null && (typeof item.condicion !== "object" || Array.isArray(item.condicion))) fail(`La condición del detalle ${index + 1} debe ser un objeto JSON.`);
    const detailDescription = item.descripcion == null || item.descripcion === "" ? null : String(item.descripcion).trim();
    if (detailDescription && detailDescription.length > 200) fail(`La descripción del detalle ${index + 1} admite hasta 200 caracteres.`);
    return { cuenta_id, lado, orden, base_calculo, porcentaje, condicion: item.condicion ?? null, descripcion: detailDescription };
  });

  if (new Set(detalles.map((d) => d.orden)).size !== detalles.length) fail("No se puede repetir el orden de los detalles.");
  if (!detalles.some((d) => d.lado === "DEBE") || !detalles.some((d) => d.lado === "HABER")) fail("La regla debe incluir al menos un detalle al DEBE y otro al HABER.");

  const accountIds = [...new Set(detalles.map((d) => d.cuenta_id))];
  const accounts = await repository.getAccounts(accountIds);
  const accountMap = new Map(accounts.map((a) => [Number(a.cuenta_id), a]));
  for (const detail of detalles) {
    const account = accountMap.get(detail.cuenta_id);
    if (!account) fail(`La cuenta contable ${detail.cuenta_id} no existe.`, 404, "ACCOUNT_NOT_FOUND");
    if (!account.activo) fail(`La cuenta ${account.codigo} está inactiva y no puede usarse en una regla.`);
    if (!account.acepta_movimientos) fail(`La cuenta ${account.codigo} no acepta movimientos contables.`);
  }

  return { codigo_evento, nombre, descripcion, tipo_operacion, detalles: detalles.sort((a, b) => a.orden - b.orden) };
};

const getAll = (filters = {}) => {
  const normalized = {};
  if (filters.busqueda !== undefined && filters.busqueda !== "") {
    if (typeof filters.busqueda !== "string" || filters.busqueda.trim().length > 100) fail("El texto de búsqueda admite hasta 100 caracteres.", 400, "INVALID_SEARCH_FILTER");
    normalized.busqueda = filters.busqueda.trim();
  }
  if (filters.tipo_operacion !== undefined && filters.tipo_operacion !== "") {
    const tipo = String(filters.tipo_operacion).trim().toUpperCase();
    if (!OPERACIONES.includes(tipo)) fail("El filtro tipo_operacion no es válido.", 400, "INVALID_OPERATION_TYPE");
    normalized.tipo_operacion = tipo;
  }
  if (filters.activo !== undefined) {
    if (typeof filters.activo !== "boolean") fail("El filtro activo debe ser verdadero o falso.", 400, "INVALID_ACTIVE_FILTER");
    normalized.activo = filters.activo;
  }
  return repository.getAll(normalized);
};
const getById = async (value) => {
  const rule = await repository.getById(validarId(value));
  if (!rule) fail("La regla contable no existe.", 404, "REGLA_NOT_FOUND");
  return rule;
};
const create = async (data) => repository.create(await validarDatos(data));
const update = async (id, data) => {
  const ruleId = validarId(id);
  await getById(ruleId);
  const validated = await validarDatos(data);
  const current = await repository.getById(ruleId);
  if (validated.codigo_evento !== current.codigo_evento) fail("El código del evento no se modifica en una versión. Para otro evento, registre una regla nueva.");
  try { return await repository.createVersion(ruleId, validated); }
  catch (error) {
    if (error.code === "REGLA_NOT_FOUND") fail("La regla contable no existe.", 404, "REGLA_NOT_FOUND");
    throw error;
  }
};
const setActivo = async (id, activo) => {
  const ruleId = validarId(id);
  if (typeof activo !== "boolean") fail("El estado debe ser verdadero o falso.");
  const rule = await repository.setActivo(ruleId, activo);
  if (!rule) fail("La regla contable no existe.", 404, "REGLA_NOT_FOUND");
  return rule;
};
module.exports = { getAll, getById, create, update, setActivo };

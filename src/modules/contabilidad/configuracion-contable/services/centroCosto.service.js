const repository = require("../repositories/centroCosto.repository");
const AppError = require("../errors");
const fail = (message, status = 400, code = "BUSINESS_RULE_VIOLATION") => { throw new AppError(message,status,code); };
const validarId = (id) => { const n = Number(id); if (!Number.isSafeInteger(n) || n <= 0) fail("Identificador de centro de costo inválido."); return n; };
const validarDatos = (d) => {
  if (!d || typeof d !== "object" || Array.isArray(d)) fail("Debe enviar los datos del centro de costo.");
  const codigo = String(d.codigo || "").trim(); const nombre = String(d.nombre || "").trim();
  if (!/^[A-Za-z0-9._-]{1,20}$/.test(codigo)) fail("El código es obligatorio y admite hasta 20 caracteres alfanuméricos, punto, guion o guion bajo.");
  if (!nombre || nombre.length > 100) fail("El nombre es obligatorio y admite hasta 100 caracteres.");
  if (d.descripcion != null && String(d.descripcion).length > 10000) fail("La descripción es demasiado extensa.");
  const parent = d.centro_padre_id == null || d.centro_padre_id === "" ? null : validarId(d.centro_padre_id);
  if (d.activo !== undefined && typeof d.activo !== "boolean") fail("El campo activo debe ser booleano.");
  return { centro_padre_id: parent, codigo, nombre, descripcion: d.descripcion == null ? null : String(d.descripcion).trim(), activo: d.activo ?? true };
};
const getAll = (f) => repository.getAll(f);
const getById = async (id) => { const row = await repository.getById(validarId(id)); if (!row) fail("El centro de costo no existe.",404,"CENTRO_COSTO_NOT_FOUND"); return row; };
const checkParent = async (parentId, selfId = null) => {
  if (parentId === null) return;
  if (selfId && parentId === selfId) fail("Un centro de costo no puede ser su propio padre.");
  const parent = await repository.getById(parentId);
  if (!parent) fail("El centro de costo padre no existe.",404,"CENTRO_PADRE_NOT_FOUND");
  if (!parent.activo) fail("No se puede utilizar un centro de costo padre inactivo.");
  let cursor = parent;
  while (cursor?.centro_padre_id) {
    if (selfId && Number(cursor.centro_padre_id) === selfId) fail("La modificación produciría un ciclo en la jerarquía.");
    cursor = await repository.getById(cursor.centro_padre_id);
  }
};
const create = async (data) => { const d=validarDatos(data); if (await repository.getByCodigo(d.codigo)) fail("Ya existe un centro de costo con ese código.",409,"CENTRO_COSTO_CODE_EXISTS"); await checkParent(d.centro_padre_id); return repository.create(d); };
const update = async (id,data) => { const n=validarId(id); await getById(n); const d=validarDatos(data); const existing=await repository.getByCodigo(d.codigo); if (existing && Number(existing.centro_costo_id)!==n) fail("Ya existe un centro de costo con ese código.",409,"CENTRO_COSTO_CODE_EXISTS"); await checkParent(d.centro_padre_id,n); return repository.update(n,d); };
const setActivo = async (id,activo) => { const n=validarId(id); await getById(n); if (typeof activo!=="boolean") fail("El estado debe ser verdadero o falso."); if (!activo) { const children=await repository.getChildren(n); if (children.some(x=>x.activo)) fail("No se puede desactivar un centro de costo con centros hijos activos."); } return repository.setActivo(n,activo); };
module.exports = { getAll,getById,create,update,setActivo };

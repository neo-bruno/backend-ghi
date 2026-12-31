const service = require("../services/reglaContable.service");
const sendError = (res, error) => res.status(error.statusCode || 500).json({
  success: false,
  message: error.statusCode ? error.message : "Error interno del servidor.",
  code: error.code || "INTERNAL_ERROR",
  details: error.details || undefined,
});

const getAll = async (req, res) => {
  try {
    let activo;
    if (req.query.activo !== undefined) {
      if (!["true", "false"].includes(req.query.activo)) return res.status(400).json({ success: false, message: "El filtro activo debe ser true o false." });
      activo = req.query.activo === "true";
    }
    const data = await service.getAll({ busqueda: req.query.busqueda, tipo_operacion: req.query.tipo_operacion, activo });
    return res.json({ success: true, total: data.length, data });
  } catch (error) { return sendError(res, error); }
};
const getById = async (req, res) => { try { return res.json({ success: true, data: await service.getById(req.params.id) }); } catch (error) { return sendError(res, error); } };
const create = async (req, res) => { try { return res.status(201).json({ success: true, message: "Regla contable registrada correctamente.", data: await service.create(req.body) }); } catch (error) { return sendError(res, error); } };
const update = async (req, res) => { try { return res.status(201).json({ success: true, message: "Se creó una nueva versión de la regla contable. La versión anterior se conserva.", data: await service.update(req.params.id, req.body) }); } catch (error) { return sendError(res, error); } };
const setActivo = async (req, res) => { try { return res.json({ success: true, message: "Estado de la regla contable actualizado.", data: await service.setActivo(req.params.id, req.body.activo) }); } catch (error) { return sendError(res, error); } };
module.exports = { getAll, getById, create, update, setActivo };

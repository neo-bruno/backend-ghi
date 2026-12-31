const service = require("../services/motorContable.service");
const generar = async (req, res, next) => {
  try {
    const data = await service.generarAsiento({ ...req.body, usuario_id: req.usuario?.usuario_id });
    res.status(data.reutilizado ? 200 : 201).json({ success: true,
      message: data.reutilizado ? "Ya existía un asiento para este origen; se devuelve el existente." :
        "Asiento generado en BORRADOR. Debe revisarse y contabilizarse por separado.", data });
  } catch (error) { next(error); }
};
module.exports = { generar };

const service = require("../services/centroCosto.service");
const sendError = (res,error) => res.status(error.statusCode || 500).json({ success:false, message:error.statusCode ? error.message : "Error interno del servidor.", code:error.code || "INTERNAL_ERROR", details:error.details || undefined });
const getAll = async (req,res) => { try { let activo; if(req.query.activo!==undefined){ if(!["true","false"].includes(req.query.activo)) return res.status(400).json({success:false,message:"El filtro activo debe ser true o false."}); activo=req.query.activo==="true"; } const data=await service.getAll({busqueda:req.query.busqueda,activo}); return res.json({success:true,total:data.length,data}); } catch(e){return sendError(res,e);} };
const getById = async(req,res)=>{try{return res.json({success:true,data:await service.getById(req.params.id)});}catch(e){return sendError(res,e);}};
const create = async(req,res)=>{try{return res.status(201).json({success:true,message:"Centro de costo registrado correctamente.",data:await service.create(req.body)});}catch(e){return sendError(res,e);}};
const update = async(req,res)=>{try{return res.json({success:true,message:"Centro de costo actualizado correctamente.",data:await service.update(req.params.id,req.body)});}catch(e){return sendError(res,e);}};
const setActivo = async(req,res)=>{try{return res.json({success:true,message:"Estado del centro de costo actualizado.",data:await service.setActivo(req.params.id,req.body.activo)});}catch(e){return sendError(res,e);}};
module.exports = {getAll,getById,create,update,setActivo};

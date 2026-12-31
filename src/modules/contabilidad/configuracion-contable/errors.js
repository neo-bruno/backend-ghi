class GhiModuleError extends Error {
  constructor(message, statusCode = 400, code = "BUSINESS_RULE_VIOLATION", details) {
    super(message);
    this.name = "GhiModuleError";
    this.statusCode = statusCode;
    this.code = code;
    this.details = details;
  }
}
module.exports = GhiModuleError;

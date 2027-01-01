--
-- PostgreSQL database dump
--


-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-12-30 11:46:21

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 9 (class 2615 OID 62661)
-- Name: comun; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA comun;


ALTER SCHEMA comun OWNER TO postgres;

--
-- TOC entry 14 (class 2615 OID 62666)
-- Name: contabilidad; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA contabilidad;


ALTER SCHEMA contabilidad OWNER TO postgres;

--
-- TOC entry 13 (class 2615 OID 62665)
-- Name: inventario; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA inventario;


ALTER SCHEMA inventario OWNER TO postgres;

--
-- TOC entry 11 (class 2615 OID 62663)
-- Name: limpieza; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA limpieza;


ALTER SCHEMA limpieza OWNER TO postgres;

--
-- TOC entry 12 (class 2615 OID 62664)
-- Name: planillas; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA planillas;


ALTER SCHEMA planillas OWNER TO postgres;

--
-- TOC entry 10 (class 2615 OID 62662)
-- Name: recepcion; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA recepcion;


ALTER SCHEMA recepcion OWNER TO postgres;

--
-- TOC entry 2 (class 3079 OID 61935)
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- TOC entry 7931 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


--
-- TOC entry 4 (class 3079 OID 83867)
-- Name: pg_trgm; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA public;


--
-- TOC entry 7932 (class 0 OID 0)
-- Dependencies: 4
-- Name: EXTENSION pg_trgm; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_trgm IS 'text similarity measurement and index searching based on trigrams';


--
-- TOC entry 3 (class 3079 OID 83860)
-- Name: unaccent; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA public;


--
-- TOC entry 7933 (class 0 OID 0)
-- Dependencies: 3
-- Name: EXTENSION unaccent; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION unaccent IS 'text search dictionary that removes accents';


--
-- TOC entry 1387 (class 1247 OID 62668)
-- Name: enum_estado_persona; Type: TYPE; Schema: comun; Owner: postgres
--

CREATE TYPE comun.enum_estado_persona AS ENUM (
    'ACTIVO',
    'INACTIVO'
);


ALTER TYPE comun.enum_estado_persona OWNER TO postgres;

--
-- TOC entry 1390 (class 1247 OID 62674)
-- Name: enum_tipo_documento; Type: TYPE; Schema: comun; Owner: postgres
--

CREATE TYPE comun.enum_tipo_documento AS ENUM (
    'CARNET_IDENTIDAD',
    'PASSPORTE',
    'LICENCIA_CONDUCIR',
    'CERTIFICADO_NACIMIENTO',
    'CARNET_EXTRANJERO',
    'OTROS'
);


ALTER TYPE comun.enum_tipo_documento OWNER TO postgres;

--
-- TOC entry 1393 (class 1247 OID 62688)
-- Name: enum_tipo_persona; Type: TYPE; Schema: comun; Owner: postgres
--

CREATE TYPE comun.enum_tipo_persona AS ENUM (
    'NORMAL',
    'EXIGENTE',
    'QUEJOSO',
    'RESPETUOSO',
    'FIESTERO',
    'PRACTICO',
    'FAMILIAR'
);


ALTER TYPE comun.enum_tipo_persona OWNER TO postgres;

--
-- TOC entry 1597 (class 1247 OID 63410)
-- Name: accion_auditoria_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.accion_auditoria_enum AS ENUM (
    'INSERT',
    'UPDATE',
    'ANULAR',
    'CONTABILIZAR',
    'CERRAR'
);


ALTER TYPE contabilidad.accion_auditoria_enum OWNER TO postgres;

--
-- TOC entry 1555 (class 1247 OID 63296)
-- Name: base_calculo_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.base_calculo_enum AS ENUM (
    'IMPORTE_TOTAL',
    'IMPORTE_NETO',
    'IMPUESTO',
    'PORCENTAJE',
    'IMPORTE_ORIGEN'
);


ALTER TYPE contabilidad.base_calculo_enum OWNER TO postgres;

--
-- TOC entry 1573 (class 1247 OID 63348)
-- Name: estado_apertura_caja_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_apertura_caja_enum AS ENUM (
    'ABIERTA',
    'CERRADA',
    'ANULADA'
);


ALTER TYPE contabilidad.estado_apertura_caja_enum OWNER TO postgres;

--
-- TOC entry 1561 (class 1247 OID 63320)
-- Name: estado_asiento_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_asiento_enum AS ENUM (
    'BORRADOR',
    'CONTABILIZADO',
    'ANULADO'
);


ALTER TYPE contabilidad.estado_asiento_enum OWNER TO postgres;

--
-- TOC entry 1594 (class 1247 OID 63402)
-- Name: estado_conciliacion_detalle_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_conciliacion_detalle_enum AS ENUM (
    'CONCILIADO',
    'PENDIENTE',
    'DIFERENCIA'
);


ALTER TYPE contabilidad.estado_conciliacion_detalle_enum OWNER TO postgres;

--
-- TOC entry 1591 (class 1247 OID 63394)
-- Name: estado_conciliacion_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_conciliacion_enum AS ENUM (
    'EN_PROCESO',
    'CONCILIADA',
    'CERRADA'
);


ALTER TYPE contabilidad.estado_conciliacion_enum OWNER TO postgres;

--
-- TOC entry 1588 (class 1247 OID 63386)
-- Name: estado_gasto_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_gasto_enum AS ENUM (
    'REGISTRADO',
    'CONTABILIZADO',
    'ANULADO'
);


ALTER TYPE contabilidad.estado_gasto_enum OWNER TO postgres;

--
-- TOC entry 1579 (class 1247 OID 63362)
-- Name: estado_movimiento_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_movimiento_enum AS ENUM (
    'PENDIENTE',
    'CONFIRMADO',
    'ANULADO'
);


ALTER TYPE contabilidad.estado_movimiento_enum OWNER TO postgres;

--
-- TOC entry 1585 (class 1247 OID 63380)
-- Name: estado_pago_proveedor_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_pago_proveedor_enum AS ENUM (
    'CONFIRMADO',
    'ANULADO'
);


ALTER TYPE contabilidad.estado_pago_proveedor_enum OWNER TO postgres;

--
-- TOC entry 1546 (class 1247 OID 63262)
-- Name: estado_periodo_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_periodo_enum AS ENUM (
    'ABIERTO',
    'CERRADO'
);


ALTER TYPE contabilidad.estado_periodo_enum OWNER TO postgres;

--
-- TOC entry 1582 (class 1247 OID 63370)
-- Name: estado_transferencia_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.estado_transferencia_enum AS ENUM (
    'PENDIENTE',
    'CONFIRMADA',
    'RECHAZADA',
    'ANULADA'
);


ALTER TYPE contabilidad.estado_transferencia_enum OWNER TO postgres;

--
-- TOC entry 1552 (class 1247 OID 63290)
-- Name: lado_asiento_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.lado_asiento_enum AS ENUM (
    'DEBE',
    'HABER'
);


ALTER TYPE contabilidad.lado_asiento_enum OWNER TO postgres;

--
-- TOC entry 1543 (class 1247 OID 63256)
-- Name: naturaleza_cuenta_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.naturaleza_cuenta_enum AS ENUM (
    'DEUDORA',
    'ACREEDORA'
);


ALTER TYPE contabilidad.naturaleza_cuenta_enum OWNER TO postgres;

--
-- TOC entry 1564 (class 1247 OID 63328)
-- Name: tipo_apertura_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.tipo_apertura_enum AS ENUM (
    'INICIAL',
    'TRASPASO_ANUAL'
);


ALTER TYPE contabilidad.tipo_apertura_enum OWNER TO postgres;

--
-- TOC entry 1558 (class 1247 OID 63308)
-- Name: tipo_asiento_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.tipo_asiento_enum AS ENUM (
    'APERTURA',
    'NORMAL',
    'AJUSTE',
    'REVERSO',
    'CIERRE'
);


ALTER TYPE contabilidad.tipo_asiento_enum OWNER TO postgres;

--
-- TOC entry 1570 (class 1247 OID 63340)
-- Name: tipo_cuenta_bancaria_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.tipo_cuenta_bancaria_enum AS ENUM (
    'AHORRO',
    'CORRIENTE',
    'OTRO'
);


ALTER TYPE contabilidad.tipo_cuenta_bancaria_enum OWNER TO postgres;

--
-- TOC entry 1540 (class 1247 OID 63244)
-- Name: tipo_cuenta_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.tipo_cuenta_enum AS ENUM (
    'ACTIVO',
    'PASIVO',
    'PATRIMONIO',
    'INGRESO',
    'GASTO'
);


ALTER TYPE contabilidad.tipo_cuenta_enum OWNER TO postgres;

--
-- TOC entry 1576 (class 1247 OID 63356)
-- Name: tipo_movimiento_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.tipo_movimiento_enum AS ENUM (
    'INGRESO',
    'EGRESO'
);


ALTER TYPE contabilidad.tipo_movimiento_enum OWNER TO postgres;

--
-- TOC entry 1549 (class 1247 OID 63268)
-- Name: tipo_operacion_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.tipo_operacion_enum AS ENUM (
    'TESORERIA',
    'INGRESO',
    'GASTO',
    'COMPRA',
    'ANTICIPO',
    'DEVOLUCION',
    'TRANSFERENCIA',
    'AJUSTE',
    'APERTURA',
    'CIERRE'
);


ALTER TYPE contabilidad.tipo_operacion_enum OWNER TO postgres;

--
-- TOC entry 1567 (class 1247 OID 63334)
-- Name: tipo_tesoreria_enum; Type: TYPE; Schema: contabilidad; Owner: postgres
--

CREATE TYPE contabilidad.tipo_tesoreria_enum AS ENUM (
    'CAJA',
    'BANCO'
);


ALTER TYPE contabilidad.tipo_tesoreria_enum OWNER TO postgres;

--
-- TOC entry 1519 (class 1247 OID 63178)
-- Name: enum_estado_compra; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_compra AS ENUM (
    'BORRADOR',
    'REGISTRADA',
    'PARCIAL',
    'RECIBIDA',
    'ANULADA'
);


ALTER TYPE inventario.enum_estado_compra OWNER TO postgres;

--
-- TOC entry 1537 (class 1247 OID 63236)
-- Name: enum_estado_consumo; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_consumo AS ENUM (
    'BORRADOR',
    'CONFIRMADO',
    'ANULADO'
);


ALTER TYPE inventario.enum_estado_consumo OWNER TO postgres;

--
-- TOC entry 1525 (class 1247 OID 63198)
-- Name: enum_estado_devolucion; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_devolucion AS ENUM (
    'BORRADOR',
    'CONFIRMADA',
    'ANULADA'
);


ALTER TYPE inventario.enum_estado_devolucion OWNER TO postgres;

--
-- TOC entry 1531 (class 1247 OID 63216)
-- Name: enum_estado_inventario_fisico; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_inventario_fisico AS ENUM (
    'BORRADOR',
    'EN_CONTEO',
    'REVISADO',
    'APROBADO',
    'ANULADO'
);


ALTER TYPE inventario.enum_estado_inventario_fisico OWNER TO postgres;

--
-- TOC entry 1516 (class 1247 OID 63170)
-- Name: enum_estado_movimiento; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_movimiento AS ENUM (
    'BORRADOR',
    'CONFIRMADO',
    'ANULADO'
);


ALTER TYPE inventario.enum_estado_movimiento OWNER TO postgres;

--
-- TOC entry 1522 (class 1247 OID 63190)
-- Name: enum_estado_recepcion; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_recepcion AS ENUM (
    'BORRADOR',
    'CONFIRMADA',
    'ANULADA'
);


ALTER TYPE inventario.enum_estado_recepcion OWNER TO postgres;

--
-- TOC entry 1528 (class 1247 OID 63206)
-- Name: enum_estado_transferencia; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_transferencia AS ENUM (
    'BORRADOR',
    'EN_TRANSITO',
    'RECIBIDA',
    'ANULADA'
);


ALTER TYPE inventario.enum_estado_transferencia OWNER TO postgres;

--
-- TOC entry 1534 (class 1247 OID 63228)
-- Name: enum_estado_venta; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_estado_venta AS ENUM (
    'BORRADOR',
    'CONFIRMADA',
    'ANULADA'
);


ALTER TYPE inventario.enum_estado_venta OWNER TO postgres;

--
-- TOC entry 1510 (class 1247 OID 63140)
-- Name: enum_tipo_almacen; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_tipo_almacen AS ENUM (
    'GENERAL',
    'VITRINA',
    'OTRO'
);


ALTER TYPE inventario.enum_tipo_almacen OWNER TO postgres;

--
-- TOC entry 1513 (class 1247 OID 63148)
-- Name: enum_tipo_movimiento; Type: TYPE; Schema: inventario; Owner: postgres
--

CREATE TYPE inventario.enum_tipo_movimiento AS ENUM (
    'INVENTARIO_INICIAL',
    'ENTRADA_POR_COMPRA',
    'SALIDA_POR_VENTA',
    'SALIDA_POR_CONSUMO_INTERNO',
    'SALIDA_POR_CONSUMO_HOSPEDAJE',
    'SALIDA_POR_DEVOLUCION_PROVEEDOR',
    'ENTRADA_POR_TRANSFERENCIA',
    'SALIDA_POR_TRANSFERENCIA',
    'AJUSTE_ENTRADA',
    'AJUSTE_SALIDA'
);


ALTER TYPE inventario.enum_tipo_movimiento OWNER TO postgres;

--
-- TOC entry 1462 (class 1247 OID 62926)
-- Name: enum_estado_gobernancia; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_estado_gobernancia AS ENUM (
    'GENERADA',
    'EN_PROCESO',
    'CERRADA',
    'ANULADA'
);


ALTER TYPE limpieza.enum_estado_gobernancia OWNER TO postgres;

--
-- TOC entry 1480 (class 1247 OID 63010)
-- Name: enum_estado_lavado; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_estado_lavado AS ENUM (
    'PENDIENTE',
    'EN_PROCESO',
    'PARCIAL',
    'COMPLETADO',
    'CANCELADO'
);


ALTER TYPE limpieza.enum_estado_lavado OWNER TO postgres;

--
-- TOC entry 1474 (class 1247 OID 62976)
-- Name: enum_estado_lenceria; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_estado_lenceria AS ENUM (
    'LIMPIA',
    'EN_HABITACION',
    'SUCIA',
    'EN_LAVANDERIA',
    'EN_PROCESO',
    'DANADA',
    'BAJA'
);


ALTER TYPE limpieza.enum_estado_lenceria OWNER TO postgres;

--
-- TOC entry 1486 (class 1247 OID 63042)
-- Name: enum_estado_mantenimiento; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_estado_mantenimiento AS ENUM (
    'REPORTADO',
    'ASIGNADO',
    'EN_PROCESO',
    'RESUELTO',
    'VERIFICADO',
    'CANCELADO'
);


ALTER TYPE limpieza.enum_estado_mantenimiento OWNER TO postgres;

--
-- TOC entry 1465 (class 1247 OID 62936)
-- Name: enum_estado_tarea; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_estado_tarea AS ENUM (
    'PENDIENTE',
    'ASIGNADA',
    'EN_PROCESO',
    'REALIZADA',
    'VERIFICADA',
    'CANCELADA',
    'BLOQUEADA'
);


ALTER TYPE limpieza.enum_estado_tarea OWNER TO postgres;

--
-- TOC entry 1471 (class 1247 OID 62968)
-- Name: enum_estado_verificacion; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_estado_verificacion AS ENUM (
    'PENDIENTE',
    'APROBADA',
    'RECHAZADA'
);


ALTER TYPE limpieza.enum_estado_verificacion OWNER TO postgres;

--
-- TOC entry 1483 (class 1247 OID 63022)
-- Name: enum_etapa_lavado; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_etapa_lavado AS ENUM (
    'RECEPCION_SUCIO',
    'CLASIFICACION',
    'REMOJO',
    'LAVADO',
    'CENTRIFUGADO',
    'SECADO',
    'PLANCHADO',
    'DOBLADO',
    'ALMACENADO'
);


ALTER TYPE limpieza.enum_etapa_lavado OWNER TO postgres;

--
-- TOC entry 1489 (class 1247 OID 63056)
-- Name: enum_tipo_incidencia; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_tipo_incidencia AS ENUM (
    'AVERIA',
    'DANO',
    'FALTANTE',
    'RIESGO',
    'OTRO'
);


ALTER TYPE limpieza.enum_tipo_incidencia OWNER TO postgres;

--
-- TOC entry 1477 (class 1247 OID 62992)
-- Name: enum_tipo_movimiento_lenceria; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_tipo_movimiento_lenceria AS ENUM (
    'INGRESO_COMPRA',
    'ENTREGA_HABITACION',
    'RETIRO_HABITACION',
    'ENVIO_LAVANDERIA',
    'RECEPCION_LAVANDERIA',
    'TRASLADO',
    'BAJA',
    'AJUSTE'
);


ALTER TYPE limpieza.enum_tipo_movimiento_lenceria OWNER TO postgres;

--
-- TOC entry 1468 (class 1247 OID 62952)
-- Name: enum_tipo_tarea; Type: TYPE; Schema: limpieza; Owner: postgres
--

CREATE TYPE limpieza.enum_tipo_tarea AS ENUM (
    'LIMPIEZA_HABITACION',
    'CAMBIO_LENCERIA',
    'REPOSICION_LENCERIA',
    'LAVANDERIA',
    'MANTENIMIENTO',
    'INSPECCION',
    'OTRA'
);


ALTER TYPE limpieza.enum_tipo_tarea OWNER TO postgres;

--
-- TOC entry 1498 (class 1247 OID 63092)
-- Name: enum_estado_asistencia; Type: TYPE; Schema: planillas; Owner: postgres
--

CREATE TYPE planillas.enum_estado_asistencia AS ENUM (
    'PRESENTE',
    'ATRASO',
    'FALTA',
    'PERMISO',
    'LICENCIA',
    'DESCANSO',
    'VACACION'
);


ALTER TYPE planillas.enum_estado_asistencia OWNER TO postgres;

--
-- TOC entry 1492 (class 1247 OID 63068)
-- Name: enum_estado_empleado; Type: TYPE; Schema: planillas; Owner: postgres
--

CREATE TYPE planillas.enum_estado_empleado AS ENUM (
    'ACTIVO',
    'INACTIVO',
    'SUSPENDIDO',
    'RETIRADO'
);


ALTER TYPE planillas.enum_estado_empleado OWNER TO postgres;

--
-- TOC entry 1507 (class 1247 OID 63132)
-- Name: enum_estado_pago_sueldo; Type: TYPE; Schema: planillas; Owner: postgres
--

CREATE TYPE planillas.enum_estado_pago_sueldo AS ENUM (
    'PENDIENTE',
    'PAGADO',
    'ANULADO'
);


ALTER TYPE planillas.enum_estado_pago_sueldo OWNER TO postgres;

--
-- TOC entry 1504 (class 1247 OID 63120)
-- Name: enum_estado_planilla; Type: TYPE; Schema: planillas; Owner: postgres
--

CREATE TYPE planillas.enum_estado_planilla AS ENUM (
    'BORRADOR',
    'CALCULADA',
    'APROBADA',
    'PAGADA',
    'ANULADA'
);


ALTER TYPE planillas.enum_estado_planilla OWNER TO postgres;

--
-- TOC entry 1915 (class 1247 OID 66770)
-- Name: enum_modalidad_remuneracion; Type: TYPE; Schema: planillas; Owner: postgres
--

CREATE TYPE planillas.enum_modalidad_remuneracion AS ENUM (
    'MENSUAL',
    'POR_TURNO'
);


ALTER TYPE planillas.enum_modalidad_remuneracion OWNER TO postgres;

--
-- TOC entry 1501 (class 1247 OID 63108)
-- Name: enum_tipo_concepto; Type: TYPE; Schema: planillas; Owner: postgres
--

CREATE TYPE planillas.enum_tipo_concepto AS ENUM (
    'HABER',
    'BONO',
    'DESCUENTO',
    'APORTE',
    'OTRO'
);


ALTER TYPE planillas.enum_tipo_concepto OWNER TO postgres;

--
-- TOC entry 1495 (class 1247 OID 63078)
-- Name: enum_tipo_turno; Type: TYPE; Schema: planillas; Owner: postgres
--

CREATE TYPE planillas.enum_tipo_turno AS ENUM (
    'MANANA',
    'TARDE',
    'NOCHE',
    'ROTATIVO',
    'PARTIDO',
    'OTRO'
);


ALTER TYPE planillas.enum_tipo_turno OWNER TO postgres;

--
-- TOC entry 1447 (class 1247 OID 62866)
-- Name: enum_accion_mensaje; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_accion_mensaje AS ENUM (
    'PENDIENTE',
    'ENVIADO',
    'ENTREGADO',
    'LEIDO',
    'VISTO',
    'ERROR'
);


ALTER TYPE recepcion.enum_accion_mensaje OWNER TO postgres;

--
-- TOC entry 1402 (class 1247 OID 62724)
-- Name: enum_condicion_reserva; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_condicion_reserva AS ENUM (
    'HABILITADO',
    'DESHABILITADO'
);


ALTER TYPE recepcion.enum_condicion_reserva OWNER TO postgres;

--
-- TOC entry 1432 (class 1247 OID 62816)
-- Name: enum_estado_anticipo; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_anticipo AS ENUM (
    'DISPONIBLE',
    'APLICADO_PARCIAL',
    'APLICADO_TOTAL',
    'DEVUELTO',
    'ANULADO'
);


ALTER TYPE recepcion.enum_estado_anticipo OWNER TO postgres;

--
-- TOC entry 1435 (class 1247 OID 62828)
-- Name: enum_estado_aplicacion; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_aplicacion AS ENUM (
    'APLICADA',
    'ANULADA'
);


ALTER TYPE recepcion.enum_estado_aplicacion OWNER TO postgres;

--
-- TOC entry 1426 (class 1247 OID 62802)
-- Name: enum_estado_carpeta; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_carpeta AS ENUM (
    'ABIERTA',
    'CERRADA'
);


ALTER TYPE recepcion.enum_estado_carpeta OWNER TO postgres;

--
-- TOC entry 1450 (class 1247 OID 62880)
-- Name: enum_estado_conservacion_lenceria; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_conservacion_lenceria AS ENUM (
    'NUEVA',
    'SEMINUEVA',
    'BUEN_ESTADO',
    'REGULAR',
    'MAL_ESTADO',
    'PESIMO_ESTADO',
    'FUERA_SERVICIO'
);


ALTER TYPE recepcion.enum_estado_conservacion_lenceria OWNER TO postgres;

--
-- TOC entry 1459 (class 1247 OID 62916)
-- Name: enum_estado_devolucion; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_devolucion AS ENUM (
    'PENDIENTE',
    'APROBADA',
    'REALIZADA',
    'ANULADA'
);


ALTER TYPE recepcion.enum_estado_devolucion OWNER TO postgres;

--
-- TOC entry 1414 (class 1247 OID 62752)
-- Name: enum_estado_habitacion; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_habitacion AS ENUM (
    'VACANTE',
    'OCUPADA',
    'LIMPIEZA',
    'MANTENIMIENTO',
    'BLOQUEADA'
);


ALTER TYPE recepcion.enum_estado_habitacion OWNER TO postgres;

--
-- TOC entry 1396 (class 1247 OID 62704)
-- Name: enum_estado_hospedaje; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_hospedaje AS ENUM (
    'INICIADO',
    'BLOQUEADO',
    'FINALIZADO'
);


ALTER TYPE recepcion.enum_estado_hospedaje OWNER TO postgres;

--
-- TOC entry 1453 (class 1247 OID 62896)
-- Name: enum_estado_limpieza_lenceria; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_limpieza_lenceria AS ENUM (
    'LIMPIA',
    'SUCIA',
    'EN_LAVANDERIA',
    'EN_ALMACEN'
);


ALTER TYPE recepcion.enum_estado_limpieza_lenceria OWNER TO postgres;

--
-- TOC entry 1456 (class 1247 OID 62906)
-- Name: enum_estado_mantenimiento_lenceria; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_mantenimiento_lenceria AS ENUM (
    'NO_REQUIERE',
    'REQUIRE',
    'EN_MANTENIMIENTO',
    'REPARADA'
);


ALTER TYPE recepcion.enum_estado_mantenimiento_lenceria OWNER TO postgres;

--
-- TOC entry 1441 (class 1247 OID 62844)
-- Name: enum_estado_mensaje; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_mensaje AS ENUM (
    'PENDIENTE',
    'EN_PROCESO',
    'COMPLETADO',
    'CANCELADO'
);


ALTER TYPE recepcion.enum_estado_mensaje OWNER TO postgres;

--
-- TOC entry 1420 (class 1247 OID 62784)
-- Name: enum_estado_pago; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_pago AS ENUM (
    'REGISTRADO',
    'ANULADO',
    'DEVUELTO'
);


ALTER TYPE recepcion.enum_estado_pago OWNER TO postgres;

--
-- TOC entry 1411 (class 1247 OID 62744)
-- Name: enum_estado_registro; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_registro AS ENUM (
    'ABIERTO',
    'CERRADO',
    'ANULADO'
);


ALTER TYPE recepcion.enum_estado_registro OWNER TO postgres;

--
-- TOC entry 1399 (class 1247 OID 62712)
-- Name: enum_estado_reserva; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_estado_reserva AS ENUM (
    'PENDIENTE',
    'CONFIRMADA',
    'LLEGO',
    'NO_LLEGO',
    'CANCELADA'
);


ALTER TYPE recepcion.enum_estado_reserva OWNER TO postgres;

--
-- TOC entry 1423 (class 1247 OID 62792)
-- Name: enum_origen_carpeta; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_origen_carpeta AS ENUM (
    'DIRECTO',
    'RESERVA',
    'DELEGACION',
    'ESPECIAL'
);


ALTER TYPE recepcion.enum_origen_carpeta OWNER TO postgres;

--
-- TOC entry 1444 (class 1247 OID 62854)
-- Name: enum_origen_mensaje; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_origen_mensaje AS ENUM (
    'HUESPED',
    'RECEPCION',
    'PERSONAL',
    'EXTERNO',
    'SISTEMA'
);


ALTER TYPE recepcion.enum_origen_mensaje OWNER TO postgres;

--
-- TOC entry 1405 (class 1247 OID 62730)
-- Name: enum_origen_reserva; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_origen_reserva AS ENUM (
    'RECEPCION',
    'SITIO_WEB'
);


ALTER TYPE recepcion.enum_origen_reserva OWNER TO postgres;

--
-- TOC entry 1438 (class 1247 OID 62834)
-- Name: enum_prioridad_mensaje; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_prioridad_mensaje AS ENUM (
    'BAJA',
    'MEDIA',
    'ALTA',
    'CRITICA'
);


ALTER TYPE recepcion.enum_prioridad_mensaje OWNER TO postgres;

--
-- TOC entry 1429 (class 1247 OID 62808)
-- Name: enum_salida_registro; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_salida_registro AS ENUM (
    'CHECK-OUT',
    'CAMBIO-HABITACION',
    'CANCELADO'
);


ALTER TYPE recepcion.enum_salida_registro OWNER TO postgres;

--
-- TOC entry 1417 (class 1247 OID 62764)
-- Name: enum_tipo_movimiento_cuenta; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_tipo_movimiento_cuenta AS ENUM (
    'HOSPEDAJE',
    'CONSUMO_PRODUCTO',
    'CONSUMO_SERVICIO',
    'PAGO',
    'ANTICIPO',
    'DEVOLUCION',
    'DESCUENTO',
    'AJUSTE_CARGO',
    'AJUSTE_ABONO'
);


ALTER TYPE recepcion.enum_tipo_movimiento_cuenta OWNER TO postgres;

--
-- TOC entry 1408 (class 1247 OID 62736)
-- Name: enum_tipo_reserva; Type: TYPE; Schema: recepcion; Owner: postgres
--

CREATE TYPE recepcion.enum_tipo_reserva AS ENUM (
    'NORMAL',
    'DELEGACION',
    'ESPECIAL'
);


ALTER TYPE recepcion.enum_tipo_reserva OWNER TO postgres;

--
-- TOC entry 562 (class 1255 OID 66122)
-- Name: fn_actualizar_updated_at(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_actualizar_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  NEW.updated_at := CURRENT_TIMESTAMP;
  RETURN NEW;
END;
$$;


ALTER FUNCTION contabilidad.fn_actualizar_updated_at() OWNER TO postgres;

--
-- TOC entry 514 (class 1255 OID 66148)
-- Name: fn_auditoria_solo_insert(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_auditoria_solo_insert() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN RAISE EXCEPTION 'La auditoría es inmutable: no se permite UPDATE ni DELETE'; END $$;


ALTER FUNCTION contabilidad.fn_auditoria_solo_insert() OWNER TO postgres;

--
-- TOC entry 569 (class 1255 OID 66144)
-- Name: fn_proteger_asiento_contabilizado(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_proteger_asiento_contabilizado() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE v_estado estado_asiento_enum;
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF OLD.estado = 'CONTABILIZADO' THEN RAISE EXCEPTION 'No se puede eliminar un asiento contabilizado'; END IF;
    RETURN OLD;
  END IF;
  IF OLD.estado = 'CONTABILIZADO' THEN RAISE EXCEPTION 'No se puede modificar un asiento contabilizado; use reverso o ajuste'; END IF;
  RETURN NEW;
END $$;


ALTER FUNCTION contabilidad.fn_proteger_asiento_contabilizado() OWNER TO postgres;

--
-- TOC entry 503 (class 1255 OID 66146)
-- Name: fn_proteger_detalle_asiento_contabilizado(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_proteger_detalle_asiento_contabilizado() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_asiento INTEGER;
  v_estado contabilidad.estado_asiento_enum;
BEGIN
  v_asiento := CASE WHEN TG_OP = 'DELETE' THEN OLD.asiento_id ELSE NEW.asiento_id END;

  SELECT ac.estado
    INTO v_estado
    FROM contabilidad.asiento_contable AS ac
   WHERE ac.asiento_id = v_asiento;

  IF v_estado = 'CONTABILIZADO' THEN
    RAISE EXCEPTION 'No se pueden modificar detalles de un asiento contabilizado';
  END IF;

  IF TG_OP = 'DELETE' THEN
    RETURN OLD;
  END IF;
  RETURN NEW;
END $$;


ALTER FUNCTION contabilidad.fn_proteger_detalle_asiento_contabilizado() OWNER TO postgres;

--
-- TOC entry 546 (class 1255 OID 66135)
-- Name: fn_validar_cuenta_tesoreria(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_validar_cuenta_tesoreria() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_tipo contabilidad.tipo_cuenta_enum;
    v_naturaleza contabilidad.naturaleza_cuenta_enum;
    v_acepta BOOLEAN;
BEGIN
    SELECT
        tipo_cuenta,
        naturaleza,
        acepta_movimientos
    INTO
        v_tipo,
        v_naturaleza,
        v_acepta
    FROM contabilidad.plan_cuenta
    WHERE cuenta_id = NEW.cuenta_contable_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'La cuenta contable asociada no existe';
    END IF;

    IF v_naturaleza <> 'DEUDORA'
       OR NOT v_acepta
       OR v_tipo <> 'ACTIVO' THEN

        RAISE EXCEPTION
            'La cuenta de tesorería debe ser una cuenta ACTIVO, DEUDORA y aceptar movimientos';
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION contabilidad.fn_validar_cuenta_tesoreria() OWNER TO postgres;

--
-- TOC entry 744 (class 1255 OID 66137)
-- Name: fn_validar_especializacion_tesoreria(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_validar_especializacion_tesoreria() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_tipo contabilidad.tipo_tesoreria_enum;
BEGIN
    SELECT ct.tipo
    INTO v_tipo
    FROM contabilidad.cuenta_tesoreria ct
    WHERE ct.cuenta_tesoreria_id = NEW.cuenta_tesoreria_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'La cuenta de tesorería asociada no existe';
    END IF;

    IF TG_TABLE_NAME = 'caja' AND v_tipo <> 'CAJA' THEN
        RAISE EXCEPTION
            'La especialización caja requiere cuenta de tesorería tipo CAJA';
    END IF;

    IF TG_TABLE_NAME = 'cuenta_bancaria' AND v_tipo <> 'BANCO' THEN
        RAISE EXCEPTION
            'La especialización bancaria requiere cuenta de tesorería tipo BANCO';
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION contabilidad.fn_validar_especializacion_tesoreria() OWNER TO postgres;

--
-- TOC entry 516 (class 1255 OID 66140)
-- Name: fn_validar_moneda_bancaria(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_validar_moneda_bancaria() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_moneda VARCHAR(3);
BEGIN
    SELECT ct.moneda
    INTO v_moneda
    FROM contabilidad.cuenta_tesoreria ct
    WHERE ct.cuenta_tesoreria_id = NEW.cuenta_tesoreria_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'La cuenta de tesorería indicada no existe.';
    END IF;

    IF NEW.moneda <> v_moneda THEN
        RAISE EXCEPTION
            'La moneda de la cuenta bancaria (%) no coincide con la cuenta de tesorería (%).',
            NEW.moneda,
            v_moneda;
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION contabilidad.fn_validar_moneda_bancaria() OWNER TO postgres;

--
-- TOC entry 749 (class 1255 OID 66142)
-- Name: fn_validar_movimiento_tesoreria(); Type: FUNCTION; Schema: contabilidad; Owner: postgres
--

CREATE FUNCTION contabilidad.fn_validar_movimiento_tesoreria() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_tipo contabilidad.tipo_tesoreria_enum;
    v_metodo VARCHAR(30);
    v_estado_apertura contabilidad.estado_apertura_caja_enum;
BEGIN

    -- 1. CONSULTAR TIPO DE CUENTA DE TESORERÍA
    SELECT ct.tipo
    INTO v_tipo
    FROM contabilidad.cuenta_tesoreria ct
    WHERE ct.cuenta_tesoreria_id = NEW.cuenta_tesoreria_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'La cuenta de tesorería indicada no existe.';
    END IF;

    -- 2. CONSULTAR MÉTODO DE PAGO
    IF NEW.metodo_pago_id IS NOT NULL THEN

        SELECT mp.codigo
        INTO v_metodo
        FROM recepcion.metodo_pago mp
        WHERE mp.metodo_pago_id = NEW.metodo_pago_id;

    END IF;

    -- 3. VALIDAR MOVIMIENTOS DE CAJA
    IF v_tipo = 'CAJA' THEN

        IF NEW.apertura_id IS NULL THEN
            RAISE EXCEPTION
                'Todo movimiento de caja física requiere apertura.';
        END IF;

        SELECT ac.estado
        INTO v_estado_apertura
        FROM contabilidad.apertura_caja ac
        WHERE ac.apertura_id = NEW.apertura_id;

        IF v_estado_apertura IS DISTINCT FROM 'ABIERTA' THEN
            RAISE EXCEPTION
                'La apertura asociada no está abierta.';
        END IF;

    -- 4. VALIDAR MOVIMIENTOS BANCARIOS
    ELSIF v_tipo = 'BANCO' THEN

        IF NEW.apertura_id IS NOT NULL
           AND v_metodo IS DISTINCT FROM 'QR' THEN

            RAISE EXCEPTION
                'Solo los movimientos QR pueden vincularse a una apertura para control del turno.';

        END IF;

        IF NEW.apertura_id IS NOT NULL THEN

            SELECT ac.estado
            INTO v_estado_apertura
            FROM contabilidad.apertura_caja ac
            WHERE ac.apertura_id = NEW.apertura_id;

            IF v_estado_apertura IS DISTINCT FROM 'ABIERTA' THEN
                RAISE EXCEPTION
                    'La apertura QR asociada no está abierta.';
            END IF;

        END IF;

    END IF;

    -- 5. VALIDAR REFERENCIA DEL MÉTODO DE PAGO
    IF NEW.estado = 'CONFIRMADO'
       AND NEW.metodo_pago_id IS NOT NULL
       AND NEW.referencia IS NULL THEN

        IF EXISTS (
            SELECT 1
            FROM recepcion.metodo_pago mp
            WHERE mp.metodo_pago_id = NEW.metodo_pago_id
              AND mp.requiere_referencia = TRUE
        ) THEN

            RAISE EXCEPTION
                'El método de pago requiere referencia.';

        END IF;

    END IF;

    RETURN NEW;

END;
$$;


ALTER FUNCTION contabilidad.fn_validar_movimiento_tesoreria() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 231 (class 1259 OID 63440)
-- Name: imagen; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.imagen (
    imagen_id integer NOT NULL,
    persona_id integer NOT NULL,
    tipo character varying(100),
    nombre character varying(255),
    url text NOT NULL,
    prioridad integer NOT NULL,
    CONSTRAINT imagen_prioridad_check CHECK ((prioridad > 0))
);


ALTER TABLE comun.imagen OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 63439)
-- Name: imagen_imagen_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.imagen_imagen_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.imagen_imagen_id_seq OWNER TO postgres;

--
-- TOC entry 7934 (class 0 OID 0)
-- Dependencies: 230
-- Name: imagen_imagen_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.imagen_imagen_id_seq OWNED BY comun.imagen.imagen_id;


--
-- TOC entry 241 (class 1259 OID 63546)
-- Name: permiso; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.permiso (
    permiso_id integer NOT NULL,
    codigo character varying(100) NOT NULL,
    nombre character varying(150) NOT NULL,
    modulo character varying(100) NOT NULL,
    descripcion text,
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE comun.permiso OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 63545)
-- Name: permiso_permiso_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.permiso_permiso_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.permiso_permiso_id_seq OWNER TO postgres;

--
-- TOC entry 7935 (class 0 OID 0)
-- Dependencies: 240
-- Name: permiso_permiso_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.permiso_permiso_id_seq OWNED BY comun.permiso.permiso_id;


--
-- TOC entry 229 (class 1259 OID 63422)
-- Name: persona; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.persona (
    persona_id integer NOT NULL,
    nombres character varying(120) NOT NULL,
    apellidos character varying(120),
    tipo_documento comun.enum_tipo_documento DEFAULT 'CARNET_IDENTIDAD'::comun.enum_tipo_documento,
    numero_documento character varying(40),
    expedicion character varying(10),
    fecha_nacimiento date,
    telefono character varying(40),
    email character varying(160),
    direccion text,
    estado_civil character varying(50),
    razon_social character varying(255),
    numero_nit character varying(50),
    profesion character varying(255),
    procedencia character varying(255),
    visita character varying(255),
    tipo comun.enum_tipo_persona DEFAULT 'NORMAL'::comun.enum_tipo_persona,
    observaciones text,
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE comun.persona OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 63421)
-- Name: persona_persona_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.persona_persona_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.persona_persona_id_seq OWNER TO postgres;

--
-- TOC entry 7936 (class 0 OID 0)
-- Dependencies: 228
-- Name: persona_persona_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.persona_persona_id_seq OWNED BY comun.persona.persona_id;


--
-- TOC entry 474 (class 1259 OID 67402)
-- Name: recuperacion_password; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.recuperacion_password (
    recuperacion_password_id integer NOT NULL,
    usuario_id integer NOT NULL,
    token_hash character(64) NOT NULL,
    fecha_expiracion timestamp with time zone NOT NULL,
    utilizado_en timestamp with time zone,
    revocado_en timestamp with time zone,
    ip_solicitud inet,
    user_agent character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_recuperacion_password_estado CHECK (((utilizado_en IS NULL) OR (revocado_en IS NULL)))
);


ALTER TABLE comun.recuperacion_password OWNER TO postgres;

--
-- TOC entry 473 (class 1259 OID 67401)
-- Name: recuperacion_password_recuperacion_password_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.recuperacion_password_recuperacion_password_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.recuperacion_password_recuperacion_password_id_seq OWNER TO postgres;

--
-- TOC entry 7937 (class 0 OID 0)
-- Dependencies: 473
-- Name: recuperacion_password_recuperacion_password_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.recuperacion_password_recuperacion_password_id_seq OWNED BY comun.recuperacion_password.recuperacion_password_id;


--
-- TOC entry 237 (class 1259 OID 63506)
-- Name: rol; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.rol (
    rol_id integer NOT NULL,
    codigo character varying(50) NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    activo boolean DEFAULT true NOT NULL
);


ALTER TABLE comun.rol OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 63565)
-- Name: rol_permiso; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.rol_permiso (
    rol_permiso_id integer NOT NULL,
    rol_id integer NOT NULL,
    permiso_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE comun.rol_permiso OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 63564)
-- Name: rol_permiso_rol_permiso_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.rol_permiso_rol_permiso_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.rol_permiso_rol_permiso_id_seq OWNER TO postgres;

--
-- TOC entry 7938 (class 0 OID 0)
-- Dependencies: 242
-- Name: rol_permiso_rol_permiso_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.rol_permiso_rol_permiso_id_seq OWNED BY comun.rol_permiso.rol_permiso_id;


--
-- TOC entry 236 (class 1259 OID 63505)
-- Name: rol_rol_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.rol_rol_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.rol_rol_id_seq OWNER TO postgres;

--
-- TOC entry 7939 (class 0 OID 0)
-- Dependencies: 236
-- Name: rol_rol_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.rol_rol_id_seq OWNED BY comun.rol.rol_id;


--
-- TOC entry 235 (class 1259 OID 63486)
-- Name: sesion_usuario; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.sesion_usuario (
    sesion_id integer NOT NULL,
    usuario_id integer NOT NULL,
    token_hash character(64) NOT NULL,
    dispositivo character varying(255),
    fecha_expiracion timestamp with time zone NOT NULL,
    ultimo_uso timestamp with time zone,
    revocado_en timestamp with time zone,
    motivo_revocacion character varying(150),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE comun.sesion_usuario OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 63485)
-- Name: sesion_usuario_sesion_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.sesion_usuario_sesion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.sesion_usuario_sesion_id_seq OWNER TO postgres;

--
-- TOC entry 7940 (class 0 OID 0)
-- Dependencies: 234
-- Name: sesion_usuario_sesion_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.sesion_usuario_sesion_id_seq OWNED BY comun.sesion_usuario.sesion_id;


--
-- TOC entry 233 (class 1259 OID 63459)
-- Name: usuario; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.usuario (
    usuario_id integer NOT NULL,
    persona_id integer NOT NULL,
    username character varying(80) NOT NULL,
    password text,
    activo boolean DEFAULT true NOT NULL,
    ultimo_acceso timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE comun.usuario OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 63522)
-- Name: usuario_rol; Type: TABLE; Schema: comun; Owner: postgres
--

CREATE TABLE comun.usuario_rol (
    usuario_rol_id integer NOT NULL,
    usuario_id integer NOT NULL,
    rol_id integer NOT NULL,
    asignado_en timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE comun.usuario_rol OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 63521)
-- Name: usuario_rol_usuario_rol_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.usuario_rol_usuario_rol_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.usuario_rol_usuario_rol_id_seq OWNER TO postgres;

--
-- TOC entry 7941 (class 0 OID 0)
-- Dependencies: 238
-- Name: usuario_rol_usuario_rol_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.usuario_rol_usuario_rol_id_seq OWNED BY comun.usuario_rol.usuario_rol_id;


--
-- TOC entry 232 (class 1259 OID 63458)
-- Name: usuario_usuario_id_seq; Type: SEQUENCE; Schema: comun; Owner: postgres
--

CREATE SEQUENCE comun.usuario_usuario_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE comun.usuario_usuario_id_seq OWNER TO postgres;

--
-- TOC entry 7942 (class 0 OID 0)
-- Dependencies: 232
-- Name: usuario_usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: comun; Owner: postgres
--

ALTER SEQUENCE comun.usuario_usuario_id_seq OWNED BY comun.usuario.usuario_id;


--
-- TOC entry 388 (class 1259 OID 65773)
-- Name: apertura_caja; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.apertura_caja (
    apertura_id integer NOT NULL,
    caja_id integer NOT NULL,
    usuario_id integer NOT NULL,
    usuario_entrega_id integer,
    apertura_anterior_id integer,
    fecha_apertura timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_cierre timestamp with time zone,
    monto_inicial numeric(14,2) DEFAULT 0 NOT NULL,
    monto_esperado numeric(14,2),
    monto_contado numeric(14,2),
    diferencia numeric(14,2),
    monto_inicial_qr numeric(14,2) DEFAULT 0 NOT NULL,
    monto_esperado_qr numeric(14,2),
    monto_contado_qr numeric(14,2),
    diferencia_qr numeric(14,2),
    observaciones text,
    estado contabilidad.estado_apertura_caja_enum DEFAULT 'ABIERTA'::contabilidad.estado_apertura_caja_enum NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    cuenta_bancaria_qr_id integer,
    CONSTRAINT apertura_caja_check CHECK (((fecha_cierre IS NULL) OR (fecha_cierre >= fecha_apertura))),
    CONSTRAINT apertura_caja_check1 CHECK ((((estado = 'ABIERTA'::contabilidad.estado_apertura_caja_enum) AND (fecha_cierre IS NULL)) OR ((estado = 'CERRADA'::contabilidad.estado_apertura_caja_enum) AND (fecha_cierre IS NOT NULL)) OR (estado = 'ANULADA'::contabilidad.estado_apertura_caja_enum))),
    CONSTRAINT apertura_caja_check2 CHECK (((apertura_anterior_id IS NULL) OR (apertura_anterior_id <> apertura_id))),
    CONSTRAINT apertura_caja_monto_contado_check CHECK (((monto_contado IS NULL) OR (monto_contado >= (0)::numeric))),
    CONSTRAINT apertura_caja_monto_contado_qr_check CHECK (((monto_contado_qr IS NULL) OR (monto_contado_qr >= (0)::numeric))),
    CONSTRAINT apertura_caja_monto_esperado_check CHECK (((monto_esperado IS NULL) OR (monto_esperado >= (0)::numeric))),
    CONSTRAINT apertura_caja_monto_esperado_qr_check CHECK (((monto_esperado_qr IS NULL) OR (monto_esperado_qr >= (0)::numeric))),
    CONSTRAINT apertura_caja_monto_inicial_check CHECK ((monto_inicial >= (0)::numeric)),
    CONSTRAINT apertura_caja_monto_inicial_qr_check CHECK ((monto_inicial_qr >= (0)::numeric))
);


ALTER TABLE contabilidad.apertura_caja OWNER TO postgres;

--
-- TOC entry 387 (class 1259 OID 65772)
-- Name: apertura_caja_apertura_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.apertura_caja_apertura_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.apertura_caja_apertura_id_seq OWNER TO postgres;

--
-- TOC entry 7943 (class 0 OID 0)
-- Dependencies: 387
-- Name: apertura_caja_apertura_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.apertura_caja_apertura_id_seq OWNED BY contabilidad.apertura_caja.apertura_id;


--
-- TOC entry 380 (class 1259 OID 65661)
-- Name: apertura_contable; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.apertura_contable (
    apertura_contable_id integer NOT NULL,
    periodo_id integer NOT NULL,
    asiento_id integer NOT NULL,
    fecha_apertura date NOT NULL,
    tipo_apertura contabilidad.tipo_apertura_enum NOT NULL,
    descripcion text,
    usuario_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE contabilidad.apertura_contable OWNER TO postgres;

--
-- TOC entry 379 (class 1259 OID 65660)
-- Name: apertura_contable_apertura_contable_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.apertura_contable_apertura_contable_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.apertura_contable_apertura_contable_id_seq OWNER TO postgres;

--
-- TOC entry 7944 (class 0 OID 0)
-- Dependencies: 379
-- Name: apertura_contable_apertura_contable_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.apertura_contable_apertura_contable_id_seq OWNED BY contabilidad.apertura_contable.apertura_contable_id;


--
-- TOC entry 376 (class 1259 OID 65575)
-- Name: asiento_contable; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.asiento_contable (
    asiento_id integer NOT NULL,
    periodo_id integer NOT NULL,
    regla_id integer,
    regla_version integer,
    numero_asiento integer NOT NULL,
    fecha_contable date NOT NULL,
    tipo_asiento contabilidad.tipo_asiento_enum DEFAULT 'NORMAL'::contabilidad.tipo_asiento_enum NOT NULL,
    descripcion text,
    estado contabilidad.estado_asiento_enum DEFAULT 'BORRADOR'::contabilidad.estado_asiento_enum NOT NULL,
    usuario_id integer NOT NULL,
    fecha_contabilizacion timestamp with time zone,
    asiento_referencia_id integer,
    -- Trazabilidad del evento operativo que genero el asiento
    fecha_origen date,
    origen_tipo character varying(50),
    origen_id character varying(100),
    -- Evita generar dos veces el mismo asiento desde el backend
    idempotency_key character varying(150),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT asiento_contable_check CHECK ((((regla_id IS NULL) AND (regla_version IS NULL)) OR ((regla_id IS NOT NULL) AND (regla_version IS NOT NULL)))),
    CONSTRAINT asiento_contable_check1 CHECK (((estado <> 'CONTABILIZADO'::contabilidad.estado_asiento_enum) OR (fecha_contabilizacion IS NOT NULL))),
    CONSTRAINT asiento_contable_numero_asiento_check CHECK ((numero_asiento > 0)),
    CONSTRAINT asiento_contable_regla_version_check CHECK (((regla_version IS NULL) OR (regla_version > 0))),
    CONSTRAINT ck_asiento_origen_completo CHECK (
        (origen_tipo IS NULL AND origen_id IS NULL) OR
        (origen_tipo IS NOT NULL AND btrim(origen_tipo) <> '' AND origen_id IS NOT NULL AND btrim(origen_id) <> '')
    ),
    CONSTRAINT ck_asiento_idempotency_no_vacia CHECK (
        idempotency_key IS NULL OR btrim(idempotency_key) <> ''
    )
);


ALTER TABLE contabilidad.asiento_contable OWNER TO postgres;

--
-- TOC entry 375 (class 1259 OID 65574)
-- Name: asiento_contable_asiento_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.asiento_contable_asiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.asiento_contable_asiento_id_seq OWNER TO postgres;

--
-- TOC entry 7945 (class 0 OID 0)
-- Dependencies: 375
-- Name: asiento_contable_asiento_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.asiento_contable_asiento_id_seq OWNED BY contabilidad.asiento_contable.asiento_id;


--
-- TOC entry 378 (class 1259 OID 65623)
-- Name: asiento_detalle; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.asiento_detalle (
    asiento_detalle_id integer NOT NULL,
    asiento_id integer NOT NULL,
    cuenta_id integer NOT NULL,
    centro_costo_id integer,
    numero_linea smallint NOT NULL,
    descripcion character varying(200),
    debe numeric(14,2) DEFAULT 0 NOT NULL,
    haber numeric(14,2) DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT asiento_detalle_check CHECK ((((debe > (0)::numeric) AND (haber = (0)::numeric)) OR ((haber > (0)::numeric) AND (debe = (0)::numeric)))),
    CONSTRAINT asiento_detalle_debe_check CHECK ((debe >= (0)::numeric)),
    CONSTRAINT asiento_detalle_haber_check CHECK ((haber >= (0)::numeric)),
    CONSTRAINT asiento_detalle_numero_linea_check CHECK ((numero_linea > 0))
);


ALTER TABLE contabilidad.asiento_detalle OWNER TO postgres;

--
-- TOC entry 377 (class 1259 OID 65622)
-- Name: asiento_detalle_asiento_detalle_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.asiento_detalle_asiento_detalle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.asiento_detalle_asiento_detalle_id_seq OWNER TO postgres;

--
-- TOC entry 7946 (class 0 OID 0)
-- Dependencies: 377
-- Name: asiento_detalle_asiento_detalle_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.asiento_detalle_asiento_detalle_id_seq OWNED BY contabilidad.asiento_detalle.asiento_detalle_id;


--
-- TOC entry 406 (class 1259 OID 66103)
-- Name: auditoria_contable; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.auditoria_contable (
    auditoria_id integer NOT NULL,
    usuario_id integer,
    tabla_afectada character varying(100) NOT NULL,
    registro_id character varying(100) NOT NULL,
    accion contabilidad.accion_auditoria_enum NOT NULL,
    datos_anteriores jsonb,
    datos_nuevos jsonb,
    motivo text,
    fecha_accion timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ip_origen character varying(60),
    identificador_operacion character varying(150)
);


ALTER TABLE contabilidad.auditoria_contable OWNER TO postgres;

--
-- TOC entry 405 (class 1259 OID 66102)
-- Name: auditoria_contable_auditoria_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.auditoria_contable_auditoria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.auditoria_contable_auditoria_id_seq OWNER TO postgres;

--
-- TOC entry 7947 (class 0 OID 0)
-- Dependencies: 405
-- Name: auditoria_contable_auditoria_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.auditoria_contable_auditoria_id_seq OWNED BY contabilidad.auditoria_contable.auditoria_id;


--
-- TOC entry 384 (class 1259 OID 65719)
-- Name: caja; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.caja (
    caja_id integer NOT NULL,
    cuenta_tesoreria_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    ubicacion character varying(150),
    fondo_referencia numeric(14,2) DEFAULT 0 NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT caja_fondo_referencia_check CHECK ((fondo_referencia >= (0)::numeric))
);


ALTER TABLE contabilidad.caja OWNER TO postgres;

--
-- TOC entry 383 (class 1259 OID 65718)
-- Name: caja_caja_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.caja_caja_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.caja_caja_id_seq OWNER TO postgres;

--
-- TOC entry 7948 (class 0 OID 0)
-- Dependencies: 383
-- Name: caja_caja_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.caja_caja_id_seq OWNED BY contabilidad.caja.caja_id;


--
-- TOC entry 396 (class 1259 OID 65937)
-- Name: categoria_gasto; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.categoria_gasto (
    categoria_gasto_id integer NOT NULL,
    codigo character varying(30) NOT NULL,
    nombre character varying(120) NOT NULL,
    cuenta_contable_id integer NOT NULL,
    descripcion text,
    activo boolean DEFAULT true NOT NULL
);


ALTER TABLE contabilidad.categoria_gasto OWNER TO postgres;

--
-- TOC entry 395 (class 1259 OID 65936)
-- Name: categoria_gasto_categoria_gasto_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.categoria_gasto_categoria_gasto_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.categoria_gasto_categoria_gasto_id_seq OWNER TO postgres;

--
-- TOC entry 7949 (class 0 OID 0)
-- Dependencies: 395
-- Name: categoria_gasto_categoria_gasto_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.categoria_gasto_categoria_gasto_id_seq OWNED BY contabilidad.categoria_gasto.categoria_gasto_id;


--
-- TOC entry 394 (class 1259 OID 65915)
-- Name: categoria_ingreso; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.categoria_ingreso (
    categoria_ingreso_id integer NOT NULL,
    codigo character varying(30) NOT NULL,
    nombre character varying(120) NOT NULL,
    cuenta_contable_id integer NOT NULL,
    descripcion text,
    activo boolean DEFAULT true NOT NULL
);


ALTER TABLE contabilidad.categoria_ingreso OWNER TO postgres;

--
-- TOC entry 393 (class 1259 OID 65914)
-- Name: categoria_ingreso_categoria_ingreso_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.categoria_ingreso_categoria_ingreso_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.categoria_ingreso_categoria_ingreso_id_seq OWNER TO postgres;

--
-- TOC entry 7950 (class 0 OID 0)
-- Dependencies: 393
-- Name: categoria_ingreso_categoria_ingreso_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.categoria_ingreso_categoria_ingreso_id_seq OWNED BY contabilidad.categoria_ingreso.categoria_ingreso_id;


--
-- TOC entry 370 (class 1259 OID 65489)
-- Name: centro_costo; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.centro_costo (
    centro_costo_id integer NOT NULL,
    centro_padre_id integer,
    codigo character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    activo boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT centro_costo_check CHECK (((centro_padre_id IS NULL) OR (centro_padre_id <> centro_costo_id)))
);


ALTER TABLE contabilidad.centro_costo OWNER TO postgres;

--
-- TOC entry 369 (class 1259 OID 65488)
-- Name: centro_costo_centro_costo_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.centro_costo_centro_costo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.centro_costo_centro_costo_id_seq OWNER TO postgres;

--
-- TOC entry 7951 (class 0 OID 0)
-- Dependencies: 369
-- Name: centro_costo_centro_costo_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.centro_costo_centro_costo_id_seq OWNED BY contabilidad.centro_costo.centro_costo_id;


--
-- TOC entry 402 (class 1259 OID 66038)
-- Name: conciliacion_bancaria; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.conciliacion_bancaria (
    conciliacion_id integer NOT NULL,
    cuenta_bancaria_id integer NOT NULL,
    periodo_id integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    saldo_inicial_extracto numeric(14,2) NOT NULL,
    saldo_final_extracto numeric(14,2) NOT NULL,
    saldo_sistema numeric(14,2) NOT NULL,
    diferencia numeric(14,2) NOT NULL,
    estado contabilidad.estado_conciliacion_enum DEFAULT 'EN_PROCESO'::contabilidad.estado_conciliacion_enum NOT NULL,
    usuario_id integer NOT NULL,
    fecha_cierre timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT conciliacion_bancaria_check CHECK ((fecha_inicio <= fecha_fin)),
    CONSTRAINT conciliacion_bancaria_check1 CHECK (((estado <> 'CERRADA'::contabilidad.estado_conciliacion_enum) OR (fecha_cierre IS NOT NULL)))
);


ALTER TABLE contabilidad.conciliacion_bancaria OWNER TO postgres;

--
-- TOC entry 401 (class 1259 OID 66037)
-- Name: conciliacion_bancaria_conciliacion_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.conciliacion_bancaria_conciliacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.conciliacion_bancaria_conciliacion_id_seq OWNER TO postgres;

--
-- TOC entry 7952 (class 0 OID 0)
-- Dependencies: 401
-- Name: conciliacion_bancaria_conciliacion_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.conciliacion_bancaria_conciliacion_id_seq OWNED BY contabilidad.conciliacion_bancaria.conciliacion_id;


--
-- TOC entry 404 (class 1259 OID 66076)
-- Name: conciliacion_detalle; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.conciliacion_detalle (
    conciliacion_detalle_id integer NOT NULL,
    conciliacion_id integer NOT NULL,
    movimiento_id integer,
    fecha_extracto date NOT NULL,
    descripcion_extracto text,
    importe_extracto numeric(14,2) NOT NULL,
    referencia_extracto character varying(150),
    estado contabilidad.estado_conciliacion_detalle_enum DEFAULT 'PENDIENTE'::contabilidad.estado_conciliacion_detalle_enum NOT NULL,
    observacion text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE contabilidad.conciliacion_detalle OWNER TO postgres;

--
-- TOC entry 403 (class 1259 OID 66075)
-- Name: conciliacion_detalle_conciliacion_detalle_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.conciliacion_detalle_conciliacion_detalle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.conciliacion_detalle_conciliacion_detalle_id_seq OWNER TO postgres;

--
-- TOC entry 7953 (class 0 OID 0)
-- Dependencies: 403
-- Name: conciliacion_detalle_conciliacion_detalle_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.conciliacion_detalle_conciliacion_detalle_id_seq OWNED BY contabilidad.conciliacion_detalle.conciliacion_detalle_id;


--
-- TOC entry 487 (class 1259 OID 83953)
-- Name: configuracion_caja; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.configuracion_caja (
    configuracion_caja_id integer NOT NULL,
    cuenta_bancaria_qr_id integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_por_usuario_id integer,
    actualizado_por_usuario_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE contabilidad.configuracion_caja OWNER TO postgres;

--
-- TOC entry 486 (class 1259 OID 83952)
-- Name: configuracion_caja_configuracion_caja_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.configuracion_caja_configuracion_caja_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.configuracion_caja_configuracion_caja_id_seq OWNER TO postgres;

--
-- TOC entry 7954 (class 0 OID 0)
-- Dependencies: 486
-- Name: configuracion_caja_configuracion_caja_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.configuracion_caja_configuracion_caja_id_seq OWNED BY contabilidad.configuracion_caja.configuracion_caja_id;


--
-- TOC entry 386 (class 1259 OID 65745)
-- Name: cuenta_bancaria; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.cuenta_bancaria (
    cuenta_bancaria_id integer NOT NULL,
    cuenta_tesoreria_id integer NOT NULL,
    banco character varying(100) NOT NULL,
    numero_cuenta character varying(50) NOT NULL,
    titular character varying(150) NOT NULL,
    tipo_cuenta contabilidad.tipo_cuenta_bancaria_enum NOT NULL,
    moneda character varying(3) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT cuenta_bancaria_moneda_check CHECK (((moneda)::text ~ '^[A-Z]{3}$'::text))
);


ALTER TABLE contabilidad.cuenta_bancaria OWNER TO postgres;

--
-- TOC entry 385 (class 1259 OID 65744)
-- Name: cuenta_bancaria_cuenta_bancaria_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.cuenta_bancaria_cuenta_bancaria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.cuenta_bancaria_cuenta_bancaria_id_seq OWNER TO postgres;

--
-- TOC entry 7955 (class 0 OID 0)
-- Dependencies: 385
-- Name: cuenta_bancaria_cuenta_bancaria_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.cuenta_bancaria_cuenta_bancaria_id_seq OWNED BY contabilidad.cuenta_bancaria.cuenta_bancaria_id;


--
-- TOC entry 382 (class 1259 OID 65695)
-- Name: cuenta_tesoreria; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.cuenta_tesoreria (
    cuenta_tesoreria_id integer NOT NULL,
    cuenta_contable_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    tipo contabilidad.tipo_tesoreria_enum NOT NULL,
    moneda character varying(3) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT cuenta_tesoreria_moneda_check CHECK (((moneda)::text ~ '^[A-Z]{3}$'::text))
);


ALTER TABLE contabilidad.cuenta_tesoreria OWNER TO postgres;

--
-- TOC entry 381 (class 1259 OID 65694)
-- Name: cuenta_tesoreria_cuenta_tesoreria_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.cuenta_tesoreria_cuenta_tesoreria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.cuenta_tesoreria_cuenta_tesoreria_id_seq OWNER TO postgres;

--
-- TOC entry 7956 (class 0 OID 0)
-- Dependencies: 381
-- Name: cuenta_tesoreria_cuenta_tesoreria_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.cuenta_tesoreria_cuenta_tesoreria_id_seq OWNED BY contabilidad.cuenta_tesoreria.cuenta_tesoreria_id;


--
-- TOC entry 398 (class 1259 OID 65959)
-- Name: gasto; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.gasto (
    gasto_id integer NOT NULL,
    proveedor_id integer,
    categoria_gasto_id integer NOT NULL,
    fecha_gasto date NOT NULL,
    descripcion text NOT NULL,
    importe numeric(14,2) NOT NULL,
    centro_costo_id integer,
    asiento_id integer,
    estado contabilidad.estado_gasto_enum DEFAULT 'REGISTRADO'::contabilidad.estado_gasto_enum NOT NULL,
    usuario_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT gasto_importe_check CHECK ((importe > (0)::numeric))
);


ALTER TABLE contabilidad.gasto OWNER TO postgres;

--
-- TOC entry 397 (class 1259 OID 65958)
-- Name: gasto_gasto_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.gasto_gasto_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.gasto_gasto_id_seq OWNER TO postgres;

--
-- TOC entry 7957 (class 0 OID 0)
-- Dependencies: 397
-- Name: gasto_gasto_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.gasto_gasto_id_seq OWNED BY contabilidad.gasto.gasto_id;


--
-- TOC entry 400 (class 1259 OID 66004)
-- Name: gasto_pago; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.gasto_pago (
    gasto_pago_id integer NOT NULL,
    gasto_id integer NOT NULL,
    movimiento_id integer NOT NULL,
    importe numeric(14,2) NOT NULL,
    fecha_pago timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    estado contabilidad.estado_pago_proveedor_enum DEFAULT 'CONFIRMADO'::contabilidad.estado_pago_proveedor_enum NOT NULL,
    usuario_id integer NOT NULL,
    CONSTRAINT gasto_pago_importe_check CHECK ((importe > (0)::numeric))
);


ALTER TABLE contabilidad.gasto_pago OWNER TO postgres;

--
-- TOC entry 399 (class 1259 OID 66003)
-- Name: gasto_pago_gasto_pago_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.gasto_pago_gasto_pago_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.gasto_pago_gasto_pago_id_seq OWNER TO postgres;

--
-- TOC entry 7958 (class 0 OID 0)
-- Dependencies: 399
-- Name: gasto_pago_gasto_pago_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.gasto_pago_gasto_pago_id_seq OWNED BY contabilidad.gasto_pago.gasto_pago_id;


--
-- TOC entry 392 (class 1259 OID 65867)
-- Name: movimiento_tesoreria; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.movimiento_tesoreria (
    movimiento_id integer NOT NULL,
    cuenta_tesoreria_id integer NOT NULL,
    metodo_pago_id integer,
    apertura_id integer,
    transferencia_id integer,
    tipo_movimiento contabilidad.tipo_movimiento_enum NOT NULL,
    importe numeric(14,2) NOT NULL,
    fecha_movimiento timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    referencia character varying(150),
    descripcion text,
    estado contabilidad.estado_movimiento_enum DEFAULT 'PENDIENTE'::contabilidad.estado_movimiento_enum NOT NULL,
    usuario_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    pago_id integer,
    CONSTRAINT movimiento_tesoreria_importe_check CHECK ((importe > (0)::numeric))
);


ALTER TABLE contabilidad.movimiento_tesoreria OWNER TO postgres;

--
-- TOC entry 391 (class 1259 OID 65866)
-- Name: movimiento_tesoreria_movimiento_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.movimiento_tesoreria_movimiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.movimiento_tesoreria_movimiento_id_seq OWNER TO postgres;

--
-- TOC entry 7959 (class 0 OID 0)
-- Dependencies: 391
-- Name: movimiento_tesoreria_movimiento_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.movimiento_tesoreria_movimiento_id_seq OWNED BY contabilidad.movimiento_tesoreria.movimiento_id;


--
-- TOC entry 368 (class 1259 OID 65459)
-- Name: periodo_contable; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.periodo_contable (
    periodo_id integer NOT NULL,
    nombre character varying(50) NOT NULL,
    anio smallint NOT NULL,
    mes smallint NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado contabilidad.estado_periodo_enum DEFAULT 'ABIERTO'::contabilidad.estado_periodo_enum NOT NULL,
    fecha_cierre timestamp with time zone,
    usuario_cierre_id integer,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT periodo_contable_anio_check CHECK (((anio >= 2000) AND (anio <= 2199))),
    CONSTRAINT periodo_contable_check CHECK ((fecha_inicio <= fecha_fin)),
    CONSTRAINT periodo_contable_check1 CHECK ((((estado = 'ABIERTO'::contabilidad.estado_periodo_enum) AND (fecha_cierre IS NULL)) OR (estado = 'CERRADO'::contabilidad.estado_periodo_enum))),
    CONSTRAINT periodo_contable_mes_check CHECK (((mes >= 1) AND (mes <= 12)))
);


ALTER TABLE contabilidad.periodo_contable OWNER TO postgres;

--
-- TOC entry 367 (class 1259 OID 65458)
-- Name: periodo_contable_periodo_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.periodo_contable_periodo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.periodo_contable_periodo_id_seq OWNER TO postgres;

--
-- TOC entry 7960 (class 0 OID 0)
-- Dependencies: 367
-- Name: periodo_contable_periodo_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.periodo_contable_periodo_id_seq OWNED BY contabilidad.periodo_contable.periodo_id;


--
-- TOC entry 366 (class 1259 OID 65425)
-- Name: plan_cuenta; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.plan_cuenta (
    cuenta_id integer NOT NULL,
    cuenta_padre_id integer,
    codigo character varying(20) NOT NULL,
    nombre character varying(120) NOT NULL,
    tipo_cuenta contabilidad.tipo_cuenta_enum NOT NULL,
    naturaleza contabilidad.naturaleza_cuenta_enum NOT NULL,
    nivel smallint NOT NULL,
    acepta_movimientos boolean DEFAULT false NOT NULL,
    requiere_centro_costo boolean DEFAULT false NOT NULL,
    descripcion text,
    activo boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT plan_cuenta_check CHECK (((cuenta_padre_id IS NULL) OR (cuenta_padre_id <> cuenta_id))),
    CONSTRAINT plan_cuenta_nivel_check CHECK ((nivel > 0))
);


ALTER TABLE contabilidad.plan_cuenta OWNER TO postgres;

--
-- TOC entry 365 (class 1259 OID 65424)
-- Name: plan_cuenta_cuenta_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.plan_cuenta_cuenta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.plan_cuenta_cuenta_id_seq OWNER TO postgres;

--
-- TOC entry 7961 (class 0 OID 0)
-- Dependencies: 365
-- Name: plan_cuenta_cuenta_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.plan_cuenta_cuenta_id_seq OWNED BY contabilidad.plan_cuenta.cuenta_id;


--
-- TOC entry 372 (class 1259 OID 65515)
-- Name: regla_contable; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.regla_contable (
    regla_id integer NOT NULL,
    codigo_evento character varying(50) NOT NULL,
    nombre character varying(120) NOT NULL,
    descripcion text,
    tipo_operacion contabilidad.tipo_operacion_enum NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT regla_contable_version_check CHECK ((version > 0))
);


ALTER TABLE contabilidad.regla_contable OWNER TO postgres;

--
-- TOC entry 374 (class 1259 OID 65539)
-- Name: regla_contable_detalle; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.regla_contable_detalle (
    regla_detalle_id integer NOT NULL,
    regla_id integer NOT NULL,
    cuenta_id integer NOT NULL,
    lado contabilidad.lado_asiento_enum NOT NULL,
    orden smallint NOT NULL,
    base_calculo contabilidad.base_calculo_enum NOT NULL,
    porcentaje numeric(7,4),
    condicion jsonb,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT regla_contable_detalle_check CHECK ((((base_calculo = 'PORCENTAJE'::contabilidad.base_calculo_enum) AND (porcentaje IS NOT NULL)) OR (base_calculo <> 'PORCENTAJE'::contabilidad.base_calculo_enum))),
    CONSTRAINT regla_contable_detalle_orden_check CHECK ((orden > 0)),
    CONSTRAINT regla_contable_detalle_porcentaje_check CHECK (((porcentaje IS NULL) OR ((porcentaje >= (0)::numeric) AND (porcentaje <= (100)::numeric))))
);


ALTER TABLE contabilidad.regla_contable_detalle OWNER TO postgres;

--
-- TOC entry 373 (class 1259 OID 65538)
-- Name: regla_contable_detalle_regla_detalle_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.regla_contable_detalle_regla_detalle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.regla_contable_detalle_regla_detalle_id_seq OWNER TO postgres;

--
-- TOC entry 7962 (class 0 OID 0)
-- Dependencies: 373
-- Name: regla_contable_detalle_regla_detalle_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.regla_contable_detalle_regla_detalle_id_seq OWNED BY contabilidad.regla_contable_detalle.regla_detalle_id;


--
-- TOC entry 371 (class 1259 OID 65514)
-- Name: regla_contable_regla_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.regla_contable_regla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.regla_contable_regla_id_seq OWNER TO postgres;

--
-- TOC entry 7963 (class 0 OID 0)
-- Dependencies: 371
-- Name: regla_contable_regla_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.regla_contable_regla_id_seq OWNED BY contabilidad.regla_contable.regla_id;


--
-- TOC entry 390 (class 1259 OID 65826)
-- Name: transferencia; Type: TABLE; Schema: contabilidad; Owner: postgres
--

CREATE TABLE contabilidad.transferencia (
    transferencia_id integer NOT NULL,
    cuenta_origen_id integer NOT NULL,
    cuenta_destino_id integer NOT NULL,
    importe numeric(14,2) NOT NULL,
    fecha_solicitud timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_confirmacion timestamp with time zone,
    motivo text NOT NULL,
    comprobante character varying(150),
    estado contabilidad.estado_transferencia_enum DEFAULT 'PENDIENTE'::contabilidad.estado_transferencia_enum NOT NULL,
    usuario_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT transferencia_check CHECK ((cuenta_origen_id <> cuenta_destino_id)),
    CONSTRAINT transferencia_check1 CHECK ((((estado = 'CONFIRMADA'::contabilidad.estado_transferencia_enum) AND (fecha_confirmacion IS NOT NULL)) OR (estado <> 'CONFIRMADA'::contabilidad.estado_transferencia_enum))),
    CONSTRAINT transferencia_importe_check CHECK ((importe > (0)::numeric))
);


ALTER TABLE contabilidad.transferencia OWNER TO postgres;

--
-- TOC entry 389 (class 1259 OID 65825)
-- Name: transferencia_transferencia_id_seq; Type: SEQUENCE; Schema: contabilidad; Owner: postgres
--

CREATE SEQUENCE contabilidad.transferencia_transferencia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE contabilidad.transferencia_transferencia_id_seq OWNER TO postgres;

--
-- TOC entry 7964 (class 0 OID 0)
-- Dependencies: 389
-- Name: transferencia_transferencia_id_seq; Type: SEQUENCE OWNED BY; Schema: contabilidad; Owner: postgres
--

ALTER SEQUENCE contabilidad.transferencia_transferencia_id_seq OWNED BY contabilidad.transferencia.transferencia_id;


--
-- TOC entry 292 (class 1259 OID 64184)
-- Name: metodo_pago; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.metodo_pago (
    metodo_pago_id integer NOT NULL,
    codigo character varying(30) NOT NULL,
    nombre character varying(80) NOT NULL,
    descripcion text,
    requiere_referencia boolean DEFAULT false NOT NULL,
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_metodo_pago_codigo CHECK ((btrim((codigo)::text) <> ''::text)),
    CONSTRAINT ck_metodo_pago_nombre CHECK ((btrim((nombre)::text) <> ''::text))
);


ALTER TABLE recepcion.metodo_pago OWNER TO postgres;

--
-- TOC entry 485 (class 1259 OID 83855)
-- Name: vw_movimiento_tesoreria_dia_operativo; Type: VIEW; Schema: contabilidad; Owner: postgres
--

CREATE VIEW contabilidad.vw_movimiento_tesoreria_dia_operativo AS
 SELECT mt.movimiento_id,
    (((mt.fecha_movimiento AT TIME ZONE 'America/La_Paz'::text) - '08:00:00'::interval))::date AS fecha_operativa,
    mt.fecha_movimiento,
    mt.cuenta_tesoreria_id,
    ct.nombre AS cuenta_tesoreria,
    ct.tipo AS tipo_cuenta_tesoreria,
    mt.metodo_pago_id,
    mp.codigo AS metodo_pago,
    mt.apertura_id,
    ac.usuario_id AS usuario_turno_id,
    ac.fecha_apertura,
    ac.fecha_cierre,
    ac.estado AS estado_turno,
    mt.pago_id,
    mt.transferencia_id,
    mt.tipo_movimiento,
    mt.importe,
    mt.referencia,
    mt.descripcion,
    mt.estado AS estado_movimiento,
    mt.usuario_id AS usuario_registro_id,
    mt.created_at,
    mt.updated_at
   FROM (((contabilidad.movimiento_tesoreria mt
     JOIN contabilidad.cuenta_tesoreria ct ON ((ct.cuenta_tesoreria_id = mt.cuenta_tesoreria_id)))
     LEFT JOIN recepcion.metodo_pago mp ON ((mp.metodo_pago_id = mt.metodo_pago_id)))
     LEFT JOIN contabilidad.apertura_caja ac ON ((ac.apertura_id = mt.apertura_id)));


ALTER VIEW contabilidad.vw_movimiento_tesoreria_dia_operativo OWNER TO postgres;

--
-- TOC entry 7965 (class 0 OID 0)
-- Dependencies: 485
-- Name: VIEW vw_movimiento_tesoreria_dia_operativo; Type: COMMENT; Schema: contabilidad; Owner: postgres
--

COMMENT ON VIEW contabilidad.vw_movimiento_tesoreria_dia_operativo IS 'Movimientos de tesorería clasificados por día operativo del hotel: 08:00 a 08:00, hora America/La_Paz. Incluye todos los estados y turnos para consulta administrativa.';


--
-- TOC entry 308 (class 1259 OID 64428)
-- Name: almacen; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.almacen (
    almacen_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    codigo character varying(30),
    tipo_almacen inventario.enum_tipo_almacen DEFAULT 'GENERAL'::inventario.enum_tipo_almacen NOT NULL,
    ubicacion character varying(200),
    observacion text,
    estado boolean DEFAULT true NOT NULL,
    fecha_creacion timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_almacen_nombre CHECK ((btrim((nombre)::text) <> ''::text))
);


ALTER TABLE inventario.almacen OWNER TO postgres;

--
-- TOC entry 307 (class 1259 OID 64427)
-- Name: almacen_almacen_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.almacen_almacen_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.almacen_almacen_id_seq OWNER TO postgres;

--
-- TOC entry 7966 (class 0 OID 0)
-- Dependencies: 307
-- Name: almacen_almacen_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.almacen_almacen_id_seq OWNED BY inventario.almacen.almacen_id;


--
-- TOC entry 302 (class 1259 OID 64354)
-- Name: categoria_producto; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.categoria_producto (
    categoria_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion character varying(250),
    estado boolean DEFAULT true NOT NULL,
    fecha_creacion timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_categoria_producto_nombre CHECK ((btrim((nombre)::text) <> ''::text))
);


ALTER TABLE inventario.categoria_producto OWNER TO postgres;

--
-- TOC entry 301 (class 1259 OID 64353)
-- Name: categoria_producto_categoria_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.categoria_producto_categoria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.categoria_producto_categoria_id_seq OWNER TO postgres;

--
-- TOC entry 7967 (class 0 OID 0)
-- Dependencies: 301
-- Name: categoria_producto_categoria_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.categoria_producto_categoria_id_seq OWNED BY inventario.categoria_producto.categoria_id;


--
-- TOC entry 322 (class 1259 OID 64596)
-- Name: compra; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.compra (
    compra_id integer NOT NULL,
    proveedor_id integer NOT NULL,
    fecha_compra timestamp with time zone DEFAULT now() NOT NULL,
    tipo_documento character varying(30) NOT NULL,
    numero_documento character varying(60),
    tiene_factura boolean DEFAULT false NOT NULL,
    fecha_documento date,
    estado inventario.enum_estado_compra DEFAULT 'BORRADOR'::inventario.enum_estado_compra NOT NULL,
    observacion text,
    total_compra numeric(14,2) DEFAULT 0 NOT NULL,
    usuario_id integer,
    CONSTRAINT ck_compra_factura CHECK (((NOT tiene_factura) OR (fecha_documento IS NOT NULL))),
    CONSTRAINT ck_compra_total CHECK ((total_compra >= (0)::numeric))
);


ALTER TABLE inventario.compra OWNER TO postgres;

--
-- TOC entry 321 (class 1259 OID 64595)
-- Name: compra_compra_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.compra_compra_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.compra_compra_id_seq OWNER TO postgres;

--
-- TOC entry 7968 (class 0 OID 0)
-- Dependencies: 321
-- Name: compra_compra_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.compra_compra_id_seq OWNED BY inventario.compra.compra_id;


--
-- TOC entry 346 (class 1259 OID 65028)
-- Name: consumo_interno; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.consumo_interno (
    consumo_interno_id integer NOT NULL,
    almacen_id integer NOT NULL,
    fecha_consumo timestamp with time zone DEFAULT now() NOT NULL,
    area_destino character varying(100) NOT NULL,
    responsable character varying(150),
    motivo text,
    estado inventario.enum_estado_consumo DEFAULT 'BORRADOR'::inventario.enum_estado_consumo NOT NULL,
    movimiento_id integer,
    usuario_id integer,
    CONSTRAINT ck_consumo_interno_area CHECK ((btrim((area_destino)::text) <> ''::text)),
    CONSTRAINT ck_consumo_interno_movimiento CHECK ((((estado = 'CONFIRMADO'::inventario.enum_estado_consumo) AND (movimiento_id IS NOT NULL)) OR (estado <> 'CONFIRMADO'::inventario.enum_estado_consumo)))
);


ALTER TABLE inventario.consumo_interno OWNER TO postgres;

--
-- TOC entry 345 (class 1259 OID 65027)
-- Name: consumo_interno_consumo_interno_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.consumo_interno_consumo_interno_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.consumo_interno_consumo_interno_id_seq OWNER TO postgres;

--
-- TOC entry 7969 (class 0 OID 0)
-- Dependencies: 345
-- Name: consumo_interno_consumo_interno_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.consumo_interno_consumo_interno_id_seq OWNED BY inventario.consumo_interno.consumo_interno_id;


--
-- TOC entry 324 (class 1259 OID 64628)
-- Name: detalle_compra; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_compra (
    detalle_compra_id integer NOT NULL,
    compra_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad_solicitada numeric(14,2) NOT NULL,
    costo_unitario numeric(14,2) NOT NULL,
    subtotal numeric(14,2) NOT NULL,
    observacion text,
    CONSTRAINT ck_detalle_compra_cantidad CHECK ((cantidad_solicitada > (0)::numeric)),
    CONSTRAINT ck_detalle_compra_costo CHECK ((costo_unitario >= (0)::numeric)),
    CONSTRAINT ck_detalle_compra_subtotal CHECK ((subtotal >= (0)::numeric))
);


ALTER TABLE inventario.detalle_compra OWNER TO postgres;

--
-- TOC entry 323 (class 1259 OID 64627)
-- Name: detalle_compra_detalle_compra_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_compra_detalle_compra_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_compra_detalle_compra_id_seq OWNER TO postgres;

--
-- TOC entry 7970 (class 0 OID 0)
-- Dependencies: 323
-- Name: detalle_compra_detalle_compra_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_compra_detalle_compra_id_seq OWNED BY inventario.detalle_compra.detalle_compra_id;


--
-- TOC entry 348 (class 1259 OID 65063)
-- Name: detalle_consumo_interno; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_consumo_interno (
    detalle_consumo_id integer NOT NULL,
    consumo_interno_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad numeric(14,2) NOT NULL,
    costo_unitario numeric(14,2) NOT NULL,
    subtotal numeric(14,2) NOT NULL,
    detalle_movimiento_id integer,
    CONSTRAINT ck_detalle_consumo_cantidad CHECK ((cantidad > (0)::numeric)),
    CONSTRAINT ck_detalle_consumo_valores CHECK (((costo_unitario >= (0)::numeric) AND (subtotal >= (0)::numeric)))
);


ALTER TABLE inventario.detalle_consumo_interno OWNER TO postgres;

--
-- TOC entry 347 (class 1259 OID 65062)
-- Name: detalle_consumo_interno_detalle_consumo_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_consumo_interno_detalle_consumo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_consumo_interno_detalle_consumo_id_seq OWNER TO postgres;

--
-- TOC entry 7971 (class 0 OID 0)
-- Dependencies: 347
-- Name: detalle_consumo_interno_detalle_consumo_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_consumo_interno_detalle_consumo_id_seq OWNED BY inventario.detalle_consumo_interno.detalle_consumo_id;


--
-- TOC entry 332 (class 1259 OID 64765)
-- Name: detalle_devolucion_compra; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_devolucion_compra (
    detalle_devolucion_id integer NOT NULL,
    devolucion_id integer NOT NULL,
    detalle_compra_id integer NOT NULL,
    detalle_recepcion_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad numeric(14,2) NOT NULL,
    costo_unitario numeric(14,2) NOT NULL,
    motivo character varying(150) NOT NULL,
    detalle_movimiento_id integer,
    CONSTRAINT ck_detalle_devolucion_cantidad CHECK ((cantidad > (0)::numeric)),
    CONSTRAINT ck_detalle_devolucion_costo CHECK ((costo_unitario >= (0)::numeric)),
    CONSTRAINT ck_detalle_devolucion_motivo CHECK ((btrim((motivo)::text) <> ''::text))
);


ALTER TABLE inventario.detalle_devolucion_compra OWNER TO postgres;

--
-- TOC entry 331 (class 1259 OID 64764)
-- Name: detalle_devolucion_compra_detalle_devolucion_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_devolucion_compra_detalle_devolucion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_devolucion_compra_detalle_devolucion_id_seq OWNER TO postgres;

--
-- TOC entry 7972 (class 0 OID 0)
-- Dependencies: 331
-- Name: detalle_devolucion_compra_detalle_devolucion_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_devolucion_compra_detalle_devolucion_id_seq OWNED BY inventario.detalle_devolucion_compra.detalle_devolucion_id;


--
-- TOC entry 340 (class 1259 OID 64932)
-- Name: detalle_inventario; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_inventario (
    detalle_inventario_id integer NOT NULL,
    inventario_fisico_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad_sistema numeric(14,2) NOT NULL,
    cantidad_contada numeric(14,2) NOT NULL,
    diferencia numeric(14,2) NOT NULL,
    observacion text,
    CONSTRAINT ck_detalle_inventario_cantidades CHECK (((cantidad_sistema >= (0)::numeric) AND (cantidad_contada >= (0)::numeric))),
    CONSTRAINT ck_detalle_inventario_diferencia CHECK ((diferencia = (cantidad_contada - cantidad_sistema)))
);


ALTER TABLE inventario.detalle_inventario OWNER TO postgres;

--
-- TOC entry 339 (class 1259 OID 64931)
-- Name: detalle_inventario_detalle_inventario_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_inventario_detalle_inventario_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_inventario_detalle_inventario_id_seq OWNER TO postgres;

--
-- TOC entry 7973 (class 0 OID 0)
-- Dependencies: 339
-- Name: detalle_inventario_detalle_inventario_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_inventario_detalle_inventario_id_seq OWNED BY inventario.detalle_inventario.detalle_inventario_id;


--
-- TOC entry 314 (class 1259 OID 64505)
-- Name: detalle_movimiento; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_movimiento (
    detalle_movimiento_id integer NOT NULL,
    movimiento_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad numeric(14,2) NOT NULL,
    costo_unitario numeric(14,2) DEFAULT 0 NOT NULL,
    observacion text,
    CONSTRAINT ck_detalle_movimiento_cantidad CHECK ((cantidad > (0)::numeric)),
    CONSTRAINT ck_detalle_movimiento_costo CHECK ((costo_unitario >= (0)::numeric))
);


ALTER TABLE inventario.detalle_movimiento OWNER TO postgres;

--
-- TOC entry 313 (class 1259 OID 64504)
-- Name: detalle_movimiento_detalle_movimiento_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_movimiento_detalle_movimiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_movimiento_detalle_movimiento_id_seq OWNER TO postgres;

--
-- TOC entry 7974 (class 0 OID 0)
-- Dependencies: 313
-- Name: detalle_movimiento_detalle_movimiento_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_movimiento_detalle_movimiento_id_seq OWNED BY inventario.detalle_movimiento.detalle_movimiento_id;


--
-- TOC entry 328 (class 1259 OID 64695)
-- Name: detalle_recepcion_compra; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_recepcion_compra (
    detalle_recepcion_id integer NOT NULL,
    recepcion_id integer NOT NULL,
    detalle_compra_id integer NOT NULL,
    cantidad_recibida numeric(14,2) NOT NULL,
    costo_unitario numeric(14,2) NOT NULL,
    detalle_movimiento_id integer,
    observacion text,
    CONSTRAINT ck_detalle_recepcion_cantidad CHECK ((cantidad_recibida > (0)::numeric)),
    CONSTRAINT ck_detalle_recepcion_costo CHECK ((costo_unitario >= (0)::numeric))
);


ALTER TABLE inventario.detalle_recepcion_compra OWNER TO postgres;

--
-- TOC entry 327 (class 1259 OID 64694)
-- Name: detalle_recepcion_compra_detalle_recepcion_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_recepcion_compra_detalle_recepcion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_recepcion_compra_detalle_recepcion_id_seq OWNER TO postgres;

--
-- TOC entry 7975 (class 0 OID 0)
-- Dependencies: 327
-- Name: detalle_recepcion_compra_detalle_recepcion_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_recepcion_compra_detalle_recepcion_id_seq OWNED BY inventario.detalle_recepcion_compra.detalle_recepcion_id;


--
-- TOC entry 336 (class 1259 OID 64857)
-- Name: detalle_transferencia; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_transferencia (
    detalle_transferencia_id integer NOT NULL,
    transferencia_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad_enviada numeric(14,2) NOT NULL,
    cantidad_recibida numeric(14,2),
    id_detalle_movimiento_salida integer,
    id_detalle_movimiento_entrada integer,
    observacion text,
    CONSTRAINT ck_transferencia_cantidad_enviada CHECK ((cantidad_enviada > (0)::numeric)),
    CONSTRAINT ck_transferencia_cantidad_recibida CHECK (((cantidad_recibida IS NULL) OR ((cantidad_recibida >= (0)::numeric) AND (cantidad_recibida <= cantidad_enviada))))
);


ALTER TABLE inventario.detalle_transferencia OWNER TO postgres;

--
-- TOC entry 335 (class 1259 OID 64856)
-- Name: detalle_transferencia_detalle_transferencia_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_transferencia_detalle_transferencia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_transferencia_detalle_transferencia_id_seq OWNER TO postgres;

--
-- TOC entry 7976 (class 0 OID 0)
-- Dependencies: 335
-- Name: detalle_transferencia_detalle_transferencia_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_transferencia_detalle_transferencia_id_seq OWNED BY inventario.detalle_transferencia.detalle_transferencia_id;


--
-- TOC entry 344 (class 1259 OID 64995)
-- Name: detalle_venta; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.detalle_venta (
    detalle_venta_id integer NOT NULL,
    venta_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad numeric(14,2) NOT NULL,
    precio_unitario numeric(14,2) NOT NULL,
    costo_unitario numeric(14,2) NOT NULL,
    subtotal numeric(14,2) NOT NULL,
    detalle_movimiento_id integer,
    CONSTRAINT ck_detalle_venta_cantidad CHECK ((cantidad > (0)::numeric)),
    CONSTRAINT ck_detalle_venta_precios CHECK (((precio_unitario >= (0)::numeric) AND (costo_unitario >= (0)::numeric) AND (subtotal >= (0)::numeric)))
);


ALTER TABLE inventario.detalle_venta OWNER TO postgres;

--
-- TOC entry 343 (class 1259 OID 64994)
-- Name: detalle_venta_detalle_venta_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.detalle_venta_detalle_venta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.detalle_venta_detalle_venta_id_seq OWNER TO postgres;

--
-- TOC entry 7977 (class 0 OID 0)
-- Dependencies: 343
-- Name: detalle_venta_detalle_venta_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.detalle_venta_detalle_venta_id_seq OWNED BY inventario.detalle_venta.detalle_venta_id;


--
-- TOC entry 330 (class 1259 OID 64730)
-- Name: devolucion_compra; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.devolucion_compra (
    devolucion_id integer NOT NULL,
    compra_id integer NOT NULL,
    fecha_devolucion timestamp with time zone DEFAULT now() NOT NULL,
    tipo_documento character varying(30),
    numero_documento character varying(60),
    motivo text NOT NULL,
    estado inventario.enum_estado_devolucion DEFAULT 'BORRADOR'::inventario.enum_estado_devolucion NOT NULL,
    movimiento_id integer,
    usuario_id integer,
    CONSTRAINT ck_devolucion_motivo CHECK ((btrim(motivo) <> ''::text)),
    CONSTRAINT ck_devolucion_movimiento CHECK ((((estado = 'CONFIRMADA'::inventario.enum_estado_devolucion) AND (movimiento_id IS NOT NULL)) OR (estado <> 'CONFIRMADA'::inventario.enum_estado_devolucion)))
);


ALTER TABLE inventario.devolucion_compra OWNER TO postgres;

--
-- TOC entry 329 (class 1259 OID 64729)
-- Name: devolucion_compra_devolucion_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.devolucion_compra_devolucion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.devolucion_compra_devolucion_id_seq OWNER TO postgres;

--
-- TOC entry 7978 (class 0 OID 0)
-- Dependencies: 329
-- Name: devolucion_compra_devolucion_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.devolucion_compra_devolucion_id_seq OWNED BY inventario.devolucion_compra.devolucion_id;


--
-- TOC entry 310 (class 1259 OID 64448)
-- Name: existencia; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.existencia (
    existencia_id integer NOT NULL,
    producto_id integer NOT NULL,
    almacen_id integer NOT NULL,
    cantidad_actual numeric(14,2) DEFAULT 0 NOT NULL,
    costo_promedio numeric(14,2) DEFAULT 0 NOT NULL,
    fecha_actualizacion timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_existencia_cantidad CHECK ((cantidad_actual >= (0)::numeric)),
    CONSTRAINT ck_existencia_costo CHECK ((costo_promedio >= (0)::numeric))
);


ALTER TABLE inventario.existencia OWNER TO postgres;

--
-- TOC entry 309 (class 1259 OID 64447)
-- Name: existencia_existencia_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.existencia_existencia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.existencia_existencia_id_seq OWNER TO postgres;

--
-- TOC entry 7979 (class 0 OID 0)
-- Dependencies: 309
-- Name: existencia_existencia_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.existencia_existencia_id_seq OWNED BY inventario.existencia.existencia_id;


--
-- TOC entry 338 (class 1259 OID 64898)
-- Name: inventario_fisico; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.inventario_fisico (
    inventario_fisico_id integer NOT NULL,
    almacen_id integer NOT NULL,
    fecha_inicio timestamp with time zone DEFAULT now() NOT NULL,
    fecha_finalizacion timestamp with time zone,
    estado inventario.enum_estado_inventario_fisico DEFAULT 'BORRADOR'::inventario.enum_estado_inventario_fisico NOT NULL,
    observacion text,
    usuario_id integer,
    id_movimiento_ajuste integer,
    CONSTRAINT ck_inventario_fisico_aprobado CHECK ((((estado = 'APROBADO'::inventario.enum_estado_inventario_fisico) AND (id_movimiento_ajuste IS NOT NULL)) OR (estado <> 'APROBADO'::inventario.enum_estado_inventario_fisico))),
    CONSTRAINT ck_inventario_fisico_fechas CHECK (((fecha_finalizacion IS NULL) OR (fecha_finalizacion >= fecha_inicio)))
);


ALTER TABLE inventario.inventario_fisico OWNER TO postgres;

--
-- TOC entry 337 (class 1259 OID 64897)
-- Name: inventario_fisico_inventario_fisico_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.inventario_fisico_inventario_fisico_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.inventario_fisico_inventario_fisico_id_seq OWNER TO postgres;

--
-- TOC entry 7980 (class 0 OID 0)
-- Dependencies: 337
-- Name: inventario_fisico_inventario_fisico_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.inventario_fisico_inventario_fisico_id_seq OWNED BY inventario.inventario_fisico.inventario_fisico_id;


--
-- TOC entry 316 (class 1259 OID 64534)
-- Name: lote_producto; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.lote_producto (
    lote_id integer NOT NULL,
    producto_id integer NOT NULL,
    numero_lote character varying(80) NOT NULL,
    fecha_fabricacion date,
    fecha_vencimiento date,
    fecha_registro timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_lote_fechas CHECK (((fecha_fabricacion IS NULL) OR (fecha_vencimiento IS NULL) OR (fecha_vencimiento >= fecha_fabricacion))),
    CONSTRAINT ck_lote_numero CHECK ((btrim((numero_lote)::text) <> ''::text))
);


ALTER TABLE inventario.lote_producto OWNER TO postgres;

--
-- TOC entry 315 (class 1259 OID 64533)
-- Name: lote_producto_lote_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.lote_producto_lote_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.lote_producto_lote_id_seq OWNER TO postgres;

--
-- TOC entry 7981 (class 0 OID 0)
-- Dependencies: 315
-- Name: lote_producto_lote_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.lote_producto_lote_id_seq OWNED BY inventario.lote_producto.lote_id;


--
-- TOC entry 312 (class 1259 OID 64478)
-- Name: movimiento_inventario; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.movimiento_inventario (
    movimiento_id integer NOT NULL,
    almacen_id integer NOT NULL,
    tipo_movimiento inventario.enum_tipo_movimiento NOT NULL,
    fecha_movimiento timestamp with time zone DEFAULT now() NOT NULL,
    estado inventario.enum_estado_movimiento DEFAULT 'BORRADOR'::inventario.enum_estado_movimiento NOT NULL,
    observacion text,
    usuario_id integer,
    referencia character varying(100),
    fecha_confirmacion timestamp with time zone,
    CONSTRAINT ck_movimiento_fecha_confirmacion CHECK ((((estado = 'CONFIRMADO'::inventario.enum_estado_movimiento) AND (fecha_confirmacion IS NOT NULL)) OR (estado <> 'CONFIRMADO'::inventario.enum_estado_movimiento)))
);


ALTER TABLE inventario.movimiento_inventario OWNER TO postgres;

--
-- TOC entry 311 (class 1259 OID 64477)
-- Name: movimiento_inventario_movimiento_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.movimiento_inventario_movimiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.movimiento_inventario_movimiento_id_seq OWNER TO postgres;

--
-- TOC entry 7982 (class 0 OID 0)
-- Dependencies: 311
-- Name: movimiento_inventario_movimiento_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.movimiento_inventario_movimiento_id_seq OWNED BY inventario.movimiento_inventario.movimiento_id;


--
-- TOC entry 318 (class 1259 OID 64555)
-- Name: movimiento_lote; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.movimiento_lote (
    movimiento_lote_id integer NOT NULL,
    detalle_movimiento_id integer NOT NULL,
    lote_id integer NOT NULL,
    cantidad numeric(14,2) NOT NULL,
    costo_unitario numeric(14,2) DEFAULT 0 NOT NULL,
    CONSTRAINT ck_movimiento_lote_cantidad CHECK ((cantidad > (0)::numeric)),
    CONSTRAINT ck_movimiento_lote_costo CHECK ((costo_unitario >= (0)::numeric))
);


ALTER TABLE inventario.movimiento_lote OWNER TO postgres;

--
-- TOC entry 317 (class 1259 OID 64554)
-- Name: movimiento_lote_movimiento_lote_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.movimiento_lote_movimiento_lote_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.movimiento_lote_movimiento_lote_id_seq OWNER TO postgres;

--
-- TOC entry 7983 (class 0 OID 0)
-- Dependencies: 317
-- Name: movimiento_lote_movimiento_lote_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.movimiento_lote_movimiento_lote_id_seq OWNED BY inventario.movimiento_lote.movimiento_lote_id;


--
-- TOC entry 306 (class 1259 OID 64390)
-- Name: producto; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.producto (
    producto_id integer NOT NULL,
    categoria_id integer NOT NULL,
    unidad_id integer NOT NULL,
    codigo character varying(50),
    nombre character varying(150) NOT NULL,
    descripcion text,
    controla_inventario boolean DEFAULT true NOT NULL,
    controla_lote boolean DEFAULT false NOT NULL,
    controla_vencimiento boolean DEFAULT false NOT NULL,
    precio_venta numeric(14,2),
    estado boolean DEFAULT true NOT NULL,
    fecha_creacion timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_producto_nombre CHECK ((btrim((nombre)::text) <> ''::text)),
    CONSTRAINT ck_producto_precio CHECK (((precio_venta IS NULL) OR (precio_venta >= (0)::numeric))),
    CONSTRAINT ck_producto_reglas_lote CHECK ((((NOT controla_vencimiento) OR controla_lote) AND ((NOT controla_lote) OR controla_inventario)))
);


ALTER TABLE inventario.producto OWNER TO postgres;

--
-- TOC entry 305 (class 1259 OID 64389)
-- Name: producto_producto_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.producto_producto_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.producto_producto_id_seq OWNER TO postgres;

--
-- TOC entry 7984 (class 0 OID 0)
-- Dependencies: 305
-- Name: producto_producto_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.producto_producto_id_seq OWNED BY inventario.producto.producto_id;


--
-- TOC entry 320 (class 1259 OID 64582)
-- Name: proveedor; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.proveedor (
    proveedor_id integer NOT NULL,
    nombre character varying(150) NOT NULL,
    nit_documento character varying(30),
    telefono character varying(30),
    direccion character varying(200),
    correo character varying(120),
    estado boolean DEFAULT true NOT NULL,
    CONSTRAINT ck_proveedor_nombre CHECK ((btrim((nombre)::text) <> ''::text))
);


ALTER TABLE inventario.proveedor OWNER TO postgres;

--
-- TOC entry 319 (class 1259 OID 64581)
-- Name: proveedor_proveedor_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.proveedor_proveedor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.proveedor_proveedor_id_seq OWNER TO postgres;

--
-- TOC entry 7985 (class 0 OID 0)
-- Dependencies: 319
-- Name: proveedor_proveedor_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.proveedor_proveedor_id_seq OWNED BY inventario.proveedor.proveedor_id;


--
-- TOC entry 326 (class 1259 OID 64656)
-- Name: recepcion_compra; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.recepcion_compra (
    recepcion_id integer NOT NULL,
    compra_id integer NOT NULL,
    almacen_id integer NOT NULL,
    fecha_recepcion timestamp with time zone DEFAULT now() NOT NULL,
    estado inventario.enum_estado_recepcion DEFAULT 'BORRADOR'::inventario.enum_estado_recepcion NOT NULL,
    observacion text,
    movimiento_id integer,
    usuario_id integer,
    CONSTRAINT ck_recepcion_movimiento CHECK ((((estado = 'CONFIRMADA'::inventario.enum_estado_recepcion) AND (movimiento_id IS NOT NULL)) OR (estado <> 'CONFIRMADA'::inventario.enum_estado_recepcion)))
);


ALTER TABLE inventario.recepcion_compra OWNER TO postgres;

--
-- TOC entry 325 (class 1259 OID 64655)
-- Name: recepcion_compra_recepcion_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.recepcion_compra_recepcion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.recepcion_compra_recepcion_id_seq OWNER TO postgres;

--
-- TOC entry 7986 (class 0 OID 0)
-- Dependencies: 325
-- Name: recepcion_compra_recepcion_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.recepcion_compra_recepcion_id_seq OWNED BY inventario.recepcion_compra.recepcion_id;


--
-- TOC entry 334 (class 1259 OID 64810)
-- Name: transferencia; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.transferencia (
    transferencia_id integer NOT NULL,
    id_almacen_origen integer NOT NULL,
    id_almacen_destino integer NOT NULL,
    fecha_transferencia timestamp with time zone DEFAULT now() NOT NULL,
    estado inventario.enum_estado_transferencia DEFAULT 'BORRADOR'::inventario.enum_estado_transferencia NOT NULL,
    id_movimiento_salida integer,
    id_movimiento_entrada integer,
    observacion text,
    usuario_id integer,
    CONSTRAINT ck_transferencia_almacenes CHECK ((id_almacen_origen <> id_almacen_destino)),
    CONSTRAINT ck_transferencia_movimientos CHECK ((((estado = 'BORRADOR'::inventario.enum_estado_transferencia) AND (id_movimiento_salida IS NULL) AND (id_movimiento_entrada IS NULL)) OR ((estado = 'EN_TRANSITO'::inventario.enum_estado_transferencia) AND (id_movimiento_salida IS NOT NULL)) OR ((estado = 'RECIBIDA'::inventario.enum_estado_transferencia) AND (id_movimiento_salida IS NOT NULL) AND (id_movimiento_entrada IS NOT NULL)) OR (estado = 'ANULADA'::inventario.enum_estado_transferencia)))
);


ALTER TABLE inventario.transferencia OWNER TO postgres;

--
-- TOC entry 333 (class 1259 OID 64809)
-- Name: transferencia_transferencia_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.transferencia_transferencia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.transferencia_transferencia_id_seq OWNER TO postgres;

--
-- TOC entry 7987 (class 0 OID 0)
-- Dependencies: 333
-- Name: transferencia_transferencia_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.transferencia_transferencia_id_seq OWNED BY inventario.transferencia.transferencia_id;


--
-- TOC entry 304 (class 1259 OID 64370)
-- Name: unidad_medida; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.unidad_medida (
    unidad_id integer NOT NULL,
    nombre character varying(60) NOT NULL,
    abreviatura character varying(15) NOT NULL,
    permite_fracciones boolean DEFAULT false NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    CONSTRAINT ck_unidad_medida_abreviatura CHECK ((btrim((abreviatura)::text) <> ''::text)),
    CONSTRAINT ck_unidad_medida_nombre CHECK ((btrim((nombre)::text) <> ''::text))
);


ALTER TABLE inventario.unidad_medida OWNER TO postgres;

--
-- TOC entry 303 (class 1259 OID 64369)
-- Name: unidad_medida_unidad_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.unidad_medida_unidad_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.unidad_medida_unidad_id_seq OWNER TO postgres;

--
-- TOC entry 7988 (class 0 OID 0)
-- Dependencies: 303
-- Name: unidad_medida_unidad_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.unidad_medida_unidad_id_seq OWNED BY inventario.unidad_medida.unidad_id;


--
-- TOC entry 342 (class 1259 OID 64961)
-- Name: venta; Type: TABLE; Schema: inventario; Owner: postgres
--

CREATE TABLE inventario.venta (
    venta_id integer NOT NULL,
    almacen_id integer NOT NULL,
    fecha_venta timestamp with time zone DEFAULT now() NOT NULL,
    nombre_cliente character varying(150),
    documento_cliente character varying(30),
    total numeric(14,2) DEFAULT 0 NOT NULL,
    estado inventario.enum_estado_venta DEFAULT 'BORRADOR'::inventario.enum_estado_venta NOT NULL,
    movimiento_id integer,
    usuario_id integer,
    CONSTRAINT ck_venta_movimiento CHECK ((((estado = 'CONFIRMADA'::inventario.enum_estado_venta) AND (movimiento_id IS NOT NULL)) OR (estado <> 'CONFIRMADA'::inventario.enum_estado_venta))),
    CONSTRAINT ck_venta_total CHECK ((total >= (0)::numeric))
);


ALTER TABLE inventario.venta OWNER TO postgres;

--
-- TOC entry 341 (class 1259 OID 64960)
-- Name: venta_venta_id_seq; Type: SEQUENCE; Schema: inventario; Owner: postgres
--

CREATE SEQUENCE inventario.venta_venta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE inventario.venta_venta_id_seq OWNER TO postgres;

--
-- TOC entry 7989 (class 0 OID 0)
-- Dependencies: 341
-- Name: venta_venta_id_seq; Type: SEQUENCE OWNED BY; Schema: inventario; Owner: postgres
--

ALTER SEQUENCE inventario.venta_venta_id_seq OWNED BY inventario.venta.venta_id;


--
-- TOC entry 420 (class 1259 OID 66448)
-- Name: almacen_lenceria; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.almacen_lenceria (
    almacen_lenceria_id integer NOT NULL,
    codigo character varying(40) NOT NULL,
    nombre character varying(120) NOT NULL,
    ubicacion character varying(160),
    activo boolean DEFAULT true NOT NULL,
    almacen_id integer
);


ALTER TABLE limpieza.almacen_lenceria OWNER TO postgres;

--
-- TOC entry 419 (class 1259 OID 66447)
-- Name: almacen_lenceria_almacen_lenceria_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.almacen_lenceria_almacen_lenceria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.almacen_lenceria_almacen_lenceria_id_seq OWNER TO postgres;

--
-- TOC entry 7990 (class 0 OID 0)
-- Dependencies: 419
-- Name: almacen_lenceria_almacen_lenceria_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.almacen_lenceria_almacen_lenceria_id_seq OWNED BY limpieza.almacen_lenceria.almacen_lenceria_id;


--
-- TOC entry 432 (class 1259 OID 66629)
-- Name: aplicacion_lavado; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.aplicacion_lavado (
    aplicacion_lavado_id integer NOT NULL,
    lavado_id integer NOT NULL,
    etapa_lavado_id integer NOT NULL,
    detalle_lavado_id integer NOT NULL,
    usuario_id integer NOT NULL,
    cantidad_procesada integer NOT NULL,
    inicio timestamp with time zone DEFAULT now() NOT NULL,
    fin timestamp with time zone,
    observaciones text,
    CONSTRAINT aplicacion_lavado_cantidad_procesada_check CHECK ((cantidad_procesada > 0)),
    CONSTRAINT aplicacion_lavado_check CHECK (((fin IS NULL) OR (fin >= inicio)))
);


ALTER TABLE limpieza.aplicacion_lavado OWNER TO postgres;

--
-- TOC entry 431 (class 1259 OID 66628)
-- Name: aplicacion_lavado_aplicacion_lavado_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.aplicacion_lavado_aplicacion_lavado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.aplicacion_lavado_aplicacion_lavado_id_seq OWNER TO postgres;

--
-- TOC entry 7991 (class 0 OID 0)
-- Dependencies: 431
-- Name: aplicacion_lavado_aplicacion_lavado_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.aplicacion_lavado_aplicacion_lavado_id_seq OWNED BY limpieza.aplicacion_lavado.aplicacion_lavado_id;


--
-- TOC entry 410 (class 1259 OID 66296)
-- Name: detalle_gobernancia; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.detalle_gobernancia (
    detalle_gobernancia_id integer NOT NULL,
    gobernancia_id integer NOT NULL,
    habitacion_id integer NOT NULL,
    registro_id integer,
    tipo_servicio character varying(30) NOT NULL,
    estado_habitacion character varying(30) NOT NULL,
    observaciones text,
    CONSTRAINT detalle_gobernancia_tipo_servicio_check CHECK (((tipo_servicio)::text = ANY ((ARRAY['LIMPIEZA'::character varying, 'SALIDA'::character varying, 'REPASO'::character varying, 'INSPECCION'::character varying, 'REPOSICION'::character varying])::text[])))
);


ALTER TABLE limpieza.detalle_gobernancia OWNER TO postgres;

--
-- TOC entry 409 (class 1259 OID 66295)
-- Name: detalle_gobernancia_detalle_gobernancia_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.detalle_gobernancia_detalle_gobernancia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.detalle_gobernancia_detalle_gobernancia_id_seq OWNER TO postgres;

--
-- TOC entry 7992 (class 0 OID 0)
-- Dependencies: 409
-- Name: detalle_gobernancia_detalle_gobernancia_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.detalle_gobernancia_detalle_gobernancia_id_seq OWNED BY limpieza.detalle_gobernancia.detalle_gobernancia_id;


--
-- TOC entry 428 (class 1259 OID 66571)
-- Name: detalle_lavado; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.detalle_lavado (
    detalle_lavado_id integer NOT NULL,
    lavado_id integer NOT NULL,
    lenceria_id integer NOT NULL,
    cantidad_solicitada integer NOT NULL,
    cantidad_procesada integer DEFAULT 0 NOT NULL,
    cantidad_rechazada integer DEFAULT 0 NOT NULL,
    observaciones text,
    CONSTRAINT ck_detalle_lavado_cantidades CHECK (((cantidad_procesada + cantidad_rechazada) <= cantidad_solicitada)),
    CONSTRAINT detalle_lavado_cantidad_procesada_check CHECK ((cantidad_procesada >= 0)),
    CONSTRAINT detalle_lavado_cantidad_rechazada_check CHECK ((cantidad_rechazada >= 0)),
    CONSTRAINT detalle_lavado_cantidad_solicitada_check CHECK ((cantidad_solicitada > 0))
);


ALTER TABLE limpieza.detalle_lavado OWNER TO postgres;

--
-- TOC entry 427 (class 1259 OID 66570)
-- Name: detalle_lavado_detalle_lavado_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.detalle_lavado_detalle_lavado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.detalle_lavado_detalle_lavado_id_seq OWNER TO postgres;

--
-- TOC entry 7993 (class 0 OID 0)
-- Dependencies: 427
-- Name: detalle_lavado_detalle_lavado_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.detalle_lavado_detalle_lavado_id_seq OWNED BY limpieza.detalle_lavado.detalle_lavado_id;


--
-- TOC entry 430 (class 1259 OID 66604)
-- Name: etapa_lavado; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.etapa_lavado (
    etapa_lavado_id integer NOT NULL,
    lavado_id integer NOT NULL,
    etapa limpieza.enum_etapa_lavado NOT NULL,
    orden smallint NOT NULL,
    obligatoria boolean DEFAULT true NOT NULL,
    CONSTRAINT etapa_lavado_orden_check CHECK ((orden > 0))
);


ALTER TABLE limpieza.etapa_lavado OWNER TO postgres;

--
-- TOC entry 429 (class 1259 OID 66603)
-- Name: etapa_lavado_etapa_lavado_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.etapa_lavado_etapa_lavado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.etapa_lavado_etapa_lavado_id_seq OWNER TO postgres;

--
-- TOC entry 7994 (class 0 OID 0)
-- Dependencies: 429
-- Name: etapa_lavado_etapa_lavado_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.etapa_lavado_etapa_lavado_id_seq OWNED BY limpieza.etapa_lavado.etapa_lavado_id;


--
-- TOC entry 422 (class 1259 OID 66462)
-- Name: existencias_lenceria; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.existencias_lenceria (
    existencia_lenceria_id integer NOT NULL,
    almacen_lenceria_id integer NOT NULL,
    lenceria_id integer NOT NULL,
    estado limpieza.enum_estado_lenceria NOT NULL,
    cantidad integer DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT existencias_lenceria_cantidad_check CHECK ((cantidad >= 0))
);


ALTER TABLE limpieza.existencias_lenceria OWNER TO postgres;

--
-- TOC entry 7995 (class 0 OID 0)
-- Dependencies: 422
-- Name: TABLE existencias_lenceria; Type: COMMENT; Schema: limpieza; Owner: postgres
--

COMMENT ON TABLE limpieza.existencias_lenceria IS 'Existencias de lencería agrupadas por almacén, tipo de lencería y estado operativo.';


--
-- TOC entry 421 (class 1259 OID 66461)
-- Name: existencias_lenceria_existencia_lenceria_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.existencias_lenceria_existencia_lenceria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.existencias_lenceria_existencia_lenceria_id_seq OWNER TO postgres;

--
-- TOC entry 7996 (class 0 OID 0)
-- Dependencies: 421
-- Name: existencias_lenceria_existencia_lenceria_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.existencias_lenceria_existencia_lenceria_id_seq OWNED BY limpieza.existencias_lenceria.existencia_lenceria_id;


--
-- TOC entry 408 (class 1259 OID 66269)
-- Name: gobernancia; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.gobernancia (
    gobernancia_id integer NOT NULL,
    fecha_reporte date NOT NULL,
    generado_en timestamp with time zone DEFAULT now() NOT NULL,
    usuario_generador_id integer,
    usuario_supervisora_id integer,
    estado limpieza.enum_estado_gobernancia DEFAULT 'GENERADA'::limpieza.enum_estado_gobernancia NOT NULL,
    observaciones text
);


ALTER TABLE limpieza.gobernancia OWNER TO postgres;

--
-- TOC entry 7997 (class 0 OID 0)
-- Dependencies: 408
-- Name: TABLE gobernancia; Type: COMMENT; Schema: limpieza; Owner: postgres
--

COMMENT ON TABLE limpieza.gobernancia IS 'Reporte diario de estado operativo de habitaciones y generación de tareas de limpieza.';


--
-- TOC entry 407 (class 1259 OID 66268)
-- Name: gobernancia_gobernancia_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.gobernancia_gobernancia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.gobernancia_gobernancia_id_seq OWNER TO postgres;

--
-- TOC entry 7998 (class 0 OID 0)
-- Dependencies: 407
-- Name: gobernancia_gobernancia_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.gobernancia_gobernancia_id_seq OWNED BY limpieza.gobernancia.gobernancia_id;


--
-- TOC entry 434 (class 1259 OID 66663)
-- Name: incidencia_habitacion; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.incidencia_habitacion (
    incidencia_habitacion_id integer NOT NULL,
    habitacion_id integer NOT NULL,
    limpieza_habitacion_id integer,
    usuario_reporta_id integer NOT NULL,
    tipo limpieza.enum_tipo_incidencia NOT NULL,
    descripcion text NOT NULL,
    prioridad recepcion.enum_prioridad_mensaje DEFAULT 'MEDIA'::recepcion.enum_prioridad_mensaje NOT NULL,
    fecha_reporte timestamp with time zone DEFAULT now() NOT NULL,
    estado limpieza.enum_estado_mantenimiento DEFAULT 'REPORTADO'::limpieza.enum_estado_mantenimiento NOT NULL
);


ALTER TABLE limpieza.incidencia_habitacion OWNER TO postgres;

--
-- TOC entry 433 (class 1259 OID 66662)
-- Name: incidencia_habitacion_incidencia_habitacion_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.incidencia_habitacion_incidencia_habitacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.incidencia_habitacion_incidencia_habitacion_id_seq OWNER TO postgres;

--
-- TOC entry 7999 (class 0 OID 0)
-- Dependencies: 433
-- Name: incidencia_habitacion_incidencia_habitacion_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.incidencia_habitacion_incidencia_habitacion_id_seq OWNED BY limpieza.incidencia_habitacion.incidencia_habitacion_id;


--
-- TOC entry 424 (class 1259 OID 66490)
-- Name: lavado; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.lavado (
    lavado_id integer NOT NULL,
    gobernancia_id integer,
    almacen_lenceria_id integer,
    fecha_solicitud timestamp with time zone DEFAULT now() NOT NULL,
    estado limpieza.enum_estado_lavado DEFAULT 'PENDIENTE'::limpieza.enum_estado_lavado NOT NULL,
    usuario_responsable_id integer,
    observaciones text
);


ALTER TABLE limpieza.lavado OWNER TO postgres;

--
-- TOC entry 423 (class 1259 OID 66489)
-- Name: lavado_lavado_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.lavado_lavado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.lavado_lavado_id_seq OWNER TO postgres;

--
-- TOC entry 8000 (class 0 OID 0)
-- Dependencies: 423
-- Name: lavado_lavado_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.lavado_lavado_id_seq OWNED BY limpieza.lavado.lavado_id;


--
-- TOC entry 416 (class 1259 OID 66396)
-- Name: limpieza_habitacion; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.limpieza_habitacion (
    limpieza_habitacion_id integer NOT NULL,
    detalle_gobernancia_id integer NOT NULL,
    usuario_ejecutor_id integer NOT NULL,
    inicio timestamp with time zone,
    fin timestamp with time zone,
    observaciones text,
    estado limpieza.enum_estado_tarea DEFAULT 'PENDIENTE'::limpieza.enum_estado_tarea NOT NULL,
    CONSTRAINT limpieza_habitacion_check CHECK (((fin IS NULL) OR (inicio IS NULL) OR (fin >= inicio)))
);


ALTER TABLE limpieza.limpieza_habitacion OWNER TO postgres;

--
-- TOC entry 415 (class 1259 OID 66395)
-- Name: limpieza_habitacion_limpieza_habitacion_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.limpieza_habitacion_limpieza_habitacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.limpieza_habitacion_limpieza_habitacion_id_seq OWNER TO postgres;

--
-- TOC entry 8001 (class 0 OID 0)
-- Dependencies: 415
-- Name: limpieza_habitacion_limpieza_habitacion_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.limpieza_habitacion_limpieza_habitacion_id_seq OWNED BY limpieza.limpieza_habitacion.limpieza_habitacion_id;


--
-- TOC entry 426 (class 1259 OID 66519)
-- Name: movimiento_lenceria; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.movimiento_lenceria (
    movimiento_lenceria_id integer NOT NULL,
    almacen_origen_id integer,
    almacen_destino_id integer,
    habitacion_id integer,
    lenceria_id integer NOT NULL,
    tipo_movimiento limpieza.enum_tipo_movimiento_lenceria NOT NULL,
    estado_origen limpieza.enum_estado_lenceria,
    estado_destino limpieza.enum_estado_lenceria,
    cantidad integer NOT NULL,
    fecha_movimiento timestamp with time zone DEFAULT now() NOT NULL,
    usuario_id integer NOT NULL,
    detalle_recepcion_id integer,
    lavado_id integer,
    observaciones text,
    CONSTRAINT movimiento_lenceria_cantidad_check CHECK ((cantidad > 0))
);


ALTER TABLE limpieza.movimiento_lenceria OWNER TO postgres;

--
-- TOC entry 8002 (class 0 OID 0)
-- Dependencies: 426
-- Name: TABLE movimiento_lenceria; Type: COMMENT; Schema: limpieza; Owner: postgres
--

COMMENT ON TABLE limpieza.movimiento_lenceria IS 'Historial de movimientos de lencería. Los documentos de origen conocidos se relacionan mediante claves foráneas tipadas.';


--
-- TOC entry 425 (class 1259 OID 66518)
-- Name: movimiento_lenceria_movimiento_lenceria_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.movimiento_lenceria_movimiento_lenceria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.movimiento_lenceria_movimiento_lenceria_id_seq OWNER TO postgres;

--
-- TOC entry 8003 (class 0 OID 0)
-- Dependencies: 425
-- Name: movimiento_lenceria_movimiento_lenceria_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.movimiento_lenceria_movimiento_lenceria_id_seq OWNED BY limpieza.movimiento_lenceria.movimiento_lenceria_id;


--
-- TOC entry 438 (class 1259 OID 66727)
-- Name: seguimiento_mantenimiento; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.seguimiento_mantenimiento (
    seguimiento_mantenimiento_id integer NOT NULL,
    tarea_mantenimiento_id integer NOT NULL,
    usuario_id integer NOT NULL,
    estado_anterior limpieza.enum_estado_mantenimiento,
    estado_nuevo limpieza.enum_estado_mantenimiento NOT NULL,
    comentario text,
    fecha_accion timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE limpieza.seguimiento_mantenimiento OWNER TO postgres;

--
-- TOC entry 437 (class 1259 OID 66726)
-- Name: seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq OWNER TO postgres;

--
-- TOC entry 8004 (class 0 OID 0)
-- Dependencies: 437
-- Name: seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq OWNED BY limpieza.seguimiento_mantenimiento.seguimiento_mantenimiento_id;


--
-- TOC entry 414 (class 1259 OID 66371)
-- Name: seguimiento_tarea; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.seguimiento_tarea (
    seguimiento_tarea_id integer NOT NULL,
    tarea_personal_id integer NOT NULL,
    usuario_id integer NOT NULL,
    estado_anterior limpieza.enum_estado_tarea,
    estado_nuevo limpieza.enum_estado_tarea NOT NULL,
    comentario text,
    fecha_accion timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE limpieza.seguimiento_tarea OWNER TO postgres;

--
-- TOC entry 413 (class 1259 OID 66370)
-- Name: seguimiento_tarea_seguimiento_tarea_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.seguimiento_tarea_seguimiento_tarea_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.seguimiento_tarea_seguimiento_tarea_id_seq OWNER TO postgres;

--
-- TOC entry 8005 (class 0 OID 0)
-- Dependencies: 413
-- Name: seguimiento_tarea_seguimiento_tarea_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.seguimiento_tarea_seguimiento_tarea_id_seq OWNED BY limpieza.seguimiento_tarea.seguimiento_tarea_id;


--
-- TOC entry 436 (class 1259 OID 66698)
-- Name: tarea_mantenimiento; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.tarea_mantenimiento (
    tarea_mantenimiento_id integer NOT NULL,
    incidencia_habitacion_id integer NOT NULL,
    tecnico_usuario_id integer,
    asignado_por_usuario_id integer,
    descripcion_trabajo text,
    fecha_asignacion timestamp with time zone,
    inicio timestamp with time zone,
    fin timestamp with time zone,
    estado limpieza.enum_estado_mantenimiento DEFAULT 'REPORTADO'::limpieza.enum_estado_mantenimiento NOT NULL,
    observaciones text,
    CONSTRAINT tarea_mantenimiento_check CHECK (((fin IS NULL) OR (inicio IS NULL) OR (fin >= inicio)))
);


ALTER TABLE limpieza.tarea_mantenimiento OWNER TO postgres;

--
-- TOC entry 435 (class 1259 OID 66697)
-- Name: tarea_mantenimiento_tarea_mantenimiento_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.tarea_mantenimiento_tarea_mantenimiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.tarea_mantenimiento_tarea_mantenimiento_id_seq OWNER TO postgres;

--
-- TOC entry 8006 (class 0 OID 0)
-- Dependencies: 435
-- Name: tarea_mantenimiento_tarea_mantenimiento_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.tarea_mantenimiento_tarea_mantenimiento_id_seq OWNED BY limpieza.tarea_mantenimiento.tarea_mantenimiento_id;


--
-- TOC entry 412 (class 1259 OID 66328)
-- Name: tarea_personal; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.tarea_personal (
    tarea_personal_id integer NOT NULL,
    detalle_gobernancia_id integer,
    habitacion_id integer,
    tipo_tarea limpieza.enum_tipo_tarea NOT NULL,
    titulo character varying(180) NOT NULL,
    descripcion text,
    prioridad recepcion.enum_prioridad_mensaje DEFAULT 'MEDIA'::recepcion.enum_prioridad_mensaje NOT NULL,
    estado limpieza.enum_estado_tarea DEFAULT 'PENDIENTE'::limpieza.enum_estado_tarea NOT NULL,
    asignado_a_usuario_id integer,
    asignado_por_usuario_id integer,
    fecha_programada timestamp with time zone,
    iniciada_en timestamp with time zone,
    finalizada_en timestamp with time zone,
    duracion_minutos integer,
    visible_movil boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT tarea_personal_duracion_minutos_check CHECK (((duracion_minutos IS NULL) OR (duracion_minutos >= 0)))
);


ALTER TABLE limpieza.tarea_personal OWNER TO postgres;

--
-- TOC entry 411 (class 1259 OID 66327)
-- Name: tarea_personal_tarea_personal_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.tarea_personal_tarea_personal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.tarea_personal_tarea_personal_id_seq OWNER TO postgres;

--
-- TOC entry 8007 (class 0 OID 0)
-- Dependencies: 411
-- Name: tarea_personal_tarea_personal_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.tarea_personal_tarea_personal_id_seq OWNED BY limpieza.tarea_personal.tarea_personal_id;


--
-- TOC entry 418 (class 1259 OID 66423)
-- Name: verificacion_limpieza; Type: TABLE; Schema: limpieza; Owner: postgres
--

CREATE TABLE limpieza.verificacion_limpieza (
    verificacion_limpieza_id integer NOT NULL,
    limpieza_habitacion_id integer NOT NULL,
    usuario_verificador_id integer NOT NULL,
    fecha_verificacion timestamp with time zone DEFAULT now() NOT NULL,
    estado limpieza.enum_estado_verificacion NOT NULL,
    observaciones text
);


ALTER TABLE limpieza.verificacion_limpieza OWNER TO postgres;

--
-- TOC entry 417 (class 1259 OID 66422)
-- Name: verificacion_limpieza_verificacion_limpieza_id_seq; Type: SEQUENCE; Schema: limpieza; Owner: postgres
--

CREATE SEQUENCE limpieza.verificacion_limpieza_verificacion_limpieza_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE limpieza.verificacion_limpieza_verificacion_limpieza_id_seq OWNER TO postgres;

--
-- TOC entry 8008 (class 0 OID 0)
-- Dependencies: 417
-- Name: verificacion_limpieza_verificacion_limpieza_id_seq; Type: SEQUENCE OWNED BY; Schema: limpieza; Owner: postgres
--

ALTER SEQUENCE limpieza.verificacion_limpieza_verificacion_limpieza_id_seq OWNED BY limpieza.verificacion_limpieza.verificacion_limpieza_id;


--
-- TOC entry 452 (class 1259 OID 66980)
-- Name: asistencia; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.asistencia (
    asistencia_id integer NOT NULL,
    turno_programado_id integer,
    empleado_id integer NOT NULL,
    fecha date NOT NULL,
    entrada_real timestamp with time zone,
    salida_real timestamp with time zone,
    estado planillas.enum_estado_asistencia NOT NULL,
    minutos_atraso integer DEFAULT 0 NOT NULL,
    minutos_trabajados integer,
    registrado_por_usuario_id integer,
    observaciones text,
    CONSTRAINT asistencia_check CHECK (((salida_real IS NULL) OR (entrada_real IS NULL) OR (salida_real >= entrada_real))),
    CONSTRAINT asistencia_minutos_atraso_check CHECK ((minutos_atraso >= 0)),
    CONSTRAINT asistencia_minutos_trabajados_check CHECK (((minutos_trabajados IS NULL) OR (minutos_trabajados >= 0)))
);


ALTER TABLE planillas.asistencia OWNER TO postgres;

--
-- TOC entry 8009 (class 0 OID 0)
-- Dependencies: 452
-- Name: TABLE asistencia; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.asistencia IS 'Registra marcaciones reales de entrada y salida con fecha y hora. Los minutos de atraso se acumulan en la liquidacion del periodo.';


--
-- TOC entry 451 (class 1259 OID 66979)
-- Name: asistencia_asistencia_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.asistencia_asistencia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.asistencia_asistencia_id_seq OWNER TO postgres;

--
-- TOC entry 8010 (class 0 OID 0)
-- Dependencies: 451
-- Name: asistencia_asistencia_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.asistencia_asistencia_id_seq OWNED BY planillas.asistencia.asistencia_id;


--
-- TOC entry 466 (class 1259 OID 67234)
-- Name: beneficio_rendimiento; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.beneficio_rendimiento (
    beneficio_rendimiento_id integer NOT NULL,
    empleado_id integer NOT NULL,
    periodo_planilla_id integer,
    puntaje numeric(6,2),
    tareas_asignadas integer DEFAULT 0 NOT NULL,
    tareas_completadas integer DEFAULT 0 NOT NULL,
    tiempo_promedio_minutos numeric(10,2),
    bono_sugerido numeric(14,2) DEFAULT 0 NOT NULL,
    aprobado boolean DEFAULT false NOT NULL,
    aprobado_por_usuario_id integer,
    observaciones text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT beneficio_rendimiento_bono_sugerido_check CHECK ((bono_sugerido >= (0)::numeric)),
    CONSTRAINT beneficio_rendimiento_check CHECK ((tareas_completadas <= tareas_asignadas)),
    CONSTRAINT beneficio_rendimiento_puntaje_check CHECK (((puntaje IS NULL) OR ((puntaje >= (0)::numeric) AND (puntaje <= (100)::numeric)))),
    CONSTRAINT beneficio_rendimiento_tareas_asignadas_check CHECK ((tareas_asignadas >= 0)),
    CONSTRAINT beneficio_rendimiento_tareas_completadas_check CHECK ((tareas_completadas >= 0)),
    CONSTRAINT beneficio_rendimiento_tiempo_promedio_minutos_check CHECK (((tiempo_promedio_minutos IS NULL) OR (tiempo_promedio_minutos >= (0)::numeric)))
);


ALTER TABLE planillas.beneficio_rendimiento OWNER TO postgres;

--
-- TOC entry 465 (class 1259 OID 67233)
-- Name: beneficio_rendimiento_beneficio_rendimiento_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.beneficio_rendimiento_beneficio_rendimiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.beneficio_rendimiento_beneficio_rendimiento_id_seq OWNER TO postgres;

--
-- TOC entry 8011 (class 0 OID 0)
-- Dependencies: 465
-- Name: beneficio_rendimiento_beneficio_rendimiento_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.beneficio_rendimiento_beneficio_rendimiento_id_seq OWNED BY planillas.beneficio_rendimiento.beneficio_rendimiento_id;


--
-- TOC entry 456 (class 1259 OID 67039)
-- Name: concepto_planilla; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.concepto_planilla (
    concepto_planilla_id integer NOT NULL,
    codigo character varying(40) NOT NULL,
    nombre character varying(120) NOT NULL,
    tipo planillas.enum_tipo_concepto NOT NULL,
    es_remunerativo boolean DEFAULT false NOT NULL,
    afecta_aportes boolean DEFAULT false NOT NULL,
    afecta_impuesto boolean DEFAULT false NOT NULL,
    calculo_por_defecto character varying(30) DEFAULT 'MANUAL'::character varying NOT NULL,
    requiere_justificacion boolean DEFAULT true NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    descripcion text,
    CONSTRAINT concepto_planilla_calculo_por_defecto_check CHECK (((calculo_por_defecto)::text = ANY ((ARRAY['MANUAL'::character varying, 'FIJO'::character varying, 'PORCENTAJE'::character varying, 'POR_HORA'::character varying, 'POR_DIA'::character varying, 'POR_TURNO'::character varying])::text[])))
);


ALTER TABLE planillas.concepto_planilla OWNER TO postgres;

--
-- TOC entry 455 (class 1259 OID 67038)
-- Name: concepto_planilla_concepto_planilla_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.concepto_planilla_concepto_planilla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.concepto_planilla_concepto_planilla_id_seq OWNER TO postgres;

--
-- TOC entry 8012 (class 0 OID 0)
-- Dependencies: 455
-- Name: concepto_planilla_concepto_planilla_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.concepto_planilla_concepto_planilla_id_seq OWNED BY planillas.concepto_planilla.concepto_planilla_id;


--
-- TOC entry 462 (class 1259 OID 67162)
-- Name: detalle_concepto_planilla; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.detalle_concepto_planilla (
    detalle_concepto_planilla_id integer NOT NULL,
    detalle_planilla_id integer NOT NULL,
    concepto_planilla_id integer NOT NULL,
    origen character varying(20) DEFAULT 'MANUAL'::character varying NOT NULL,
    cantidad numeric(12,3) DEFAULT 1 NOT NULL,
    base_calculo numeric(14,2),
    porcentaje numeric(8,4),
    importe_propuesto numeric(14,2) NOT NULL,
    importe_aprobado numeric(14,2),
    estado_aprobacion character varying(20) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    justificacion text NOT NULL,
    motivo_modificacion text,
    aprobado_por_usuario_id integer,
    fecha_decision timestamp with time zone,
    aplicado boolean DEFAULT false NOT NULL,
    descripcion character varying(250),
    CONSTRAINT detalle_concepto_planilla_cantidad_check CHECK ((cantidad >= (0)::numeric)),
    CONSTRAINT detalle_concepto_planilla_check CHECK (((((estado_aprobacion)::text = 'PENDIENTE'::text) AND (aprobado_por_usuario_id IS NULL) AND (fecha_decision IS NULL)) OR (((estado_aprobacion)::text = ANY ((ARRAY['APROBADO'::character varying, 'RECHAZADO'::character varying])::text[])) AND (aprobado_por_usuario_id IS NOT NULL) AND (fecha_decision IS NOT NULL)))),
    CONSTRAINT detalle_concepto_planilla_check1 CHECK (((NOT aplicado) OR (((estado_aprobacion)::text = 'APROBADO'::text) AND (importe_aprobado IS NOT NULL)))),
    CONSTRAINT detalle_concepto_planilla_estado_aprobacion_check CHECK (((estado_aprobacion)::text = ANY ((ARRAY['PENDIENTE'::character varying, 'APROBADO'::character varying, 'RECHAZADO'::character varying])::text[]))),
    CONSTRAINT detalle_concepto_planilla_importe_aprobado_check CHECK (((importe_aprobado IS NULL) OR (importe_aprobado >= (0)::numeric))),
    CONSTRAINT detalle_concepto_planilla_importe_propuesto_check CHECK ((importe_propuesto >= (0)::numeric)),
    CONSTRAINT detalle_concepto_planilla_origen_check CHECK (((origen)::text = ANY ((ARRAY['CALCULADO'::character varying, 'MANUAL'::character varying])::text[])))
);


ALTER TABLE planillas.detalle_concepto_planilla OWNER TO postgres;

--
-- TOC entry 8013 (class 0 OID 0)
-- Dependencies: 462
-- Name: TABLE detalle_concepto_planilla; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.detalle_concepto_planilla IS 'Bonos y descuentos manuales o calculados. La propuesta no se aplica automaticamente: requiere decision del administrador, quien puede modificar el importe conservando el valor propuesto y la justificacion.';


--
-- TOC entry 461 (class 1259 OID 67161)
-- Name: detalle_concepto_planilla_detalle_concepto_planilla_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.detalle_concepto_planilla_detalle_concepto_planilla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.detalle_concepto_planilla_detalle_concepto_planilla_id_seq OWNER TO postgres;

--
-- TOC entry 8014 (class 0 OID 0)
-- Dependencies: 461
-- Name: detalle_concepto_planilla_detalle_concepto_planilla_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.detalle_concepto_planilla_detalle_concepto_planilla_id_seq OWNED BY planillas.detalle_concepto_planilla.detalle_concepto_planilla_id;


--
-- TOC entry 460 (class 1259 OID 67098)
-- Name: detalle_planilla; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.detalle_planilla (
    detalle_planilla_id integer NOT NULL,
    periodo_planilla_id integer NOT NULL,
    empleado_id integer NOT NULL,
    modalidad_remuneracion_snapshot planillas.enum_modalidad_remuneracion NOT NULL,
    salario_base_snapshot numeric(14,2) DEFAULT 0 NOT NULL,
    tarifa_turno_snapshot numeric(14,2),
    cantidad_turnos_remunerables numeric(8,2) DEFAULT 0 NOT NULL,
    cantidad_dias_trabajados numeric(8,2) DEFAULT 0 NOT NULL,
    minutos_atraso_acumulados integer DEFAULT 0 NOT NULL,
    multiplicador_atraso_snapshot numeric(14,4),
    total_haberes numeric(14,2) DEFAULT 0 NOT NULL,
    total_bonos numeric(14,2) DEFAULT 0 NOT NULL,
    total_descuentos numeric(14,2) DEFAULT 0 NOT NULL,
    total_aportes numeric(14,2) DEFAULT 0 NOT NULL,
    liquido_pagable numeric(14,2) DEFAULT 0 NOT NULL,
    dias_trabajados numeric(6,2) DEFAULT 0 NOT NULL,
    horas_trabajadas numeric(8,2) DEFAULT 0 NOT NULL,
    cerrado_en timestamp with time zone,
    cerrado_por_usuario_id integer,
    observaciones text,
    CONSTRAINT detalle_planilla_cantidad_dias_trabajados_check CHECK ((cantidad_dias_trabajados >= (0)::numeric)),
    CONSTRAINT detalle_planilla_cantidad_turnos_remunerables_check CHECK ((cantidad_turnos_remunerables >= (0)::numeric)),
    CONSTRAINT detalle_planilla_dias_trabajados_check CHECK ((dias_trabajados >= (0)::numeric)),
    CONSTRAINT detalle_planilla_horas_trabajadas_check CHECK ((horas_trabajadas >= (0)::numeric)),
    CONSTRAINT detalle_planilla_minutos_atraso_acumulados_check CHECK ((minutos_atraso_acumulados >= 0)),
    CONSTRAINT detalle_planilla_multiplicador_atraso_snapshot_check CHECK (((multiplicador_atraso_snapshot IS NULL) OR (multiplicador_atraso_snapshot >= (0)::numeric))),
    CONSTRAINT detalle_planilla_salario_base_snapshot_check CHECK ((salario_base_snapshot >= (0)::numeric)),
    CONSTRAINT detalle_planilla_tarifa_turno_snapshot_check CHECK (((tarifa_turno_snapshot IS NULL) OR (tarifa_turno_snapshot >= (0)::numeric))),
    CONSTRAINT detalle_planilla_total_aportes_check CHECK ((total_aportes >= (0)::numeric)),
    CONSTRAINT detalle_planilla_total_bonos_check CHECK ((total_bonos >= (0)::numeric)),
    CONSTRAINT detalle_planilla_total_descuentos_check CHECK ((total_descuentos >= (0)::numeric)),
    CONSTRAINT detalle_planilla_total_haberes_check CHECK ((total_haberes >= (0)::numeric))
);


ALTER TABLE planillas.detalle_planilla OWNER TO postgres;

--
-- TOC entry 8015 (class 0 OID 0)
-- Dependencies: 460
-- Name: TABLE detalle_planilla; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.detalle_planilla IS 'Resumen de liquidacion por empleado y periodo. Conserva snapshots de modalidad, sueldo, tarifa y multiplicador utilizados al calcular la planilla.';


--
-- TOC entry 459 (class 1259 OID 67097)
-- Name: detalle_planilla_detalle_planilla_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.detalle_planilla_detalle_planilla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.detalle_planilla_detalle_planilla_id_seq OWNER TO postgres;

--
-- TOC entry 8016 (class 0 OID 0)
-- Dependencies: 459
-- Name: detalle_planilla_detalle_planilla_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.detalle_planilla_detalle_planilla_id_seq OWNED BY planillas.detalle_planilla.detalle_planilla_id;


--
-- TOC entry 440 (class 1259 OID 66776)
-- Name: empleado; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.empleado (
    empleado_id integer NOT NULL,
    persona_id integer NOT NULL,
    usuario_id integer,
    codigo_empleado character varying(30) NOT NULL,
    fecha_ingreso date NOT NULL,
    fecha_retiro date,
    cargo character varying(100) NOT NULL,
    departamento character varying(100),
    tipo_contrato character varying(40),
    salario_base numeric(14,2) DEFAULT 0 NOT NULL,
    modalidad_remuneracion planillas.enum_modalidad_remuneracion DEFAULT 'MENSUAL'::planillas.enum_modalidad_remuneracion NOT NULL,
    estado planillas.enum_estado_empleado DEFAULT 'ACTIVO'::planillas.enum_estado_empleado NOT NULL,
    observaciones text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT empleado_check CHECK (((fecha_retiro IS NULL) OR (fecha_retiro >= fecha_ingreso))),
    CONSTRAINT empleado_salario_base_check CHECK ((salario_base >= (0)::numeric))
);


ALTER TABLE planillas.empleado OWNER TO postgres;

--
-- TOC entry 8017 (class 0 OID 0)
-- Dependencies: 440
-- Name: TABLE empleado; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.empleado IS 'Registro laboral del empleado vinculado a una persona y, opcionalmente, a un usuario del sistema mediante usuario_id único.';


--
-- TOC entry 439 (class 1259 OID 66775)
-- Name: empleado_empleado_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.empleado_empleado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.empleado_empleado_id_seq OWNER TO postgres;

--
-- TOC entry 8018 (class 0 OID 0)
-- Dependencies: 439
-- Name: empleado_empleado_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.empleado_empleado_id_seq OWNED BY planillas.empleado.empleado_id;


--
-- TOC entry 454 (class 1259 OID 67016)
-- Name: feriado; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.feriado (
    feriado_id integer NOT NULL,
    fecha date NOT NULL,
    nombre character varying(150) NOT NULL,
    descripcion text,
    activo boolean DEFAULT true NOT NULL,
    registrado_por_usuario_id integer,
    registrado_en timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE planillas.feriado OWNER TO postgres;

--
-- TOC entry 453 (class 1259 OID 67015)
-- Name: feriado_feriado_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.feriado_feriado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.feriado_feriado_id_seq OWNER TO postgres;

--
-- TOC entry 8019 (class 0 OID 0)
-- Dependencies: 453
-- Name: feriado_feriado_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.feriado_feriado_id_seq OWNED BY planillas.feriado.feriado_id;


--
-- TOC entry 464 (class 1259 OID 67207)
-- Name: historial_concepto_planilla; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.historial_concepto_planilla (
    historial_concepto_planilla_id integer CONSTRAINT historial_concepto_planilla_historial_concepto_planill_not_null NOT NULL,
    detalle_concepto_planilla_id integer CONSTRAINT historial_concepto_planilla_detalle_concepto_planilla__not_null NOT NULL,
    accion character varying(30) NOT NULL,
    importe_anterior numeric(14,2),
    importe_nuevo numeric(14,2),
    estado_anterior character varying(20),
    estado_nuevo character varying(20),
    justificacion text,
    usuario_id integer NOT NULL,
    fecha_accion timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT historial_concepto_planilla_accion_check CHECK (((accion)::text = ANY ((ARRAY['CREACION'::character varying, 'MODIFICACION_IMPORTE'::character varying, 'APROBACION'::character varying, 'RECHAZO'::character varying, 'REVOCACION'::character varying, 'APLICACION'::character varying])::text[])))
);


ALTER TABLE planillas.historial_concepto_planilla OWNER TO postgres;

--
-- TOC entry 8020 (class 0 OID 0)
-- Dependencies: 464
-- Name: TABLE historial_concepto_planilla; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.historial_concepto_planilla IS 'Historial inmutable de modificaciones, aprobaciones, rechazos y aplicaciones de bonos y descuentos.';


--
-- TOC entry 463 (class 1259 OID 67206)
-- Name: historial_concepto_planilla_historial_concepto_planilla_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.historial_concepto_planilla_historial_concepto_planilla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.historial_concepto_planilla_historial_concepto_planilla_id_seq OWNER TO postgres;

--
-- TOC entry 8021 (class 0 OID 0)
-- Dependencies: 463
-- Name: historial_concepto_planilla_historial_concepto_planilla_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.historial_concepto_planilla_historial_concepto_planilla_id_seq OWNED BY planillas.historial_concepto_planilla.historial_concepto_planilla_id;


--
-- TOC entry 470 (class 1259 OID 67320)
-- Name: historial_salarial; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.historial_salarial (
    historial_salarial_id integer NOT NULL,
    empleado_id integer NOT NULL,
    salario_anterior numeric(14,2),
    salario_nuevo numeric(14,2) NOT NULL,
    vigente_desde date NOT NULL,
    vigente_hasta date,
    motivo character varying(200) NOT NULL,
    registrado_por_usuario_id integer,
    creado_en timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_historial_salarial_fechas CHECK (((vigente_hasta IS NULL) OR (vigente_hasta >= vigente_desde))),
    CONSTRAINT historial_salarial_salario_anterior_check CHECK (((salario_anterior IS NULL) OR (salario_anterior >= (0)::numeric))),
    CONSTRAINT historial_salarial_salario_nuevo_check CHECK ((salario_nuevo >= (0)::numeric))
);


ALTER TABLE planillas.historial_salarial OWNER TO postgres;

--
-- TOC entry 8022 (class 0 OID 0)
-- Dependencies: 470
-- Name: TABLE historial_salarial; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.historial_salarial IS 'Historial de cambios salariales. La liquidación conserva los importes históricos aplicados.';


--
-- TOC entry 469 (class 1259 OID 67319)
-- Name: historial_salarial_historial_salarial_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.historial_salarial_historial_salarial_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.historial_salarial_historial_salarial_id_seq OWNER TO postgres;

--
-- TOC entry 8023 (class 0 OID 0)
-- Dependencies: 469
-- Name: historial_salarial_historial_salarial_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.historial_salarial_historial_salarial_id_seq OWNED BY planillas.historial_salarial.historial_salarial_id;


--
-- TOC entry 472 (class 1259 OID 67349)
-- Name: novedad_empleado; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.novedad_empleado (
    novedad_empleado_id integer NOT NULL,
    empleado_id integer NOT NULL,
    tipo character varying(30) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado character varying(20) DEFAULT 'SOLICITADA'::character varying NOT NULL,
    motivo text NOT NULL,
    usuario_solicita_id integer,
    usuario_aprueba_id integer,
    fecha_aprobacion timestamp with time zone,
    observaciones text,
    creado_en timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_novedad_aprobacion CHECK ((((estado)::text <> 'APROBADA'::text) OR (fecha_aprobacion IS NOT NULL))),
    CONSTRAINT ck_novedad_empleado_fechas CHECK ((fecha_fin >= fecha_inicio)),
    CONSTRAINT novedad_empleado_estado_check CHECK (((estado)::text = ANY ((ARRAY['SOLICITADA'::character varying, 'APROBADA'::character varying, 'RECHAZADA'::character varying, 'ANULADA'::character varying])::text[]))),
    CONSTRAINT novedad_empleado_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['VACACION'::character varying, 'LICENCIA'::character varying, 'PERMISO'::character varying, 'BAJA_MEDICA'::character varying, 'SUSPENSION'::character varying, 'OTRO'::character varying])::text[])))
);


ALTER TABLE planillas.novedad_empleado OWNER TO postgres;

--
-- TOC entry 8024 (class 0 OID 0)
-- Dependencies: 472
-- Name: TABLE novedad_empleado; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.novedad_empleado IS 'Vacaciones, licencias, permisos y otras novedades que afectan la asistencia y la liquidación.';


--
-- TOC entry 471 (class 1259 OID 67348)
-- Name: novedad_empleado_novedad_empleado_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.novedad_empleado_novedad_empleado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.novedad_empleado_novedad_empleado_id_seq OWNER TO postgres;

--
-- TOC entry 8025 (class 0 OID 0)
-- Dependencies: 471
-- Name: novedad_empleado_novedad_empleado_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.novedad_empleado_novedad_empleado_id_seq OWNED BY planillas.novedad_empleado.novedad_empleado_id;


--
-- TOC entry 468 (class 1259 OID 67276)
-- Name: pago_planilla; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.pago_planilla (
    pago_planilla_id integer NOT NULL,
    detalle_planilla_id integer NOT NULL,
    fecha_pago timestamp with time zone,
    importe numeric(14,2) NOT NULL,
    metodo_pago_id integer NOT NULL,
    movimiento_tesoreria_id integer,
    referencia character varying(150),
    estado planillas.enum_estado_pago_sueldo DEFAULT 'PENDIENTE'::planillas.enum_estado_pago_sueldo NOT NULL,
    usuario_registra_id integer,
    comprobante_url text,
    observaciones text,
    CONSTRAINT ck_pago_planilla_estado CHECK ((((estado = 'PAGADO'::planillas.enum_estado_pago_sueldo) AND (fecha_pago IS NOT NULL) AND (movimiento_tesoreria_id IS NOT NULL)) OR ((estado <> 'PAGADO'::planillas.enum_estado_pago_sueldo) AND (movimiento_tesoreria_id IS NULL)))),
    CONSTRAINT pago_planilla_importe_check CHECK ((importe > (0)::numeric))
);


ALTER TABLE planillas.pago_planilla OWNER TO postgres;

--
-- TOC entry 8026 (class 0 OID 0)
-- Dependencies: 468
-- Name: TABLE pago_planilla; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.pago_planilla IS 'Pago de una liquidación vinculado al catálogo de métodos de pago de Recepción y al movimiento financiero correspondiente de Contabilidad.';


--
-- TOC entry 467 (class 1259 OID 67275)
-- Name: pago_planilla_pago_planilla_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.pago_planilla_pago_planilla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.pago_planilla_pago_planilla_id_seq OWNER TO postgres;

--
-- TOC entry 8027 (class 0 OID 0)
-- Dependencies: 467
-- Name: pago_planilla_pago_planilla_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.pago_planilla_pago_planilla_id_seq OWNED BY planillas.pago_planilla.pago_planilla_id;


--
-- TOC entry 444 (class 1259 OID 66853)
-- Name: parametro_remuneracion; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.parametro_remuneracion (
    parametro_remuneracion_id integer NOT NULL,
    codigo character varying(60) NOT NULL,
    nombre character varying(120) NOT NULL,
    valor numeric(14,4) NOT NULL,
    unidad character varying(30) NOT NULL,
    cargo character varying(100),
    departamento character varying(100),
    modalidad planillas.enum_modalidad_remuneracion,
    vigente_desde date NOT NULL,
    vigente_hasta date,
    activo boolean DEFAULT true NOT NULL,
    descripcion text,
    registrado_por_usuario_id integer,
    registrado_en timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT parametro_remuneracion_check CHECK (((vigente_hasta IS NULL) OR (vigente_hasta >= vigente_desde))),
    CONSTRAINT parametro_remuneracion_valor_check CHECK ((valor >= (0)::numeric))
);


ALTER TABLE planillas.parametro_remuneracion OWNER TO postgres;

--
-- TOC entry 8028 (class 0 OID 0)
-- Dependencies: 444
-- Name: TABLE parametro_remuneracion; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.parametro_remuneracion IS 'Parametros economicos configurables con vigencia, incluyendo multiplicadores de atraso y tarifas diferenciadas por cargo, departamento o modalidad.';


--
-- TOC entry 443 (class 1259 OID 66852)
-- Name: parametro_remuneracion_parametro_remuneracion_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.parametro_remuneracion_parametro_remuneracion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.parametro_remuneracion_parametro_remuneracion_id_seq OWNER TO postgres;

--
-- TOC entry 8029 (class 0 OID 0)
-- Dependencies: 443
-- Name: parametro_remuneracion_parametro_remuneracion_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.parametro_remuneracion_parametro_remuneracion_id_seq OWNED BY planillas.parametro_remuneracion.parametro_remuneracion_id;


--
-- TOC entry 458 (class 1259 OID 67067)
-- Name: periodo_planilla; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.periodo_planilla (
    periodo_planilla_id integer NOT NULL,
    anio smallint NOT NULL,
    mes smallint NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado planillas.enum_estado_planilla DEFAULT 'BORRADOR'::planillas.enum_estado_planilla NOT NULL,
    creado_por_usuario_id integer,
    aprobado_por_usuario_id integer,
    fecha_aprobacion timestamp with time zone,
    fecha_pago timestamp with time zone,
    observaciones text,
    CONSTRAINT periodo_planilla_anio_check CHECK (((anio >= 2000) AND (anio <= 2200))),
    CONSTRAINT periodo_planilla_check CHECK ((fecha_fin >= fecha_inicio)),
    CONSTRAINT periodo_planilla_mes_check CHECK (((mes >= 1) AND (mes <= 12)))
);


ALTER TABLE planillas.periodo_planilla OWNER TO postgres;

--
-- TOC entry 457 (class 1259 OID 67066)
-- Name: periodo_planilla_periodo_planilla_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.periodo_planilla_periodo_planilla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.periodo_planilla_periodo_planilla_id_seq OWNER TO postgres;

--
-- TOC entry 8030 (class 0 OID 0)
-- Dependencies: 457
-- Name: periodo_planilla_periodo_planilla_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.periodo_planilla_periodo_planilla_id_seq OWNED BY planillas.periodo_planilla.periodo_planilla_id;


--
-- TOC entry 448 (class 1259 OID 66904)
-- Name: programacion_semanal; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.programacion_semanal (
    programacion_semanal_id integer NOT NULL,
    empleado_id integer NOT NULL,
    tipo_turno_id integer NOT NULL,
    dia_semana smallint NOT NULL,
    vigente_desde date NOT NULL,
    vigente_hasta date,
    activo boolean DEFAULT true NOT NULL,
    observaciones text,
    asignado_por_usuario_id integer,
    registrado_en timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT programacion_semanal_check CHECK (((vigente_hasta IS NULL) OR (vigente_hasta >= vigente_desde))),
    CONSTRAINT programacion_semanal_dia_semana_check CHECK (((dia_semana >= 1) AND (dia_semana <= 7)))
);


ALTER TABLE planillas.programacion_semanal OWNER TO postgres;

--
-- TOC entry 8031 (class 0 OID 0)
-- Dependencies: 448
-- Name: TABLE programacion_semanal; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.programacion_semanal IS 'Plantilla recurrente semanal por empleado. Se utiliza para generar turnos_programados concretos para cada fecha del periodo.';


--
-- TOC entry 447 (class 1259 OID 66903)
-- Name: programacion_semanal_programacion_semanal_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.programacion_semanal_programacion_semanal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.programacion_semanal_programacion_semanal_id_seq OWNER TO postgres;

--
-- TOC entry 8032 (class 0 OID 0)
-- Dependencies: 447
-- Name: programacion_semanal_programacion_semanal_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.programacion_semanal_programacion_semanal_id_seq OWNED BY planillas.programacion_semanal.programacion_semanal_id;


--
-- TOC entry 442 (class 1259 OID 66818)
-- Name: tarifa_remuneracion; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.tarifa_remuneracion (
    tarifa_remuneracion_id integer NOT NULL,
    empleado_id integer NOT NULL,
    nombre_tarifa character varying(120) NOT NULL,
    modalidad planillas.enum_modalidad_remuneracion NOT NULL,
    importe numeric(14,2) NOT NULL,
    unidad character varying(20) NOT NULL,
    vigente_desde date NOT NULL,
    vigente_hasta date,
    activo boolean DEFAULT true NOT NULL,
    motivo_cambio text,
    registrado_por_usuario_id integer,
    registrado_en timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT tarifa_remuneracion_check CHECK (((vigente_hasta IS NULL) OR (vigente_hasta >= vigente_desde))),
    CONSTRAINT tarifa_remuneracion_check1 CHECK ((((modalidad = 'MENSUAL'::planillas.enum_modalidad_remuneracion) AND ((unidad)::text = 'MES'::text)) OR ((modalidad = 'POR_TURNO'::planillas.enum_modalidad_remuneracion) AND ((unidad)::text = 'TURNO'::text)))),
    CONSTRAINT tarifa_remuneracion_importe_check CHECK ((importe >= (0)::numeric)),
    CONSTRAINT tarifa_remuneracion_unidad_check CHECK (((unidad)::text = ANY ((ARRAY['MES'::character varying, 'TURNO'::character varying])::text[])))
);


ALTER TABLE planillas.tarifa_remuneracion OWNER TO postgres;

--
-- TOC entry 8033 (class 0 OID 0)
-- Dependencies: 442
-- Name: TABLE tarifa_remuneracion; Type: COMMENT; Schema: planillas; Owner: postgres
--

COMMENT ON TABLE planillas.tarifa_remuneracion IS 'Historial de tarifas por empleado y modalidad. Los cambios tienen vigencia y no modifican snapshots de planillas anteriores.';


--
-- TOC entry 441 (class 1259 OID 66817)
-- Name: tarifa_remuneracion_tarifa_remuneracion_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.tarifa_remuneracion_tarifa_remuneracion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.tarifa_remuneracion_tarifa_remuneracion_id_seq OWNER TO postgres;

--
-- TOC entry 8034 (class 0 OID 0)
-- Dependencies: 441
-- Name: tarifa_remuneracion_tarifa_remuneracion_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.tarifa_remuneracion_tarifa_remuneracion_id_seq OWNED BY planillas.tarifa_remuneracion.tarifa_remuneracion_id;


--
-- TOC entry 446 (class 1259 OID 66880)
-- Name: tipo_turno; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.tipo_turno (
    tipo_turno_id integer NOT NULL,
    codigo character varying(40) NOT NULL,
    nombre character varying(100) NOT NULL,
    tipo planillas.enum_tipo_turno NOT NULL,
    hora_inicio time without time zone NOT NULL,
    hora_fin time without time zone NOT NULL,
    tolerancia_minutos smallint DEFAULT 0 NOT NULL,
    duracion_descanso_minutos smallint DEFAULT 0 NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    CONSTRAINT tipo_turno_check CHECK ((hora_fin <> hora_inicio)),
    CONSTRAINT tipo_turno_duracion_descanso_minutos_check CHECK ((duracion_descanso_minutos >= 0)),
    CONSTRAINT tipo_turno_tolerancia_minutos_check CHECK ((tolerancia_minutos >= 0))
);


ALTER TABLE planillas.tipo_turno OWNER TO postgres;

--
-- TOC entry 445 (class 1259 OID 66879)
-- Name: tipo_turno_tipo_turno_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.tipo_turno_tipo_turno_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.tipo_turno_tipo_turno_id_seq OWNER TO postgres;

--
-- TOC entry 8035 (class 0 OID 0)
-- Dependencies: 445
-- Name: tipo_turno_tipo_turno_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.tipo_turno_tipo_turno_id_seq OWNED BY planillas.tipo_turno.tipo_turno_id;


--
-- TOC entry 450 (class 1259 OID 66940)
-- Name: turno_programado; Type: TABLE; Schema: planillas; Owner: postgres
--

CREATE TABLE planillas.turno_programado (
    turno_programado_id integer NOT NULL,
    empleado_id integer NOT NULL,
    tipo_turno_id integer NOT NULL,
    fecha date NOT NULL,
    hora_inicio timestamp with time zone NOT NULL,
    hora_fin timestamp with time zone NOT NULL,
    asignado_por_usuario_id integer,
    programacion_semanal_id integer,
    tarifa_turno_snapshot numeric(14,2),
    observaciones text,
    CONSTRAINT ck_turno_programado_horas CHECK ((hora_fin > hora_inicio)),
    CONSTRAINT turno_programado_tarifa_turno_snapshot_check CHECK (((tarifa_turno_snapshot IS NULL) OR (tarifa_turno_snapshot >= (0)::numeric)))
);


ALTER TABLE planillas.turno_programado OWNER TO postgres;

--
-- TOC entry 449 (class 1259 OID 66939)
-- Name: turno_programado_turno_programado_id_seq; Type: SEQUENCE; Schema: planillas; Owner: postgres
--

CREATE SEQUENCE planillas.turno_programado_turno_programado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE planillas.turno_programado_turno_programado_id_seq OWNER TO postgres;

--
-- TOC entry 8036 (class 0 OID 0)
-- Dependencies: 449
-- Name: turno_programado_turno_programado_id_seq; Type: SEQUENCE OWNED BY; Schema: planillas; Owner: postgres
--

ALTER SEQUENCE planillas.turno_programado_turno_programado_id_seq OWNED BY planillas.turno_programado.turno_programado_id;


--
-- TOC entry 298 (class 1259 OID 64271)
-- Name: anticipo; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.anticipo (
    anticipo_id integer NOT NULL,
    pago_id integer NOT NULL,
    reserva_id integer NOT NULL,
    importe_original numeric(14,2) NOT NULL,
    estado recepcion.enum_estado_anticipo DEFAULT 'DISPONIBLE'::recepcion.enum_estado_anticipo NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT anticipo_importe_original_check CHECK ((importe_original > (0)::numeric))
);


ALTER TABLE recepcion.anticipo OWNER TO postgres;

--
-- TOC entry 297 (class 1259 OID 64270)
-- Name: anticipo_anticipo_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.anticipo_anticipo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.anticipo_anticipo_id_seq OWNER TO postgres;

--
-- TOC entry 8037 (class 0 OID 0)
-- Dependencies: 297
-- Name: anticipo_anticipo_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.anticipo_anticipo_id_seq OWNED BY recepcion.anticipo.anticipo_id;


--
-- TOC entry 362 (class 1259 OID 65335)
-- Name: aplicacion_anticipo; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.aplicacion_anticipo (
    aplicacion_anticipo_id integer NOT NULL,
    anticipo_id integer NOT NULL,
    movimiento_cuenta_id integer NOT NULL,
    usuario_id integer,
    importe_aplicado numeric(14,2) NOT NULL,
    saldo_disponible numeric(14,2) NOT NULL,
    saldo_pendiente numeric(14,2) NOT NULL,
    fecha_aplicacion timestamp with time zone NOT NULL,
    observaciones text,
    estado recepcion.enum_estado_aplicacion DEFAULT 'APLICADA'::recepcion.enum_estado_aplicacion NOT NULL,
    fecha_anulacion timestamp with time zone,
    usuario_anulacion_id integer,
    CONSTRAINT aplicacion_anticipo_importe_aplicado_check CHECK ((importe_aplicado > (0)::numeric)),
    CONSTRAINT aplicacion_anticipo_saldo_disponible_check CHECK ((saldo_disponible >= (0)::numeric)),
    CONSTRAINT aplicacion_anticipo_saldo_pendiente_check CHECK ((saldo_pendiente >= (0)::numeric))
);


ALTER TABLE recepcion.aplicacion_anticipo OWNER TO postgres;

--
-- TOC entry 361 (class 1259 OID 65334)
-- Name: aplicacion_anticipo_aplicacion_anticipo_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.aplicacion_anticipo_aplicacion_anticipo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.aplicacion_anticipo_aplicacion_anticipo_id_seq OWNER TO postgres;

--
-- TOC entry 8038 (class 0 OID 0)
-- Dependencies: 361
-- Name: aplicacion_anticipo_aplicacion_anticipo_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.aplicacion_anticipo_aplicacion_anticipo_id_seq OWNED BY recepcion.aplicacion_anticipo.aplicacion_anticipo_id;


--
-- TOC entry 360 (class 1259 OID 65293)
-- Name: aplicacion_pago; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.aplicacion_pago (
    aplicacion_pago_id integer NOT NULL,
    pago_id integer NOT NULL,
    movimiento_cuenta_id integer NOT NULL,
    usuario_id integer,
    importe_aplicado numeric(14,2) NOT NULL,
    saldo_disponible numeric(14,2) NOT NULL,
    saldo_pendiente numeric(14,2) NOT NULL,
    fecha_aplicacion timestamp with time zone DEFAULT now() NOT NULL,
    observaciones text,
    estado recepcion.enum_estado_aplicacion DEFAULT 'APLICADA'::recepcion.enum_estado_aplicacion NOT NULL,
    fecha_anulacion timestamp with time zone,
    usuario_anulacion_id integer,
    CONSTRAINT aplicacion_pago_importe_aplicado_check CHECK ((importe_aplicado > (0)::numeric)),
    CONSTRAINT aplicacion_pago_saldo_disponible_check CHECK ((saldo_disponible >= (0)::numeric)),
    CONSTRAINT aplicacion_pago_saldo_pendiente_check CHECK ((saldo_pendiente >= (0)::numeric))
);


ALTER TABLE recepcion.aplicacion_pago OWNER TO postgres;

--
-- TOC entry 359 (class 1259 OID 65292)
-- Name: aplicacion_pago_aplicacion_pago_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.aplicacion_pago_aplicacion_pago_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.aplicacion_pago_aplicacion_pago_id_seq OWNER TO postgres;

--
-- TOC entry 8039 (class 0 OID 0)
-- Dependencies: 359
-- Name: aplicacion_pago_aplicacion_pago_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.aplicacion_pago_aplicacion_pago_id_seq OWNED BY recepcion.aplicacion_pago.aplicacion_pago_id;


--
-- TOC entry 261 (class 1259 OID 63743)
-- Name: cama; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.cama (
    cama_id integer NOT NULL,
    nombre character varying(255) NOT NULL,
    detalle character varying(255),
    descripcion text,
    icono character varying(255),
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL
);


ALTER TABLE recepcion.cama OWNER TO postgres;

--
-- TOC entry 260 (class 1259 OID 63742)
-- Name: cama_cama_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.cama_cama_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.cama_cama_id_seq OWNER TO postgres;

--
-- TOC entry 8040 (class 0 OID 0)
-- Dependencies: 260
-- Name: cama_cama_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.cama_cama_id_seq OWNED BY recepcion.cama.cama_id;


--
-- TOC entry 251 (class 1259 OID 63632)
-- Name: capacidad; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.capacidad (
    capacidad_id integer NOT NULL,
    tipo character varying(255) NOT NULL,
    detalle character varying(255),
    icono_capacidad character varying(255),
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL
);


ALTER TABLE recepcion.capacidad OWNER TO postgres;

--
-- TOC entry 250 (class 1259 OID 63631)
-- Name: capacidad_capacidad_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.capacidad_capacidad_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.capacidad_capacidad_id_seq OWNER TO postgres;

--
-- TOC entry 8041 (class 0 OID 0)
-- Dependencies: 250
-- Name: capacidad_capacidad_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.capacidad_capacidad_id_seq OWNED BY recepcion.capacidad.capacidad_id;


--
-- TOC entry 257 (class 1259 OID 63697)
-- Name: capacidad_grupo; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.capacidad_grupo (
    capacidad_habitacion_id integer NOT NULL,
    capacidad_id integer NOT NULL,
    grupo_id integer NOT NULL,
    cantidad integer NOT NULL,
    CONSTRAINT ck_capacidad_grupo_cantidad CHECK ((cantidad > 0))
);


ALTER TABLE recepcion.capacidad_grupo OWNER TO postgres;

--
-- TOC entry 256 (class 1259 OID 63696)
-- Name: capacidad_grupo_capacidad_habitacion_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.capacidad_grupo_capacidad_habitacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.capacidad_grupo_capacidad_habitacion_id_seq OWNER TO postgres;

--
-- TOC entry 8042 (class 0 OID 0)
-- Dependencies: 256
-- Name: capacidad_grupo_capacidad_habitacion_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.capacidad_grupo_capacidad_habitacion_id_seq OWNED BY recepcion.capacidad_grupo.capacidad_habitacion_id;


--
-- TOC entry 282 (class 1259 OID 64012)
-- Name: carpeta; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.carpeta (
    carpeta_id integer NOT NULL,
    numero integer NOT NULL,
    origen recepcion.enum_origen_carpeta NOT NULL,
    fecha_apertura timestamp with time zone DEFAULT now() NOT NULL,
    fecha_cierre timestamp with time zone,
    estado recepcion.enum_estado_carpeta DEFAULT 'ABIERTA'::recepcion.enum_estado_carpeta NOT NULL,
    observacion text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_carpeta_estado_fechas CHECK ((((estado = 'ABIERTA'::recepcion.enum_estado_carpeta) AND (fecha_cierre IS NULL)) OR ((estado = 'CERRADA'::recepcion.enum_estado_carpeta) AND (fecha_cierre IS NOT NULL)))),
    CONSTRAINT ck_carpeta_fechas CHECK (((fecha_cierre IS NULL) OR (fecha_cierre >= fecha_apertura)))
);


ALTER TABLE recepcion.carpeta OWNER TO postgres;

--
-- TOC entry 280 (class 1259 OID 64010)
-- Name: carpeta_carpeta_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.carpeta_carpeta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.carpeta_carpeta_id_seq OWNER TO postgres;

--
-- TOC entry 8043 (class 0 OID 0)
-- Dependencies: 280
-- Name: carpeta_carpeta_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.carpeta_carpeta_id_seq OWNED BY recepcion.carpeta.carpeta_id;


--
-- TOC entry 281 (class 1259 OID 64011)
-- Name: carpeta_numero_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.carpeta_numero_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.carpeta_numero_seq OWNER TO postgres;

--
-- TOC entry 8044 (class 0 OID 0)
-- Dependencies: 281
-- Name: carpeta_numero_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.carpeta_numero_seq OWNED BY recepcion.carpeta.numero;


--
-- TOC entry 245 (class 1259 OID 63589)
-- Name: categoria; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.categoria (
    categoria_id integer NOT NULL,
    nombre character varying(255) NOT NULL,
    descripcion text,
    precio_antes numeric(8,2) NOT NULL,
    precio_ahora numeric(8,2) NOT NULL,
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE recepcion.categoria OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 63588)
-- Name: categoria_categoria_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.categoria_categoria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.categoria_categoria_id_seq OWNER TO postgres;

--
-- TOC entry 8045 (class 0 OID 0)
-- Dependencies: 244
-- Name: categoria_categoria_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.categoria_categoria_id_seq OWNED BY recepcion.categoria.categoria_id;


--
-- TOC entry 265 (class 1259 OID 63781)
-- Name: categoria_lenceria; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.categoria_lenceria (
    categoria_lenceria_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL
);


ALTER TABLE recepcion.categoria_lenceria OWNER TO postgres;

--
-- TOC entry 264 (class 1259 OID 63780)
-- Name: categoria_lenceria_categoria_lenceria_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.categoria_lenceria_categoria_lenceria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.categoria_lenceria_categoria_lenceria_id_seq OWNER TO postgres;

--
-- TOC entry 8046 (class 0 OID 0)
-- Dependencies: 264
-- Name: categoria_lenceria_categoria_lenceria_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.categoria_lenceria_categoria_lenceria_id_seq OWNED BY recepcion.categoria_lenceria.categoria_lenceria_id;


--
-- TOC entry 350 (class 1259 OID 65095)
-- Name: comanda; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.comanda (
    comanda_id integer NOT NULL,
    registro_id integer NOT NULL,
    usuario_id integer NOT NULL,
    almacen_id integer NOT NULL,
    movimiento_inventario_id integer,
    numero integer,
    fecha_hora timestamp with time zone DEFAULT now() NOT NULL,
    observaciones text,
    total numeric(12,2) DEFAULT 0 NOT NULL,
    estado recepcion.enum_estado_registro DEFAULT 'ABIERTO'::recepcion.enum_estado_registro NOT NULL,
    CONSTRAINT comanda_total_check CHECK ((total >= (0)::numeric))
);


ALTER TABLE recepcion.comanda OWNER TO postgres;

--
-- TOC entry 349 (class 1259 OID 65094)
-- Name: comanda_comanda_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.comanda_comanda_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.comanda_comanda_id_seq OWNER TO postgres;

--
-- TOC entry 8047 (class 0 OID 0)
-- Dependencies: 349
-- Name: comanda_comanda_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.comanda_comanda_id_seq OWNED BY recepcion.comanda.comanda_id;


--
-- TOC entry 269 (class 1259 OID 63825)
-- Name: composicion_cama; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.composicion_cama (
    composicion_cama_id integer NOT NULL,
    cama_id integer NOT NULL,
    lenceria_id integer NOT NULL,
    cantidad_requerida smallint NOT NULL,
    obligatorio boolean DEFAULT true NOT NULL,
    CONSTRAINT composicion_cama_cantidad_requerida_check CHECK ((cantidad_requerida > 0))
);


ALTER TABLE recepcion.composicion_cama OWNER TO postgres;

--
-- TOC entry 268 (class 1259 OID 63824)
-- Name: composicion_cama_composicion_cama_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.composicion_cama_composicion_cama_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.composicion_cama_composicion_cama_id_seq OWNER TO postgres;

--
-- TOC entry 8048 (class 0 OID 0)
-- Dependencies: 268
-- Name: composicion_cama_composicion_cama_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.composicion_cama_composicion_cama_id_seq OWNED BY recepcion.composicion_cama.composicion_cama_id;


--
-- TOC entry 271 (class 1259 OID 63851)
-- Name: config_habitacion_lenceria; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.config_habitacion_lenceria (
    config_habitacion_lenceria_id integer CONSTRAINT config_habitacion_lenceria_config_habitacion_lenceria__not_null NOT NULL,
    habitacion_id integer NOT NULL,
    lenceria_id integer NOT NULL,
    cantidad_requerida integer NOT NULL,
    observaciones text,
    CONSTRAINT config_habitacion_lenceria_cantidad_requerida_check CHECK ((cantidad_requerida >= 0))
);


ALTER TABLE recepcion.config_habitacion_lenceria OWNER TO postgres;

--
-- TOC entry 270 (class 1259 OID 63850)
-- Name: config_habitacion_lenceria_config_habitacion_lenceria_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.config_habitacion_lenceria_config_habitacion_lenceria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.config_habitacion_lenceria_config_habitacion_lenceria_id_seq OWNER TO postgres;

--
-- TOC entry 8049 (class 0 OID 0)
-- Dependencies: 270
-- Name: config_habitacion_lenceria_config_habitacion_lenceria_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.config_habitacion_lenceria_config_habitacion_lenceria_id_seq OWNED BY recepcion.config_habitacion_lenceria.config_habitacion_lenceria_id;


--
-- TOC entry 352 (class 1259 OID 65137)
-- Name: detalle_comanda; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.detalle_comanda (
    detalle_comanda_id integer NOT NULL,
    comanda_id integer NOT NULL,
    producto_id integer NOT NULL,
    descripcion character varying(250) NOT NULL,
    cantidad numeric(14,3) NOT NULL,
    precio_unitario numeric(12,2) NOT NULL,
    costo_unitario numeric(14,4) NOT NULL,
    subtotal numeric(12,2) GENERATED ALWAYS AS (round((cantidad * precio_unitario), 2)) STORED,
    detalle_movimiento_id integer,
    CONSTRAINT detalle_comanda_cantidad_check CHECK ((cantidad > (0)::numeric)),
    CONSTRAINT detalle_comanda_costo_unitario_check CHECK ((costo_unitario >= (0)::numeric)),
    CONSTRAINT detalle_comanda_precio_unitario_check CHECK ((precio_unitario >= (0)::numeric))
);


ALTER TABLE recepcion.detalle_comanda OWNER TO postgres;

--
-- TOC entry 351 (class 1259 OID 65136)
-- Name: detalle_comanda_detalle_comanda_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.detalle_comanda_detalle_comanda_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.detalle_comanda_detalle_comanda_id_seq OWNER TO postgres;

--
-- TOC entry 8050 (class 0 OID 0)
-- Dependencies: 351
-- Name: detalle_comanda_detalle_comanda_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.detalle_comanda_detalle_comanda_id_seq OWNED BY recepcion.detalle_comanda.detalle_comanda_id;


--
-- TOC entry 364 (class 1259 OID 65376)
-- Name: detalle_devolucion; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.detalle_devolucion (
    detalle_devolucion_id integer NOT NULL,
    devolucion_id integer NOT NULL,
    pago_id integer,
    anticipo_id integer,
    aplicacion_pago_id integer,
    aplicacion_anticipo_id integer,
    importe_devuelto numeric(14,2) NOT NULL,
    observaciones text,
    CONSTRAINT ck_detalle_devolucion_aplicacion CHECK ((((aplicacion_pago_id IS NULL) AND (aplicacion_anticipo_id IS NULL)) OR ((aplicacion_pago_id IS NOT NULL) AND (aplicacion_anticipo_id IS NULL) AND (pago_id IS NOT NULL) AND (anticipo_id IS NULL)) OR ((aplicacion_pago_id IS NULL) AND (aplicacion_anticipo_id IS NOT NULL) AND (pago_id IS NULL) AND (anticipo_id IS NOT NULL)))),
    CONSTRAINT ck_detalle_devolucion_origen CHECK ((num_nonnulls(pago_id, anticipo_id) = 1)),
    CONSTRAINT detalle_devolucion_importe_devuelto_check CHECK ((importe_devuelto > (0)::numeric))
);


ALTER TABLE recepcion.detalle_devolucion OWNER TO postgres;

--
-- TOC entry 363 (class 1259 OID 65375)
-- Name: detalle_devolucion_detalle_devolucion_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.detalle_devolucion_detalle_devolucion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.detalle_devolucion_detalle_devolucion_id_seq OWNER TO postgres;

--
-- TOC entry 8051 (class 0 OID 0)
-- Dependencies: 363
-- Name: detalle_devolucion_detalle_devolucion_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.detalle_devolucion_detalle_devolucion_id_seq OWNED BY recepcion.detalle_devolucion.detalle_devolucion_id;


--
-- TOC entry 296 (class 1259 OID 64254)
-- Name: detalle_pago; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.detalle_pago (
    detalle_pago_id integer NOT NULL,
    pago_id integer NOT NULL,
    concepto character varying(200) NOT NULL,
    importe numeric(14,2) NOT NULL,
    CONSTRAINT detalle_pago_importe_check CHECK ((importe > (0)::numeric))
);


ALTER TABLE recepcion.detalle_pago OWNER TO postgres;

--
-- TOC entry 295 (class 1259 OID 64253)
-- Name: detalle_pago_detalle_pago_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.detalle_pago_detalle_pago_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.detalle_pago_detalle_pago_id_seq OWNER TO postgres;

--
-- TOC entry 8052 (class 0 OID 0)
-- Dependencies: 295
-- Name: detalle_pago_detalle_pago_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.detalle_pago_detalle_pago_id_seq OWNED BY recepcion.detalle_pago.detalle_pago_id;


--
-- TOC entry 356 (class 1259 OID 65206)
-- Name: detalle_servicio; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.detalle_servicio (
    detalle_servicio_id integer NOT NULL,
    servicio_id integer NOT NULL,
    descripcion character varying(250),
    cantidad integer DEFAULT 1 NOT NULL,
    precio_unitario numeric(12,2) NOT NULL,
    subtotal numeric(12,2) GENERATED ALWAYS AS (round(((cantidad)::numeric * precio_unitario), 2)) STORED,
    estado character varying(20) DEFAULT 'SOLICITADO'::character varying NOT NULL,
    CONSTRAINT detalle_servicio_cantidad_check CHECK ((cantidad > 0)),
    CONSTRAINT detalle_servicio_estado_check CHECK (((estado)::text = ANY ((ARRAY['SOLICITADO'::character varying, 'PRESTADO'::character varying, 'ANULADO'::character varying])::text[]))),
    CONSTRAINT detalle_servicio_precio_unitario_check CHECK ((precio_unitario >= (0)::numeric))
);


ALTER TABLE recepcion.detalle_servicio OWNER TO postgres;

--
-- TOC entry 355 (class 1259 OID 65205)
-- Name: detalle_servicio_detalle_servicio_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.detalle_servicio_detalle_servicio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.detalle_servicio_detalle_servicio_id_seq OWNER TO postgres;

--
-- TOC entry 8053 (class 0 OID 0)
-- Dependencies: 355
-- Name: detalle_servicio_detalle_servicio_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.detalle_servicio_detalle_servicio_id_seq OWNED BY recepcion.detalle_servicio.detalle_servicio_id;


--
-- TOC entry 300 (class 1259 OID 64304)
-- Name: devolucion; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.devolucion (
    devolucion_id integer NOT NULL,
    registro_id integer,
    reserva_id integer,
    numero_devolucion character varying(40) NOT NULL,
    fecha_solicitud timestamp with time zone DEFAULT now() NOT NULL,
    fecha_aprobacion timestamp with time zone,
    fecha_realizacion timestamp with time zone,
    importe_total numeric(14,2) NOT NULL,
    motivo text NOT NULL,
    estado recepcion.enum_estado_devolucion DEFAULT 'PENDIENTE'::recepcion.enum_estado_devolucion NOT NULL,
    usuario_solicita_id integer NOT NULL,
    usuario_aprueba_id integer,
    usuario_realiza_id integer,
    observaciones text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_devolucion_fechas CHECK ((((estado <> 'REALIZADA'::recepcion.enum_estado_devolucion) OR (fecha_realizacion IS NOT NULL)) AND ((estado <> 'APROBADA'::recepcion.enum_estado_devolucion) OR (fecha_aprobacion IS NOT NULL)))),
    CONSTRAINT ck_devolucion_origen CHECK (((registro_id IS NOT NULL) OR (reserva_id IS NOT NULL))),
    CONSTRAINT devolucion_importe_total_check CHECK ((importe_total > (0)::numeric))
);


ALTER TABLE recepcion.devolucion OWNER TO postgres;

--
-- TOC entry 299 (class 1259 OID 64303)
-- Name: devolucion_devolucion_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.devolucion_devolucion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.devolucion_devolucion_id_seq OWNER TO postgres;

--
-- TOC entry 8054 (class 0 OID 0)
-- Dependencies: 299
-- Name: devolucion_devolucion_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.devolucion_devolucion_id_seq OWNED BY recepcion.devolucion.devolucion_id;


--
-- TOC entry 275 (class 1259 OID 63911)
-- Name: estancia; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.estancia (
    estancia_id integer NOT NULL,
    hospedaje_id integer NOT NULL,
    fecha_inicio timestamp with time zone NOT NULL,
    fecha_fin timestamp with time zone NOT NULL,
    noches integer NOT NULL,
    precio numeric(14,2) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_estancia_rango CHECK ((fecha_fin > fecha_inicio)),
    CONSTRAINT estancia_noches_check CHECK ((noches >= 1)),
    CONSTRAINT estancia_precio_check CHECK ((precio >= (0)::numeric))
);


ALTER TABLE recepcion.estancia OWNER TO postgres;

--
-- TOC entry 274 (class 1259 OID 63910)
-- Name: estancia_estancia_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.estancia_estancia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.estancia_estancia_id_seq OWNER TO postgres;

--
-- TOC entry 8055 (class 0 OID 0)
-- Dependencies: 274
-- Name: estancia_estancia_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.estancia_estancia_id_seq OWNED BY recepcion.estancia.estancia_id;


--
-- TOC entry 255 (class 1259 OID 63679)
-- Name: grupo; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.grupo (
    grupo_id integer NOT NULL,
    nombre character varying(255) NOT NULL,
    cantidad_total integer DEFAULT 0 NOT NULL
);


ALTER TABLE recepcion.grupo OWNER TO postgres;

--
-- TOC entry 254 (class 1259 OID 63678)
-- Name: grupo_grupo_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.grupo_grupo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.grupo_grupo_id_seq OWNER TO postgres;

--
-- TOC entry 8056 (class 0 OID 0)
-- Dependencies: 254
-- Name: grupo_grupo_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.grupo_grupo_id_seq OWNED BY recepcion.grupo.grupo_id;


--
-- TOC entry 482 (class 1259 OID 75685)
-- Name: grupo_reserva; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.grupo_reserva (
    grupo_reserva_id integer NOT NULL,
    persona_id integer NOT NULL,
    codigo_grupo character varying(40) NOT NULL,
    nombre_grupo character varying(150),
    fecha_inicio date NOT NULL,
    fecha_final date NOT NULL,
    observaciones text,
    estado recepcion.enum_estado_reserva DEFAULT 'PENDIENTE'::recepcion.enum_estado_reserva NOT NULL,
    usuario_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_grupo_reserva_codigo CHECK ((btrim((codigo_grupo)::text) <> ''::text)),
    CONSTRAINT ck_grupo_reserva_fechas CHECK ((fecha_final > fecha_inicio))
);


ALTER TABLE recepcion.grupo_reserva OWNER TO postgres;

--
-- TOC entry 481 (class 1259 OID 75684)
-- Name: grupo_reserva_grupo_reserva_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.grupo_reserva_grupo_reserva_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.grupo_reserva_grupo_reserva_id_seq OWNER TO postgres;

--
-- TOC entry 8057 (class 0 OID 0)
-- Dependencies: 481
-- Name: grupo_reserva_grupo_reserva_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.grupo_reserva_grupo_reserva_id_seq OWNED BY recepcion.grupo_reserva.grupo_reserva_id;


--
-- TOC entry 253 (class 1259 OID 63645)
-- Name: habitacion; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.habitacion (
    habitacion_id integer NOT NULL,
    categoria_id integer NOT NULL,
    nivel_id integer NOT NULL,
    numero character varying(20) NOT NULL,
    nombre character varying(255) NOT NULL,
    detalle character varying(255),
    descripcion text,
    estado recepcion.enum_estado_habitacion DEFAULT 'VACANTE'::recepcion.enum_estado_habitacion NOT NULL,
    activo comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    posicion integer DEFAULT 0
);


ALTER TABLE recepcion.habitacion OWNER TO postgres;

--
-- TOC entry 263 (class 1259 OID 63756)
-- Name: habitacion_cama; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.habitacion_cama (
    habitacion_cama_id integer NOT NULL,
    habitacion_id integer NOT NULL,
    cama_id integer NOT NULL,
    cantidad smallint DEFAULT 1 NOT NULL,
    referencia character varying(200),
    CONSTRAINT habitacion_cama_cantidad_check CHECK ((cantidad > 0))
);


ALTER TABLE recepcion.habitacion_cama OWNER TO postgres;

--
-- TOC entry 262 (class 1259 OID 63755)
-- Name: habitacion_cama_habitacion_cama_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.habitacion_cama_habitacion_cama_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.habitacion_cama_habitacion_cama_id_seq OWNER TO postgres;

--
-- TOC entry 8058 (class 0 OID 0)
-- Dependencies: 262
-- Name: habitacion_cama_habitacion_cama_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.habitacion_cama_habitacion_cama_id_seq OWNED BY recepcion.habitacion_cama.habitacion_cama_id;


--
-- TOC entry 480 (class 1259 OID 75656)
-- Name: habitacion_cama_lenceria; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.habitacion_cama_lenceria (
    habitacion_cama_lenceria_id integer NOT NULL,
    habitacion_cama_id integer NOT NULL,
    lenceria_id integer NOT NULL,
    cantidad_requerida smallint DEFAULT 1 NOT NULL,
    obligatorio boolean DEFAULT true NOT NULL,
    observaciones character varying(500),
    CONSTRAINT habitacion_cama_lenceria_cantidad_requerida_check CHECK ((cantidad_requerida >= 0))
);


ALTER TABLE recepcion.habitacion_cama_lenceria OWNER TO postgres;

--
-- TOC entry 479 (class 1259 OID 75655)
-- Name: habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq OWNER TO postgres;

--
-- TOC entry 8059 (class 0 OID 0)
-- Dependencies: 479
-- Name: habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq OWNED BY recepcion.habitacion_cama_lenceria.habitacion_cama_lenceria_id;


--
-- TOC entry 476 (class 1259 OID 67431)
-- Name: habitacion_grupo; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.habitacion_grupo (
    habitacion_grupo_id integer NOT NULL,
    habitacion_id integer NOT NULL,
    grupo_id integer NOT NULL,
    prioridad boolean DEFAULT false NOT NULL
);


ALTER TABLE recepcion.habitacion_grupo OWNER TO postgres;

--
-- TOC entry 475 (class 1259 OID 67430)
-- Name: habitacion_grupo_habitacion_grupo_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.habitacion_grupo_habitacion_grupo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.habitacion_grupo_habitacion_grupo_id_seq OWNER TO postgres;

--
-- TOC entry 8060 (class 0 OID 0)
-- Dependencies: 475
-- Name: habitacion_grupo_habitacion_grupo_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.habitacion_grupo_habitacion_grupo_id_seq OWNED BY recepcion.habitacion_grupo.habitacion_grupo_id;


--
-- TOC entry 252 (class 1259 OID 63644)
-- Name: habitacion_habitacion_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.habitacion_habitacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.habitacion_habitacion_id_seq OWNER TO postgres;

--
-- TOC entry 8061 (class 0 OID 0)
-- Dependencies: 252
-- Name: habitacion_habitacion_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.habitacion_habitacion_id_seq OWNED BY recepcion.habitacion.habitacion_id;


--
-- TOC entry 484 (class 1259 OID 75726)
-- Name: historial_reserva; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.historial_reserva (
    historial_reserva_id integer NOT NULL,
    reserva_id integer NOT NULL,
    usuario_id integer,
    accion character varying(40) NOT NULL,
    fecha_accion timestamp with time zone DEFAULT now() NOT NULL,
    datos_anteriores jsonb,
    datos_nuevos jsonb,
    observaciones text,
    CONSTRAINT ck_historial_reserva_accion CHECK ((btrim((accion)::text) <> ''::text))
);


ALTER TABLE recepcion.historial_reserva OWNER TO postgres;

--
-- TOC entry 483 (class 1259 OID 75725)
-- Name: historial_reserva_historial_reserva_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.historial_reserva_historial_reserva_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.historial_reserva_historial_reserva_id_seq OWNER TO postgres;

--
-- TOC entry 8062 (class 0 OID 0)
-- Dependencies: 483
-- Name: historial_reserva_historial_reserva_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.historial_reserva_historial_reserva_id_seq OWNED BY recepcion.historial_reserva.historial_reserva_id;


--
-- TOC entry 273 (class 1259 OID 63877)
-- Name: hospedaje; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.hospedaje (
    hospedaje_id integer NOT NULL,
    habitacion_id integer NOT NULL,
    fecha_inicial date NOT NULL,
    hora_inicial time without time zone DEFAULT '08:00:00'::time without time zone NOT NULL,
    fecha_final date NOT NULL,
    hora_final time without time zone DEFAULT '12:00:00'::time without time zone NOT NULL,
    noches integer DEFAULT 1 NOT NULL,
    precio_noche numeric(8,2) NOT NULL,
    observacion text,
    estado recepcion.enum_estado_hospedaje DEFAULT 'INICIADO'::recepcion.enum_estado_hospedaje NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_hospedaje_rango CHECK (((fecha_final + hora_final) > (fecha_inicial + hora_inicial))),
    CONSTRAINT hospedaje_noches_check CHECK ((noches >= 1)),
    CONSTRAINT hospedaje_precio_noche_check CHECK ((precio_noche >= (0)::numeric))
);


ALTER TABLE recepcion.hospedaje OWNER TO postgres;

--
-- TOC entry 272 (class 1259 OID 63876)
-- Name: hospedaje_hospedaje_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.hospedaje_hospedaje_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.hospedaje_hospedaje_id_seq OWNER TO postgres;

--
-- TOC entry 8063 (class 0 OID 0)
-- Dependencies: 272
-- Name: hospedaje_hospedaje_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.hospedaje_hospedaje_id_seq OWNED BY recepcion.hospedaje.hospedaje_id;


--
-- TOC entry 478 (class 1259 OID 75632)
-- Name: imagen_habitacion; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.imagen_habitacion (
    imagen_habitacion_id integer NOT NULL,
    habitacion_id integer NOT NULL,
    url text NOT NULL,
    nombre character varying(255),
    orden smallint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_imagen_habitacion_orden CHECK (((orden >= 1) AND (orden <= 10)))
);


ALTER TABLE recepcion.imagen_habitacion OWNER TO postgres;

--
-- TOC entry 477 (class 1259 OID 75631)
-- Name: imagen_habitacion_imagen_habitacion_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.imagen_habitacion_imagen_habitacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.imagen_habitacion_imagen_habitacion_id_seq OWNER TO postgres;

--
-- TOC entry 8064 (class 0 OID 0)
-- Dependencies: 477
-- Name: imagen_habitacion_imagen_habitacion_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.imagen_habitacion_imagen_habitacion_id_seq OWNED BY recepcion.imagen_habitacion.imagen_habitacion_id;


--
-- TOC entry 267 (class 1259 OID 63796)
-- Name: lenceria; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.lenceria (
    lenceria_id integer NOT NULL,
    categoria_lenceria_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    controla_por_unidad boolean DEFAULT true NOT NULL,
    estado_conservacion recepcion.enum_estado_conservacion_lenceria DEFAULT 'NUEVA'::recepcion.enum_estado_conservacion_lenceria NOT NULL,
    estado_limpieza recepcion.enum_estado_limpieza_lenceria DEFAULT 'LIMPIA'::recepcion.enum_estado_limpieza_lenceria NOT NULL,
    estado_mantenimiento recepcion.enum_estado_mantenimiento_lenceria DEFAULT 'NO_REQUIERE'::recepcion.enum_estado_mantenimiento_lenceria NOT NULL,
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL,
    producto_id integer
);


ALTER TABLE recepcion.lenceria OWNER TO postgres;

--
-- TOC entry 266 (class 1259 OID 63795)
-- Name: lenceria_lenceria_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.lenceria_lenceria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.lenceria_lenceria_id_seq OWNER TO postgres;

--
-- TOC entry 8065 (class 0 OID 0)
-- Dependencies: 266
-- Name: lenceria_lenceria_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.lenceria_lenceria_id_seq OWNED BY recepcion.lenceria.lenceria_id;


--
-- TOC entry 288 (class 1259 OID 64118)
-- Name: mensaje; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.mensaje (
    mensaje_id integer NOT NULL,
    registro_id integer,
    reserva_id integer,
    usuario_origen_id integer,
    persona_origen_id integer,
    nombre_origen_externo character varying(160),
    origen recepcion.enum_origen_mensaje NOT NULL,
    asunto character varying(180) NOT NULL,
    contenido text NOT NULL,
    prioridad recepcion.enum_prioridad_mensaje DEFAULT 'MEDIA'::recepcion.enum_prioridad_mensaje NOT NULL,
    estado recepcion.enum_estado_mensaje DEFAULT 'PENDIENTE'::recepcion.enum_estado_mensaje NOT NULL,
    fecha_limite timestamp with time zone,
    completado_en timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_mensaje_origen CHECK (((usuario_origen_id IS NOT NULL) OR (persona_origen_id IS NOT NULL) OR (nombre_origen_externo IS NOT NULL) OR (origen = 'SISTEMA'::recepcion.enum_origen_mensaje)))
);


ALTER TABLE recepcion.mensaje OWNER TO postgres;

--
-- TOC entry 287 (class 1259 OID 64117)
-- Name: mensaje_mensaje_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.mensaje_mensaje_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.mensaje_mensaje_id_seq OWNER TO postgres;

--
-- TOC entry 8066 (class 0 OID 0)
-- Dependencies: 287
-- Name: mensaje_mensaje_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.mensaje_mensaje_id_seq OWNED BY recepcion.mensaje.mensaje_id;


--
-- TOC entry 291 (class 1259 OID 64183)
-- Name: metodo_pago_metodo_pago_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.metodo_pago_metodo_pago_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.metodo_pago_metodo_pago_id_seq OWNER TO postgres;

--
-- TOC entry 8067 (class 0 OID 0)
-- Dependencies: 291
-- Name: metodo_pago_metodo_pago_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.metodo_pago_metodo_pago_id_seq OWNED BY recepcion.metodo_pago.metodo_pago_id;


--
-- TOC entry 358 (class 1259 OID 65229)
-- Name: movimiento_cuenta; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.movimiento_cuenta (
    movimiento_cuenta_id integer NOT NULL,
    registro_id integer,
    estancia_id integer,
    comanda_id integer,
    servicio_id integer,
    pago_id integer,
    anticipo_id integer,
    devolucion_id integer,
    tipo recepcion.enum_tipo_movimiento_cuenta NOT NULL,
    concepto character varying(250) NOT NULL,
    fecha_movimiento timestamp with time zone DEFAULT now() NOT NULL,
    cargo numeric(14,2) DEFAULT 0 NOT NULL,
    abono numeric(14,2) DEFAULT 0 NOT NULL,
    observaciones text,
    registrado_por_usuario_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_movimiento_cuenta_origen CHECK ((((tipo = 'HOSPEDAJE'::recepcion.enum_tipo_movimiento_cuenta) AND (estancia_id IS NOT NULL) AND (num_nonnulls(estancia_id, comanda_id, servicio_id, pago_id, anticipo_id, devolucion_id) = 1)) OR ((tipo = 'CONSUMO_PRODUCTO'::recepcion.enum_tipo_movimiento_cuenta) AND (comanda_id IS NOT NULL) AND (num_nonnulls(estancia_id, comanda_id, servicio_id, pago_id, anticipo_id, devolucion_id) = 1)) OR ((tipo = 'CONSUMO_SERVICIO'::recepcion.enum_tipo_movimiento_cuenta) AND (servicio_id IS NOT NULL) AND (num_nonnulls(estancia_id, comanda_id, servicio_id, pago_id, anticipo_id, devolucion_id) = 1)) OR ((tipo = 'PAGO'::recepcion.enum_tipo_movimiento_cuenta) AND (pago_id IS NOT NULL) AND (num_nonnulls(estancia_id, comanda_id, servicio_id, pago_id, anticipo_id, devolucion_id) = 1)) OR ((tipo = 'ANTICIPO'::recepcion.enum_tipo_movimiento_cuenta) AND (pago_id IS NOT NULL) AND (anticipo_id IS NOT NULL) AND (num_nonnulls(estancia_id, comanda_id, servicio_id, devolucion_id) = 0)) OR ((tipo = 'DEVOLUCION'::recepcion.enum_tipo_movimiento_cuenta) AND (devolucion_id IS NOT NULL) AND (num_nonnulls(estancia_id, comanda_id, servicio_id, pago_id) = 0)) OR ((tipo = ANY (ARRAY['DESCUENTO'::recepcion.enum_tipo_movimiento_cuenta, 'AJUSTE_CARGO'::recepcion.enum_tipo_movimiento_cuenta, 'AJUSTE_ABONO'::recepcion.enum_tipo_movimiento_cuenta])) AND (num_nonnulls(estancia_id, comanda_id, servicio_id, pago_id, anticipo_id, devolucion_id) = 0)))),
    CONSTRAINT ck_movimiento_cuenta_un_solo_importe CHECK ((((tipo = 'DEVOLUCION'::recepcion.enum_tipo_movimiento_cuenta) AND (cargo = (0)::numeric) AND (abono > (0)::numeric)) OR ((tipo <> 'DEVOLUCION'::recepcion.enum_tipo_movimiento_cuenta) AND (((cargo > (0)::numeric) AND (abono = (0)::numeric)) OR ((abono > (0)::numeric) AND (cargo = (0)::numeric)))))),
    CONSTRAINT movimiento_cuenta_abono_check CHECK ((abono >= (0)::numeric)),
    CONSTRAINT movimiento_cuenta_cargo_check CHECK ((cargo >= (0)::numeric))
);


ALTER TABLE recepcion.movimiento_cuenta OWNER TO postgres;

--
-- TOC entry 357 (class 1259 OID 65228)
-- Name: movimiento_cuenta_movimiento_cuenta_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.movimiento_cuenta_movimiento_cuenta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.movimiento_cuenta_movimiento_cuenta_id_seq OWNER TO postgres;

--
-- TOC entry 8068 (class 0 OID 0)
-- Dependencies: 357
-- Name: movimiento_cuenta_movimiento_cuenta_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.movimiento_cuenta_movimiento_cuenta_id_seq OWNED BY recepcion.movimiento_cuenta.movimiento_cuenta_id;


--
-- TOC entry 249 (class 1259 OID 63619)
-- Name: nivel; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.nivel (
    nivel_id integer NOT NULL,
    nombre character varying(255) NOT NULL,
    descripcion text,
    icono_nivel character varying(255),
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL
);


ALTER TABLE recepcion.nivel OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 63618)
-- Name: nivel_nivel_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.nivel_nivel_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.nivel_nivel_id_seq OWNER TO postgres;

--
-- TOC entry 8069 (class 0 OID 0)
-- Dependencies: 248
-- Name: nivel_nivel_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.nivel_nivel_id_seq OWNED BY recepcion.nivel.nivel_id;


--
-- TOC entry 294 (class 1259 OID 64208)
-- Name: pago; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.pago (
    pago_id integer NOT NULL,
    registro_id integer,
    reserva_id integer,
    usuario_id integer NOT NULL,
    metodo_pago_id integer NOT NULL,
    numero_pago integer DEFAULT 1 NOT NULL,
    fecha_pago timestamp with time zone DEFAULT now() NOT NULL,
    importe numeric(14,2) NOT NULL,
    referencia character varying(150),
    comprobante_url text,
    estado recepcion.enum_estado_pago DEFAULT 'REGISTRADO'::recepcion.enum_estado_pago NOT NULL,
    observaciones text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_pago_origen CHECK ((num_nonnulls(registro_id, reserva_id) >= 1)),
    CONSTRAINT pago_importe_check CHECK ((importe > (0)::numeric)),
    CONSTRAINT pago_numero_pago_check CHECK ((numero_pago >= 1))
);


ALTER TABLE recepcion.pago OWNER TO postgres;

--
-- TOC entry 293 (class 1259 OID 64207)
-- Name: pago_pago_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.pago_pago_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.pago_pago_id_seq OWNER TO postgres;

--
-- TOC entry 8070 (class 0 OID 0)
-- Dependencies: 293
-- Name: pago_pago_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.pago_pago_id_seq OWNED BY recepcion.pago.pago_id;


--
-- TOC entry 279 (class 1259 OID 63985)
-- Name: persona_reserva; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.persona_reserva (
    persona_reserva_id integer NOT NULL,
    reserva_id integer NOT NULL,
    persona_id integer NOT NULL,
    es_titular boolean DEFAULT false NOT NULL,
    observaciones text
);


ALTER TABLE recepcion.persona_reserva OWNER TO postgres;

--
-- TOC entry 278 (class 1259 OID 63984)
-- Name: persona_reserva_persona_reserva_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.persona_reserva_persona_reserva_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.persona_reserva_persona_reserva_id_seq OWNER TO postgres;

--
-- TOC entry 8071 (class 0 OID 0)
-- Dependencies: 278
-- Name: persona_reserva_persona_reserva_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.persona_reserva_persona_reserva_id_seq OWNED BY recepcion.persona_reserva.persona_reserva_id;


--
-- TOC entry 284 (class 1259 OID 64037)
-- Name: registro; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.registro (
    registro_id integer NOT NULL,
    carpeta_id integer NOT NULL,
    hospedaje_id integer NOT NULL,
    reserva_id integer,
    numero integer DEFAULT 0 NOT NULL,
    tipo_estadia recepcion.enum_tipo_reserva DEFAULT 'NORMAL'::recepcion.enum_tipo_reserva NOT NULL,
    fecha_check_in timestamp with time zone DEFAULT now() NOT NULL,
    fecha_check_out timestamp with time zone,
    tipo_salida recepcion.enum_salida_registro DEFAULT 'CHECK-OUT'::recepcion.enum_salida_registro NOT NULL,
    estado recepcion.enum_estado_registro DEFAULT 'ABIERTO'::recepcion.enum_estado_registro NOT NULL,
    usuario_check_in_id integer,
    usuario_check_out_id integer,
    facturado boolean DEFAULT false NOT NULL,
    observaciones text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_registro_fechas CHECK (((fecha_check_out IS NULL) OR (fecha_check_out >= fecha_check_in)))
);


ALTER TABLE recepcion.registro OWNER TO postgres;

--
-- TOC entry 286 (class 1259 OID 64091)
-- Name: registro_persona; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.registro_persona (
    registro_persona_id integer NOT NULL,
    registro_id integer NOT NULL,
    persona_id integer NOT NULL,
    fecha_ingreso timestamp with time zone,
    fecha_salida timestamp with time zone,
    es_titular boolean DEFAULT false NOT NULL,
    observaciones text,
    CONSTRAINT ck_registro_persona_fechas CHECK (((fecha_salida IS NULL) OR (fecha_salida >= fecha_ingreso)))
);


ALTER TABLE recepcion.registro_persona OWNER TO postgres;

--
-- TOC entry 285 (class 1259 OID 64090)
-- Name: registro_persona_registro_persona_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.registro_persona_registro_persona_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.registro_persona_registro_persona_id_seq OWNER TO postgres;

--
-- TOC entry 8072 (class 0 OID 0)
-- Dependencies: 285
-- Name: registro_persona_registro_persona_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.registro_persona_registro_persona_id_seq OWNED BY recepcion.registro_persona.registro_persona_id;


--
-- TOC entry 283 (class 1259 OID 64036)
-- Name: registro_registro_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.registro_registro_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.registro_registro_id_seq OWNER TO postgres;

--
-- TOC entry 8073 (class 0 OID 0)
-- Dependencies: 283
-- Name: registro_registro_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.registro_registro_id_seq OWNED BY recepcion.registro.registro_id;


--
-- TOC entry 277 (class 1259 OID 63934)
-- Name: reserva; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.reserva (
    reserva_id integer NOT NULL,
    hospedaje_id integer NOT NULL,
    habitacion_id integer NOT NULL,
    usuario_id integer NOT NULL,
    codigo_reserva character varying(40) NOT NULL,
    fecha_solicitud timestamp with time zone DEFAULT now() NOT NULL,
    cantidad_adultos smallint DEFAULT 1 NOT NULL,
    cantidad_ninos smallint DEFAULT 0 NOT NULL,
    observaciones text,
    tipo recepcion.enum_tipo_reserva DEFAULT 'NORMAL'::recepcion.enum_tipo_reserva NOT NULL,
    origen recepcion.enum_origen_reserva DEFAULT 'RECEPCION'::recepcion.enum_origen_reserva NOT NULL,
    estado recepcion.enum_estado_reserva DEFAULT 'PENDIENTE'::recepcion.enum_estado_reserva NOT NULL,
    condicion recepcion.enum_condicion_reserva DEFAULT 'HABILITADO'::recepcion.enum_condicion_reserva NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    grupo_reserva_id integer,
    CONSTRAINT reserva_cantidad_adultos_check CHECK ((cantidad_adultos >= 1)),
    CONSTRAINT reserva_cantidad_ninos_check CHECK ((cantidad_ninos >= 0))
);


ALTER TABLE recepcion.reserva OWNER TO postgres;

--
-- TOC entry 276 (class 1259 OID 63933)
-- Name: reserva_reserva_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.reserva_reserva_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.reserva_reserva_id_seq OWNER TO postgres;

--
-- TOC entry 8074 (class 0 OID 0)
-- Dependencies: 276
-- Name: reserva_reserva_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.reserva_reserva_id_seq OWNED BY recepcion.reserva.reserva_id;


--
-- TOC entry 290 (class 1259 OID 64158)
-- Name: seguimiento_mensaje; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.seguimiento_mensaje (
    seguimiento_mensaje_id integer NOT NULL,
    mensaje_id integer NOT NULL,
    usuario_id integer NOT NULL,
    accion recepcion.enum_accion_mensaje DEFAULT 'PENDIENTE'::recepcion.enum_accion_mensaje NOT NULL,
    comentario text,
    fecha_accion timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE recepcion.seguimiento_mensaje OWNER TO postgres;

--
-- TOC entry 289 (class 1259 OID 64157)
-- Name: seguimiento_mensaje_seguimiento_mensaje_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.seguimiento_mensaje_seguimiento_mensaje_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.seguimiento_mensaje_seguimiento_mensaje_id_seq OWNER TO postgres;

--
-- TOC entry 8075 (class 0 OID 0)
-- Dependencies: 289
-- Name: seguimiento_mensaje_seguimiento_mensaje_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.seguimiento_mensaje_seguimiento_mensaje_id_seq OWNED BY recepcion.seguimiento_mensaje.seguimiento_mensaje_id;


--
-- TOC entry 354 (class 1259 OID 65172)
-- Name: servicio; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.servicio (
    servicio_id integer NOT NULL,
    registro_id integer NOT NULL,
    usuario_id integer NOT NULL,
    numero integer,
    fecha_servicio timestamp with time zone DEFAULT now() NOT NULL,
    tipo_servicio_id integer NOT NULL,
    observacion text,
    total numeric(12,2) NOT NULL,
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL,
    CONSTRAINT servicio_total_check CHECK ((total >= (0)::numeric))
);


ALTER TABLE recepcion.servicio OWNER TO postgres;

--
-- TOC entry 353 (class 1259 OID 65171)
-- Name: servicio_servicio_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.servicio_servicio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.servicio_servicio_id_seq OWNER TO postgres;

--
-- TOC entry 8076 (class 0 OID 0)
-- Dependencies: 353
-- Name: servicio_servicio_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.servicio_servicio_id_seq OWNED BY recepcion.servicio.servicio_id;


--
-- TOC entry 247 (class 1259 OID 63606)
-- Name: tipo_servicio; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.tipo_servicio (
    tipo_servicio_id integer NOT NULL,
    nombre character varying(255) NOT NULL,
    descripcion text,
    icono_servicio character varying(255),
    estado comun.enum_estado_persona DEFAULT 'ACTIVO'::comun.enum_estado_persona NOT NULL
);


ALTER TABLE recepcion.tipo_servicio OWNER TO postgres;

--
-- TOC entry 259 (class 1259 OID 63721)
-- Name: tipo_servicio_habitacion; Type: TABLE; Schema: recepcion; Owner: postgres
--

CREATE TABLE recepcion.tipo_servicio_habitacion (
    tipo_servicio_habitacion_id integer NOT NULL,
    tipo_servicio_id integer NOT NULL,
    habitacion_id integer NOT NULL
);


ALTER TABLE recepcion.tipo_servicio_habitacion OWNER TO postgres;

--
-- TOC entry 258 (class 1259 OID 63720)
-- Name: tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq OWNER TO postgres;

--
-- TOC entry 8077 (class 0 OID 0)
-- Dependencies: 258
-- Name: tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq OWNED BY recepcion.tipo_servicio_habitacion.tipo_servicio_habitacion_id;


--
-- TOC entry 246 (class 1259 OID 63605)
-- Name: tipo_servicio_tipo_servicio_id_seq; Type: SEQUENCE; Schema: recepcion; Owner: postgres
--

CREATE SEQUENCE recepcion.tipo_servicio_tipo_servicio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE recepcion.tipo_servicio_tipo_servicio_id_seq OWNER TO postgres;

--
-- TOC entry 8078 (class 0 OID 0)
-- Dependencies: 246
-- Name: tipo_servicio_tipo_servicio_id_seq; Type: SEQUENCE OWNED BY; Schema: recepcion; Owner: postgres
--

ALTER SEQUENCE recepcion.tipo_servicio_tipo_servicio_id_seq OWNED BY recepcion.tipo_servicio.tipo_servicio_id;


--
-- TOC entry 5980 (class 2604 OID 63443)
-- Name: imagen imagen_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.imagen ALTER COLUMN imagen_id SET DEFAULT nextval('comun.imagen_imagen_id_seq'::regclass);


--
-- TOC entry 5991 (class 2604 OID 63549)
-- Name: permiso permiso_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.permiso ALTER COLUMN permiso_id SET DEFAULT nextval('comun.permiso_permiso_id_seq'::regclass);


--
-- TOC entry 5974 (class 2604 OID 63425)
-- Name: persona persona_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.persona ALTER COLUMN persona_id SET DEFAULT nextval('comun.persona_persona_id_seq'::regclass);


--
-- TOC entry 6370 (class 2604 OID 67405)
-- Name: recuperacion_password recuperacion_password_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.recuperacion_password ALTER COLUMN recuperacion_password_id SET DEFAULT nextval('comun.recuperacion_password_recuperacion_password_id_seq'::regclass);


--
-- TOC entry 5987 (class 2604 OID 63509)
-- Name: rol rol_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol ALTER COLUMN rol_id SET DEFAULT nextval('comun.rol_rol_id_seq'::regclass);


--
-- TOC entry 5995 (class 2604 OID 63568)
-- Name: rol_permiso rol_permiso_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol_permiso ALTER COLUMN rol_permiso_id SET DEFAULT nextval('comun.rol_permiso_rol_permiso_id_seq'::regclass);


--
-- TOC entry 5985 (class 2604 OID 63489)
-- Name: sesion_usuario sesion_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.sesion_usuario ALTER COLUMN sesion_id SET DEFAULT nextval('comun.sesion_usuario_sesion_id_seq'::regclass);


--
-- TOC entry 5981 (class 2604 OID 63462)
-- Name: usuario usuario_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario ALTER COLUMN usuario_id SET DEFAULT nextval('comun.usuario_usuario_id_seq'::regclass);


--
-- TOC entry 5989 (class 2604 OID 63525)
-- Name: usuario_rol usuario_rol_id; Type: DEFAULT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario_rol ALTER COLUMN usuario_rol_id SET DEFAULT nextval('comun.usuario_rol_usuario_rol_id_seq'::regclass);


--
-- TOC entry 6228 (class 2604 OID 65776)
-- Name: apertura_caja apertura_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_caja ALTER COLUMN apertura_id SET DEFAULT nextval('contabilidad.apertura_caja_apertura_id_seq'::regclass);


--
-- TOC entry 6213 (class 2604 OID 65664)
-- Name: apertura_contable apertura_contable_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_contable ALTER COLUMN apertura_contable_id SET DEFAULT nextval('contabilidad.apertura_contable_apertura_contable_id_seq'::regclass);


--
-- TOC entry 6204 (class 2604 OID 65578)
-- Name: asiento_contable asiento_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_contable ALTER COLUMN asiento_id SET DEFAULT nextval('contabilidad.asiento_contable_asiento_id_seq'::regclass);


--
-- TOC entry 6209 (class 2604 OID 65626)
-- Name: asiento_detalle asiento_detalle_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_detalle ALTER COLUMN asiento_detalle_id SET DEFAULT nextval('contabilidad.asiento_detalle_asiento_detalle_id_seq'::regclass);


--
-- TOC entry 6261 (class 2604 OID 66106)
-- Name: auditoria_contable auditoria_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.auditoria_contable ALTER COLUMN auditoria_id SET DEFAULT nextval('contabilidad.auditoria_contable_auditoria_id_seq'::regclass);


--
-- TOC entry 6219 (class 2604 OID 65722)
-- Name: caja caja_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.caja ALTER COLUMN caja_id SET DEFAULT nextval('contabilidad.caja_caja_id_seq'::regclass);


--
-- TOC entry 6247 (class 2604 OID 65940)
-- Name: categoria_gasto categoria_gasto_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_gasto ALTER COLUMN categoria_gasto_id SET DEFAULT nextval('contabilidad.categoria_gasto_categoria_gasto_id_seq'::regclass);


--
-- TOC entry 6245 (class 2604 OID 65918)
-- Name: categoria_ingreso categoria_ingreso_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_ingreso ALTER COLUMN categoria_ingreso_id SET DEFAULT nextval('contabilidad.categoria_ingreso_categoria_ingreso_id_seq'::regclass);


--
-- TOC entry 6191 (class 2604 OID 65492)
-- Name: centro_costo centro_costo_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.centro_costo ALTER COLUMN centro_costo_id SET DEFAULT nextval('contabilidad.centro_costo_centro_costo_id_seq'::regclass);


--
-- TOC entry 6255 (class 2604 OID 66041)
-- Name: conciliacion_bancaria conciliacion_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_bancaria ALTER COLUMN conciliacion_id SET DEFAULT nextval('contabilidad.conciliacion_bancaria_conciliacion_id_seq'::regclass);


--
-- TOC entry 6258 (class 2604 OID 66079)
-- Name: conciliacion_detalle conciliacion_detalle_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_detalle ALTER COLUMN conciliacion_detalle_id SET DEFAULT nextval('contabilidad.conciliacion_detalle_conciliacion_detalle_id_seq'::regclass);


--
-- TOC entry 6385 (class 2604 OID 83956)
-- Name: configuracion_caja configuracion_caja_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.configuracion_caja ALTER COLUMN configuracion_caja_id SET DEFAULT nextval('contabilidad.configuracion_caja_configuracion_caja_id_seq'::regclass);


--
-- TOC entry 6224 (class 2604 OID 65748)
-- Name: cuenta_bancaria cuenta_bancaria_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.cuenta_bancaria ALTER COLUMN cuenta_bancaria_id SET DEFAULT nextval('contabilidad.cuenta_bancaria_cuenta_bancaria_id_seq'::regclass);


--
-- TOC entry 6215 (class 2604 OID 65698)
-- Name: cuenta_tesoreria cuenta_tesoreria_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.cuenta_tesoreria ALTER COLUMN cuenta_tesoreria_id SET DEFAULT nextval('contabilidad.cuenta_tesoreria_cuenta_tesoreria_id_seq'::regclass);


--
-- TOC entry 6249 (class 2604 OID 65962)
-- Name: gasto gasto_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto ALTER COLUMN gasto_id SET DEFAULT nextval('contabilidad.gasto_gasto_id_seq'::regclass);


--
-- TOC entry 6252 (class 2604 OID 66007)
-- Name: gasto_pago gasto_pago_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto_pago ALTER COLUMN gasto_pago_id SET DEFAULT nextval('contabilidad.gasto_pago_gasto_pago_id_seq'::regclass);


--
-- TOC entry 6240 (class 2604 OID 65870)
-- Name: movimiento_tesoreria movimiento_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria ALTER COLUMN movimiento_id SET DEFAULT nextval('contabilidad.movimiento_tesoreria_movimiento_id_seq'::regclass);


--
-- TOC entry 6187 (class 2604 OID 65462)
-- Name: periodo_contable periodo_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.periodo_contable ALTER COLUMN periodo_id SET DEFAULT nextval('contabilidad.periodo_contable_periodo_id_seq'::regclass);


--
-- TOC entry 6181 (class 2604 OID 65428)
-- Name: plan_cuenta cuenta_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.plan_cuenta ALTER COLUMN cuenta_id SET DEFAULT nextval('contabilidad.plan_cuenta_cuenta_id_seq'::regclass);


--
-- TOC entry 6195 (class 2604 OID 65518)
-- Name: regla_contable regla_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable ALTER COLUMN regla_id SET DEFAULT nextval('contabilidad.regla_contable_regla_id_seq'::regclass);


--
-- TOC entry 6200 (class 2604 OID 65542)
-- Name: regla_contable_detalle regla_detalle_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable_detalle ALTER COLUMN regla_detalle_id SET DEFAULT nextval('contabilidad.regla_contable_detalle_regla_detalle_id_seq'::regclass);


--
-- TOC entry 6235 (class 2604 OID 65829)
-- Name: transferencia transferencia_id; Type: DEFAULT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.transferencia ALTER COLUMN transferencia_id SET DEFAULT nextval('contabilidad.transferencia_transferencia_id_seq'::regclass);


--
-- TOC entry 6107 (class 2604 OID 64431)
-- Name: almacen almacen_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.almacen ALTER COLUMN almacen_id SET DEFAULT nextval('inventario.almacen_almacen_id_seq'::regclass);


--
-- TOC entry 6095 (class 2604 OID 64357)
-- Name: categoria_producto categoria_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.categoria_producto ALTER COLUMN categoria_id SET DEFAULT nextval('inventario.categoria_producto_categoria_id_seq'::regclass);


--
-- TOC entry 6126 (class 2604 OID 64599)
-- Name: compra compra_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.compra ALTER COLUMN compra_id SET DEFAULT nextval('inventario.compra_compra_id_seq'::regclass);


--
-- TOC entry 6153 (class 2604 OID 65031)
-- Name: consumo_interno consumo_interno_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.consumo_interno ALTER COLUMN consumo_interno_id SET DEFAULT nextval('inventario.consumo_interno_consumo_interno_id_seq'::regclass);


--
-- TOC entry 6131 (class 2604 OID 64631)
-- Name: detalle_compra detalle_compra_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_compra ALTER COLUMN detalle_compra_id SET DEFAULT nextval('inventario.detalle_compra_detalle_compra_id_seq'::regclass);


--
-- TOC entry 6156 (class 2604 OID 65066)
-- Name: detalle_consumo_interno detalle_consumo_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_consumo_interno ALTER COLUMN detalle_consumo_id SET DEFAULT nextval('inventario.detalle_consumo_interno_detalle_consumo_id_seq'::regclass);


--
-- TOC entry 6139 (class 2604 OID 64768)
-- Name: detalle_devolucion_compra detalle_devolucion_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra ALTER COLUMN detalle_devolucion_id SET DEFAULT nextval('inventario.detalle_devolucion_compra_detalle_devolucion_id_seq'::regclass);


--
-- TOC entry 6147 (class 2604 OID 64935)
-- Name: detalle_inventario detalle_inventario_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_inventario ALTER COLUMN detalle_inventario_id SET DEFAULT nextval('inventario.detalle_inventario_detalle_inventario_id_seq'::regclass);


--
-- TOC entry 6118 (class 2604 OID 64508)
-- Name: detalle_movimiento detalle_movimiento_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_movimiento ALTER COLUMN detalle_movimiento_id SET DEFAULT nextval('inventario.detalle_movimiento_detalle_movimiento_id_seq'::regclass);


--
-- TOC entry 6135 (class 2604 OID 64698)
-- Name: detalle_recepcion_compra detalle_recepcion_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_recepcion_compra ALTER COLUMN detalle_recepcion_id SET DEFAULT nextval('inventario.detalle_recepcion_compra_detalle_recepcion_id_seq'::regclass);


--
-- TOC entry 6143 (class 2604 OID 64860)
-- Name: detalle_transferencia detalle_transferencia_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia ALTER COLUMN detalle_transferencia_id SET DEFAULT nextval('inventario.detalle_transferencia_detalle_transferencia_id_seq'::regclass);


--
-- TOC entry 6152 (class 2604 OID 64998)
-- Name: detalle_venta detalle_venta_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_venta ALTER COLUMN detalle_venta_id SET DEFAULT nextval('inventario.detalle_venta_detalle_venta_id_seq'::regclass);


--
-- TOC entry 6136 (class 2604 OID 64733)
-- Name: devolucion_compra devolucion_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.devolucion_compra ALTER COLUMN devolucion_id SET DEFAULT nextval('inventario.devolucion_compra_devolucion_id_seq'::regclass);


--
-- TOC entry 6111 (class 2604 OID 64451)
-- Name: existencia existencia_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.existencia ALTER COLUMN existencia_id SET DEFAULT nextval('inventario.existencia_existencia_id_seq'::regclass);


--
-- TOC entry 6144 (class 2604 OID 64901)
-- Name: inventario_fisico inventario_fisico_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.inventario_fisico ALTER COLUMN inventario_fisico_id SET DEFAULT nextval('inventario.inventario_fisico_inventario_fisico_id_seq'::regclass);


--
-- TOC entry 6120 (class 2604 OID 64537)
-- Name: lote_producto lote_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.lote_producto ALTER COLUMN lote_id SET DEFAULT nextval('inventario.lote_producto_lote_id_seq'::regclass);


--
-- TOC entry 6115 (class 2604 OID 64481)
-- Name: movimiento_inventario movimiento_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_inventario ALTER COLUMN movimiento_id SET DEFAULT nextval('inventario.movimiento_inventario_movimiento_id_seq'::regclass);


--
-- TOC entry 6122 (class 2604 OID 64558)
-- Name: movimiento_lote movimiento_lote_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_lote ALTER COLUMN movimiento_lote_id SET DEFAULT nextval('inventario.movimiento_lote_movimiento_lote_id_seq'::regclass);


--
-- TOC entry 6101 (class 2604 OID 64393)
-- Name: producto producto_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.producto ALTER COLUMN producto_id SET DEFAULT nextval('inventario.producto_producto_id_seq'::regclass);


--
-- TOC entry 6124 (class 2604 OID 64585)
-- Name: proveedor proveedor_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.proveedor ALTER COLUMN proveedor_id SET DEFAULT nextval('inventario.proveedor_proveedor_id_seq'::regclass);


--
-- TOC entry 6132 (class 2604 OID 64659)
-- Name: recepcion_compra recepcion_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.recepcion_compra ALTER COLUMN recepcion_id SET DEFAULT nextval('inventario.recepcion_compra_recepcion_id_seq'::regclass);


--
-- TOC entry 6140 (class 2604 OID 64813)
-- Name: transferencia transferencia_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia ALTER COLUMN transferencia_id SET DEFAULT nextval('inventario.transferencia_transferencia_id_seq'::regclass);


--
-- TOC entry 6098 (class 2604 OID 64373)
-- Name: unidad_medida unidad_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.unidad_medida ALTER COLUMN unidad_id SET DEFAULT nextval('inventario.unidad_medida_unidad_id_seq'::regclass);


--
-- TOC entry 6148 (class 2604 OID 64964)
-- Name: venta venta_id; Type: DEFAULT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.venta ALTER COLUMN venta_id SET DEFAULT nextval('inventario.venta_venta_id_seq'::regclass);


--
-- TOC entry 6279 (class 2604 OID 66451)
-- Name: almacen_lenceria almacen_lenceria_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.almacen_lenceria ALTER COLUMN almacen_lenceria_id SET DEFAULT nextval('limpieza.almacen_lenceria_almacen_lenceria_id_seq'::regclass);


--
-- TOC entry 6294 (class 2604 OID 66632)
-- Name: aplicacion_lavado aplicacion_lavado_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.aplicacion_lavado ALTER COLUMN aplicacion_lavado_id SET DEFAULT nextval('limpieza.aplicacion_lavado_aplicacion_lavado_id_seq'::regclass);


--
-- TOC entry 6266 (class 2604 OID 66299)
-- Name: detalle_gobernancia detalle_gobernancia_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_gobernancia ALTER COLUMN detalle_gobernancia_id SET DEFAULT nextval('limpieza.detalle_gobernancia_detalle_gobernancia_id_seq'::regclass);


--
-- TOC entry 6289 (class 2604 OID 66574)
-- Name: detalle_lavado detalle_lavado_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_lavado ALTER COLUMN detalle_lavado_id SET DEFAULT nextval('limpieza.detalle_lavado_detalle_lavado_id_seq'::regclass);


--
-- TOC entry 6292 (class 2604 OID 66607)
-- Name: etapa_lavado etapa_lavado_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.etapa_lavado ALTER COLUMN etapa_lavado_id SET DEFAULT nextval('limpieza.etapa_lavado_etapa_lavado_id_seq'::regclass);


--
-- TOC entry 6281 (class 2604 OID 66465)
-- Name: existencias_lenceria existencia_lenceria_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.existencias_lenceria ALTER COLUMN existencia_lenceria_id SET DEFAULT nextval('limpieza.existencias_lenceria_existencia_lenceria_id_seq'::regclass);


--
-- TOC entry 6263 (class 2604 OID 66272)
-- Name: gobernancia gobernancia_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.gobernancia ALTER COLUMN gobernancia_id SET DEFAULT nextval('limpieza.gobernancia_gobernancia_id_seq'::regclass);


--
-- TOC entry 6296 (class 2604 OID 66666)
-- Name: incidencia_habitacion incidencia_habitacion_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.incidencia_habitacion ALTER COLUMN incidencia_habitacion_id SET DEFAULT nextval('limpieza.incidencia_habitacion_incidencia_habitacion_id_seq'::regclass);


--
-- TOC entry 6284 (class 2604 OID 66493)
-- Name: lavado lavado_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.lavado ALTER COLUMN lavado_id SET DEFAULT nextval('limpieza.lavado_lavado_id_seq'::regclass);


--
-- TOC entry 6275 (class 2604 OID 66399)
-- Name: limpieza_habitacion limpieza_habitacion_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.limpieza_habitacion ALTER COLUMN limpieza_habitacion_id SET DEFAULT nextval('limpieza.limpieza_habitacion_limpieza_habitacion_id_seq'::regclass);


--
-- TOC entry 6287 (class 2604 OID 66522)
-- Name: movimiento_lenceria movimiento_lenceria_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria ALTER COLUMN movimiento_lenceria_id SET DEFAULT nextval('limpieza.movimiento_lenceria_movimiento_lenceria_id_seq'::regclass);


--
-- TOC entry 6302 (class 2604 OID 66730)
-- Name: seguimiento_mantenimiento seguimiento_mantenimiento_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_mantenimiento ALTER COLUMN seguimiento_mantenimiento_id SET DEFAULT nextval('limpieza.seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq'::regclass);


--
-- TOC entry 6273 (class 2604 OID 66374)
-- Name: seguimiento_tarea seguimiento_tarea_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_tarea ALTER COLUMN seguimiento_tarea_id SET DEFAULT nextval('limpieza.seguimiento_tarea_seguimiento_tarea_id_seq'::regclass);


--
-- TOC entry 6300 (class 2604 OID 66701)
-- Name: tarea_mantenimiento tarea_mantenimiento_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_mantenimiento ALTER COLUMN tarea_mantenimiento_id SET DEFAULT nextval('limpieza.tarea_mantenimiento_tarea_mantenimiento_id_seq'::regclass);


--
-- TOC entry 6267 (class 2604 OID 66331)
-- Name: tarea_personal tarea_personal_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_personal ALTER COLUMN tarea_personal_id SET DEFAULT nextval('limpieza.tarea_personal_tarea_personal_id_seq'::regclass);


--
-- TOC entry 6277 (class 2604 OID 66426)
-- Name: verificacion_limpieza verificacion_limpieza_id; Type: DEFAULT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.verificacion_limpieza ALTER COLUMN verificacion_limpieza_id SET DEFAULT nextval('limpieza.verificacion_limpieza_verificacion_limpieza_id_seq'::regclass);


--
-- TOC entry 6324 (class 2604 OID 66983)
-- Name: asistencia asistencia_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.asistencia ALTER COLUMN asistencia_id SET DEFAULT nextval('planillas.asistencia_asistencia_id_seq'::regclass);


--
-- TOC entry 6357 (class 2604 OID 67237)
-- Name: beneficio_rendimiento beneficio_rendimiento_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.beneficio_rendimiento ALTER COLUMN beneficio_rendimiento_id SET DEFAULT nextval('planillas.beneficio_rendimiento_beneficio_rendimiento_id_seq'::regclass);


--
-- TOC entry 6329 (class 2604 OID 67042)
-- Name: concepto_planilla concepto_planilla_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.concepto_planilla ALTER COLUMN concepto_planilla_id SET DEFAULT nextval('planillas.concepto_planilla_concepto_planilla_id_seq'::regclass);


--
-- TOC entry 6350 (class 2604 OID 67165)
-- Name: detalle_concepto_planilla detalle_concepto_planilla_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_concepto_planilla ALTER COLUMN detalle_concepto_planilla_id SET DEFAULT nextval('planillas.detalle_concepto_planilla_detalle_concepto_planilla_id_seq'::regclass);


--
-- TOC entry 6338 (class 2604 OID 67101)
-- Name: detalle_planilla detalle_planilla_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_planilla ALTER COLUMN detalle_planilla_id SET DEFAULT nextval('planillas.detalle_planilla_detalle_planilla_id_seq'::regclass);


--
-- TOC entry 6304 (class 2604 OID 66779)
-- Name: empleado empleado_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.empleado ALTER COLUMN empleado_id SET DEFAULT nextval('planillas.empleado_empleado_id_seq'::regclass);


--
-- TOC entry 6326 (class 2604 OID 67019)
-- Name: feriado feriado_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.feriado ALTER COLUMN feriado_id SET DEFAULT nextval('planillas.feriado_feriado_id_seq'::regclass);


--
-- TOC entry 6355 (class 2604 OID 67210)
-- Name: historial_concepto_planilla historial_concepto_planilla_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_concepto_planilla ALTER COLUMN historial_concepto_planilla_id SET DEFAULT nextval('planillas.historial_concepto_planilla_historial_concepto_planilla_id_seq'::regclass);


--
-- TOC entry 6365 (class 2604 OID 67323)
-- Name: historial_salarial historial_salarial_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_salarial ALTER COLUMN historial_salarial_id SET DEFAULT nextval('planillas.historial_salarial_historial_salarial_id_seq'::regclass);


--
-- TOC entry 6367 (class 2604 OID 67352)
-- Name: novedad_empleado novedad_empleado_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.novedad_empleado ALTER COLUMN novedad_empleado_id SET DEFAULT nextval('planillas.novedad_empleado_novedad_empleado_id_seq'::regclass);


--
-- TOC entry 6363 (class 2604 OID 67279)
-- Name: pago_planilla pago_planilla_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.pago_planilla ALTER COLUMN pago_planilla_id SET DEFAULT nextval('planillas.pago_planilla_pago_planilla_id_seq'::regclass);


--
-- TOC entry 6313 (class 2604 OID 66856)
-- Name: parametro_remuneracion parametro_remuneracion_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.parametro_remuneracion ALTER COLUMN parametro_remuneracion_id SET DEFAULT nextval('planillas.parametro_remuneracion_parametro_remuneracion_id_seq'::regclass);


--
-- TOC entry 6336 (class 2604 OID 67070)
-- Name: periodo_planilla periodo_planilla_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.periodo_planilla ALTER COLUMN periodo_planilla_id SET DEFAULT nextval('planillas.periodo_planilla_periodo_planilla_id_seq'::regclass);


--
-- TOC entry 6320 (class 2604 OID 66907)
-- Name: programacion_semanal programacion_semanal_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.programacion_semanal ALTER COLUMN programacion_semanal_id SET DEFAULT nextval('planillas.programacion_semanal_programacion_semanal_id_seq'::regclass);


--
-- TOC entry 6310 (class 2604 OID 66821)
-- Name: tarifa_remuneracion tarifa_remuneracion_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.tarifa_remuneracion ALTER COLUMN tarifa_remuneracion_id SET DEFAULT nextval('planillas.tarifa_remuneracion_tarifa_remuneracion_id_seq'::regclass);


--
-- TOC entry 6316 (class 2604 OID 66883)
-- Name: tipo_turno tipo_turno_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.tipo_turno ALTER COLUMN tipo_turno_id SET DEFAULT nextval('planillas.tipo_turno_tipo_turno_id_seq'::regclass);


--
-- TOC entry 6323 (class 2604 OID 66943)
-- Name: turno_programado turno_programado_id; Type: DEFAULT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.turno_programado ALTER COLUMN turno_programado_id SET DEFAULT nextval('planillas.turno_programado_turno_programado_id_seq'::regclass);


--
-- TOC entry 6088 (class 2604 OID 64274)
-- Name: anticipo anticipo_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.anticipo ALTER COLUMN anticipo_id SET DEFAULT nextval('recepcion.anticipo_anticipo_id_seq'::regclass);


--
-- TOC entry 6178 (class 2604 OID 65338)
-- Name: aplicacion_anticipo aplicacion_anticipo_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_anticipo ALTER COLUMN aplicacion_anticipo_id SET DEFAULT nextval('recepcion.aplicacion_anticipo_aplicacion_anticipo_id_seq'::regclass);


--
-- TOC entry 6175 (class 2604 OID 65296)
-- Name: aplicacion_pago aplicacion_pago_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_pago ALTER COLUMN aplicacion_pago_id SET DEFAULT nextval('recepcion.aplicacion_pago_aplicacion_pago_id_seq'::regclass);


--
-- TOC entry 6017 (class 2604 OID 63746)
-- Name: cama cama_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.cama ALTER COLUMN cama_id SET DEFAULT nextval('recepcion.cama_cama_id_seq'::regclass);


--
-- TOC entry 6005 (class 2604 OID 63635)
-- Name: capacidad capacidad_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.capacidad ALTER COLUMN capacidad_id SET DEFAULT nextval('recepcion.capacidad_capacidad_id_seq'::regclass);


--
-- TOC entry 6015 (class 2604 OID 63700)
-- Name: capacidad_grupo capacidad_habitacion_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.capacidad_grupo ALTER COLUMN capacidad_habitacion_id SET DEFAULT nextval('recepcion.capacidad_grupo_capacidad_habitacion_id_seq'::regclass);


--
-- TOC entry 6053 (class 2604 OID 64015)
-- Name: carpeta carpeta_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.carpeta ALTER COLUMN carpeta_id SET DEFAULT nextval('recepcion.carpeta_carpeta_id_seq'::regclass);


--
-- TOC entry 6054 (class 2604 OID 64016)
-- Name: carpeta numero; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.carpeta ALTER COLUMN numero SET DEFAULT nextval('recepcion.carpeta_numero_seq'::regclass);


--
-- TOC entry 5997 (class 2604 OID 63592)
-- Name: categoria categoria_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.categoria ALTER COLUMN categoria_id SET DEFAULT nextval('recepcion.categoria_categoria_id_seq'::regclass);


--
-- TOC entry 6021 (class 2604 OID 63784)
-- Name: categoria_lenceria categoria_lenceria_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.categoria_lenceria ALTER COLUMN categoria_lenceria_id SET DEFAULT nextval('recepcion.categoria_lenceria_categoria_lenceria_id_seq'::regclass);


--
-- TOC entry 6157 (class 2604 OID 65098)
-- Name: comanda comanda_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.comanda ALTER COLUMN comanda_id SET DEFAULT nextval('recepcion.comanda_comanda_id_seq'::regclass);


--
-- TOC entry 6029 (class 2604 OID 63828)
-- Name: composicion_cama composicion_cama_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.composicion_cama ALTER COLUMN composicion_cama_id SET DEFAULT nextval('recepcion.composicion_cama_composicion_cama_id_seq'::regclass);


--
-- TOC entry 6031 (class 2604 OID 63854)
-- Name: config_habitacion_lenceria config_habitacion_lenceria_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.config_habitacion_lenceria ALTER COLUMN config_habitacion_lenceria_id SET DEFAULT nextval('recepcion.config_habitacion_lenceria_config_habitacion_lenceria_id_seq'::regclass);


--
-- TOC entry 6161 (class 2604 OID 65140)
-- Name: detalle_comanda detalle_comanda_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_comanda ALTER COLUMN detalle_comanda_id SET DEFAULT nextval('recepcion.detalle_comanda_detalle_comanda_id_seq'::regclass);


--
-- TOC entry 6180 (class 2604 OID 65379)
-- Name: detalle_devolucion detalle_devolucion_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_devolucion ALTER COLUMN detalle_devolucion_id SET DEFAULT nextval('recepcion.detalle_devolucion_detalle_devolucion_id_seq'::regclass);


--
-- TOC entry 6087 (class 2604 OID 64257)
-- Name: detalle_pago detalle_pago_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_pago ALTER COLUMN detalle_pago_id SET DEFAULT nextval('recepcion.detalle_pago_detalle_pago_id_seq'::regclass);


--
-- TOC entry 6166 (class 2604 OID 65209)
-- Name: detalle_servicio detalle_servicio_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_servicio ALTER COLUMN detalle_servicio_id SET DEFAULT nextval('recepcion.detalle_servicio_detalle_servicio_id_seq'::regclass);


--
-- TOC entry 6091 (class 2604 OID 64307)
-- Name: devolucion devolucion_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion ALTER COLUMN devolucion_id SET DEFAULT nextval('recepcion.devolucion_devolucion_id_seq'::regclass);


--
-- TOC entry 6039 (class 2604 OID 63914)
-- Name: estancia estancia_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.estancia ALTER COLUMN estancia_id SET DEFAULT nextval('recepcion.estancia_estancia_id_seq'::regclass);


--
-- TOC entry 6013 (class 2604 OID 63682)
-- Name: grupo grupo_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.grupo ALTER COLUMN grupo_id SET DEFAULT nextval('recepcion.grupo_grupo_id_seq'::regclass);


--
-- TOC entry 6379 (class 2604 OID 75688)
-- Name: grupo_reserva grupo_reserva_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.grupo_reserva ALTER COLUMN grupo_reserva_id SET DEFAULT nextval('recepcion.grupo_reserva_grupo_reserva_id_seq'::regclass);


--
-- TOC entry 6007 (class 2604 OID 63648)
-- Name: habitacion habitacion_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion ALTER COLUMN habitacion_id SET DEFAULT nextval('recepcion.habitacion_habitacion_id_seq'::regclass);


--
-- TOC entry 6019 (class 2604 OID 63759)
-- Name: habitacion_cama habitacion_cama_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama ALTER COLUMN habitacion_cama_id SET DEFAULT nextval('recepcion.habitacion_cama_habitacion_cama_id_seq'::regclass);


--
-- TOC entry 6376 (class 2604 OID 75659)
-- Name: habitacion_cama_lenceria habitacion_cama_lenceria_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama_lenceria ALTER COLUMN habitacion_cama_lenceria_id SET DEFAULT nextval('recepcion.habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq'::regclass);


--
-- TOC entry 6372 (class 2604 OID 67434)
-- Name: habitacion_grupo habitacion_grupo_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_grupo ALTER COLUMN habitacion_grupo_id SET DEFAULT nextval('recepcion.habitacion_grupo_habitacion_grupo_id_seq'::regclass);


--
-- TOC entry 6383 (class 2604 OID 75729)
-- Name: historial_reserva historial_reserva_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.historial_reserva ALTER COLUMN historial_reserva_id SET DEFAULT nextval('recepcion.historial_reserva_historial_reserva_id_seq'::regclass);


--
-- TOC entry 6032 (class 2604 OID 63880)
-- Name: hospedaje hospedaje_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.hospedaje ALTER COLUMN hospedaje_id SET DEFAULT nextval('recepcion.hospedaje_hospedaje_id_seq'::regclass);


--
-- TOC entry 6374 (class 2604 OID 75635)
-- Name: imagen_habitacion imagen_habitacion_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.imagen_habitacion ALTER COLUMN imagen_habitacion_id SET DEFAULT nextval('recepcion.imagen_habitacion_imagen_habitacion_id_seq'::regclass);


--
-- TOC entry 6023 (class 2604 OID 63799)
-- Name: lenceria lenceria_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.lenceria ALTER COLUMN lenceria_id SET DEFAULT nextval('recepcion.lenceria_lenceria_id_seq'::regclass);


--
-- TOC entry 6070 (class 2604 OID 64121)
-- Name: mensaje mensaje_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.mensaje ALTER COLUMN mensaje_id SET DEFAULT nextval('recepcion.mensaje_mensaje_id_seq'::regclass);


--
-- TOC entry 6077 (class 2604 OID 64187)
-- Name: metodo_pago metodo_pago_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.metodo_pago ALTER COLUMN metodo_pago_id SET DEFAULT nextval('recepcion.metodo_pago_metodo_pago_id_seq'::regclass);


--
-- TOC entry 6170 (class 2604 OID 65232)
-- Name: movimiento_cuenta movimiento_cuenta_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta ALTER COLUMN movimiento_cuenta_id SET DEFAULT nextval('recepcion.movimiento_cuenta_movimiento_cuenta_id_seq'::regclass);


--
-- TOC entry 6003 (class 2604 OID 63622)
-- Name: nivel nivel_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.nivel ALTER COLUMN nivel_id SET DEFAULT nextval('recepcion.nivel_nivel_id_seq'::regclass);


--
-- TOC entry 6082 (class 2604 OID 64211)
-- Name: pago pago_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.pago ALTER COLUMN pago_id SET DEFAULT nextval('recepcion.pago_pago_id_seq'::regclass);


--
-- TOC entry 6051 (class 2604 OID 63988)
-- Name: persona_reserva persona_reserva_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.persona_reserva ALTER COLUMN persona_reserva_id SET DEFAULT nextval('recepcion.persona_reserva_persona_reserva_id_seq'::regclass);


--
-- TOC entry 6059 (class 2604 OID 64040)
-- Name: registro registro_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro ALTER COLUMN registro_id SET DEFAULT nextval('recepcion.registro_registro_id_seq'::regclass);


--
-- TOC entry 6068 (class 2604 OID 64094)
-- Name: registro_persona registro_persona_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro_persona ALTER COLUMN registro_persona_id SET DEFAULT nextval('recepcion.registro_persona_registro_persona_id_seq'::regclass);


--
-- TOC entry 6041 (class 2604 OID 63937)
-- Name: reserva reserva_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.reserva ALTER COLUMN reserva_id SET DEFAULT nextval('recepcion.reserva_reserva_id_seq'::regclass);


--
-- TOC entry 6074 (class 2604 OID 64161)
-- Name: seguimiento_mensaje seguimiento_mensaje_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.seguimiento_mensaje ALTER COLUMN seguimiento_mensaje_id SET DEFAULT nextval('recepcion.seguimiento_mensaje_seguimiento_mensaje_id_seq'::regclass);


--
-- TOC entry 6163 (class 2604 OID 65175)
-- Name: servicio servicio_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.servicio ALTER COLUMN servicio_id SET DEFAULT nextval('recepcion.servicio_servicio_id_seq'::regclass);


--
-- TOC entry 6001 (class 2604 OID 63609)
-- Name: tipo_servicio tipo_servicio_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.tipo_servicio ALTER COLUMN tipo_servicio_id SET DEFAULT nextval('recepcion.tipo_servicio_tipo_servicio_id_seq'::regclass);


--
-- TOC entry 6016 (class 2604 OID 63724)
-- Name: tipo_servicio_habitacion tipo_servicio_habitacion_id; Type: DEFAULT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.tipo_servicio_habitacion ALTER COLUMN tipo_servicio_habitacion_id SET DEFAULT nextval('recepcion.tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq'::regclass);


--
-- TOC entry 7670 (class 0 OID 63440)
-- Dependencies: 231
-- Data for Name: imagen; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.imagen (imagen_id, persona_id, tipo, nombre, url, prioridad) FROM stdin;
\.


--
-- TOC entry 7680 (class 0 OID 63546)
-- Dependencies: 241
-- Data for Name: permiso; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.permiso (permiso_id, codigo, nombre, modulo, descripcion, estado, created_at, updated_at) FROM stdin;
1	RECEPCION_HABITACION_CONSULTAR	Consultar habitaciones	RECEPCION	Permite consultar las habitaciones del hotel.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
2	RECEPCION_HABITACION_GESTIONAR	Gestionar habitaciones	RECEPCION	Permite crear, editar y administrar habitaciones.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
3	RECEPCION_CATEGORIA_GESTIONAR	Gestionar categorías	RECEPCION	Permite administrar las categorías de habitaciones.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
4	RECEPCION_NIVEL_GESTIONAR	Gestionar niveles	RECEPCION	Permite administrar los niveles del hotel.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
5	RECEPCION_CAPACIDAD_GESTIONAR	Gestionar capacidades	RECEPCION	Permite administrar las capacidades de las habitaciones.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
6	RECEPCION_CAMA_GESTIONAR	Gestionar camas	RECEPCION	Permite administrar camas y su configuración.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
7	RECEPCION_SERVICIO_GESTIONAR	Gestionar servicios	RECEPCION	Permite administrar los servicios disponibles por habitación.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
8	RECEPCION_RESERVA_CONSULTAR	Consultar reservas	RECEPCION	Permite consultar las reservas registradas.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
9	RECEPCION_RESERVA_CREAR	Crear reservas	RECEPCION	Permite registrar nuevas reservas.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
10	RECEPCION_RESERVA_EDITAR	Editar reservas	RECEPCION	Permite modificar reservas existentes.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
11	RECEPCION_RESERVA_CANCELAR	Cancelar reservas	RECEPCION	Permite cancelar reservas.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
12	RECEPCION_HOSPEDAJE_GESTIONAR	Gestionar hospedajes	RECEPCION	Permite gestionar periodos de hospedaje y disponibilidad.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
13	RECEPCION_HOSPEDAJE_BLOQUEAR	Bloquear habitaciones	RECEPCION	Permite bloquear habitaciones por hospedaje o mantenimiento.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
14	RECEPCION_CHECKIN	Registrar check-in	RECEPCION	Permite registrar la entrada de huéspedes.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
15	RECEPCION_CHECKOUT	Registrar check-out	RECEPCION	Permite registrar la salida de huéspedes.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
16	RECEPCION_REGISTRO_CONSULTAR	Consultar registros	RECEPCION	Permite consultar los registros de hospedaje.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
17	RECEPCION_REGISTRO_EDITAR	Editar registros	RECEPCION	Permite modificar registros de hospedaje autorizados.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
18	RECEPCION_PERSONA_GESTIONAR	Gestionar personas	RECEPCION	Permite gestionar personas asociadas a reservas y registros.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
19	RECEPCION_CARPETA_GESTIONAR	Gestionar carpetas	RECEPCION	Permite gestionar carpetas de hospedaje.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
20	RECEPCION_CUENTA_CONSULTAR	Consultar cuentas	RECEPCION	Permite consultar cuentas de hospedaje.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
21	RECEPCION_CUENTA_GESTIONAR	Gestionar cuentas	RECEPCION	Permite gestionar movimientos de cuentas de hospedaje.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
22	RECEPCION_PAGO_REGISTRAR	Registrar pagos	RECEPCION	Permite registrar pagos de huéspedes.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
23	RECEPCION_PAGO_ANULAR	Anular pagos	RECEPCION	Permite anular pagos registrados.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
24	RECEPCION_ANTICIPO_GESTIONAR	Gestionar anticipos	RECEPCION	Permite gestionar anticipos de reservas.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
25	RECEPCION_DEVOLUCION_SOLICITAR	Solicitar devoluciones	RECEPCION	Permite solicitar devoluciones de dinero.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
26	RECEPCION_DEVOLUCION_APROBAR	Aprobar devoluciones	RECEPCION	Permite aprobar solicitudes de devolución.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
27	RECEPCION_DEVOLUCION_REALIZAR	Realizar devoluciones	RECEPCION	Permite registrar devoluciones realizadas.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
28	RECEPCION_METODO_PAGO_GESTIONAR	Gestionar métodos de pago	RECEPCION	Permite administrar los métodos de pago.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
29	RECEPCION_MENSAJE_CONSULTAR	Consultar mensajes	RECEPCION	Permite consultar mensajes de recepción.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
30	RECEPCION_MENSAJE_GESTIONAR	Gestionar mensajes	RECEPCION	Permite crear y administrar mensajes.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
31	RECEPCION_MENSAJE_SEGUIMIENTO	Registrar seguimiento de mensajes	RECEPCION	Permite registrar acciones de seguimiento de mensajes.	ACTIVO	2026-12-14 16:46:26.472492-04	2026-12-14 16:46:26.472492-04
32	LIMPIEZA_GOBERNANCIA_CONSULTAR	Consultar planificación diaria	LIMPIEZA	Consultar la planificación diaria de limpieza.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
33	LIMPIEZA_GOBERNANCIA_GENERAR	Generar reporte diario	LIMPIEZA	Generar el reporte diario de limpieza.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
34	LIMPIEZA_GOBERNANCIA_GESTIONAR	Gestionar planificación	LIMPIEZA	Administrar la planificación y distribución de habitaciones.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
35	LIMPIEZA_TAREA_CONSULTAR	Consultar tareas	LIMPIEZA	Consultar tareas del personal.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
36	LIMPIEZA_TAREA_CREAR	Crear tareas	LIMPIEZA	Crear tareas de limpieza y mantenimiento.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
37	LIMPIEZA_TAREA_ASIGNAR	Asignar tareas	LIMPIEZA	Asignar tareas al personal.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
38	LIMPIEZA_TAREA_REASIGNAR	Reasignar tareas	LIMPIEZA	Cambiar responsables de tareas.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
39	LIMPIEZA_TAREA_EJECUTAR	Ejecutar tareas	LIMPIEZA	Iniciar y realizar tareas asignadas.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
40	LIMPIEZA_TAREA_SEGUIMIENTO	Seguimiento de tareas	LIMPIEZA	Registrar el seguimiento de tareas.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
41	LIMPIEZA_HABITACION_CONSULTAR	Consultar estado de limpieza	LIMPIEZA	Consultar el estado de limpieza de habitaciones.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
42	LIMPIEZA_HABITACION_EJECUTAR	Ejecutar limpieza	LIMPIEZA	Registrar la limpieza de habitaciones.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
43	LIMPIEZA_HABITACION_VERIFICAR	Verificar limpieza	LIMPIEZA	Inspeccionar y verificar la limpieza.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
44	LIMPIEZA_HABITACION_APROBAR	Aprobar limpieza	LIMPIEZA	Aprobar la limpieza verificada.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
45	LIMPIEZA_LENCERIA_CONSULTAR	Consultar lencería	LIMPIEZA	Consultar lencería y existencias.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
46	LIMPIEZA_LENCERIA_GESTIONAR	Gestionar lencería	LIMPIEZA	Administrar tipos y configuración de lencería.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
47	LIMPIEZA_LENCERIA_MOVIMIENTO	Registrar movimientos de lencería	LIMPIEZA	Registrar movimientos de lencería.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
48	LIMPIEZA_LENCERIA_AJUSTAR	Ajustar existencias	LIMPIEZA	Realizar ajustes de existencias de lencería.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
49	LIMPIEZA_ALMACEN_GESTIONAR	Gestionar almacenes	LIMPIEZA	Administrar almacenes de lencería.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
50	LIMPIEZA_LAVADO_CONSULTAR	Consultar lavados	LIMPIEZA	Consultar cargas y solicitudes de lavado.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
51	LIMPIEZA_LAVADO_CREAR	Crear solicitudes de lavado	LIMPIEZA	Crear solicitudes de lavado.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
52	LIMPIEZA_LAVADO_GESTIONAR	Gestionar lavados	LIMPIEZA	Administrar cargas de lavado.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
53	LIMPIEZA_LAVADO_PROCESAR	Procesar lavado	LIMPIEZA	Registrar etapas y cantidades procesadas.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
54	LIMPIEZA_LAVADO_VERIFICAR	Verificar lavado	LIMPIEZA	Verificar los resultados del lavado.	ACTIVO	2026-12-14 16:56:14.043651-04	2026-12-14 16:56:14.043651-04
55	INVENTARIO_PRODUCTO_CONSULTAR	Consultar productos	INVENTARIO	Permite consultar productos registrados.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
56	INVENTARIO_PRODUCTO_CREAR	Crear productos	INVENTARIO	Permite registrar nuevos productos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
57	INVENTARIO_PRODUCTO_EDITAR	Editar productos	INVENTARIO	Permite modificar productos registrados.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
58	INVENTARIO_CATEGORIA_GESTIONAR	Gestionar categorías	INVENTARIO	Permite crear, editar y administrar categorías.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
59	INVENTARIO_UNIDAD_GESTIONAR	Gestionar unidades de medida	INVENTARIO	Permite administrar unidades de medida.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
60	INVENTARIO_ALMACEN_CONSULTAR	Consultar almacenes	INVENTARIO	Permite consultar almacenes.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
61	INVENTARIO_ALMACEN_GESTIONAR	Gestionar almacenes	INVENTARIO	Permite crear, editar y administrar almacenes.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
62	INVENTARIO_EXISTENCIA_CONSULTAR	Consultar existencias	INVENTARIO	Permite consultar existencias de productos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
63	INVENTARIO_MOVIMIENTO_CONSULTAR	Consultar movimientos de inventario	INVENTARIO	Permite consultar movimientos de inventario.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
64	INVENTARIO_MOVIMIENTO_GESTIONAR	Gestionar movimientos de inventario	INVENTARIO	Permite gestionar movimientos de inventario.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
65	INVENTARIO_LOTE_GESTIONAR	Gestionar lotes y vencimientos	INVENTARIO	Permite administrar lotes y fechas de vencimiento.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
66	INVENTARIO_PROVEEDOR_CONSULTAR	Consultar proveedores	INVENTARIO	Permite consultar proveedores.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
67	INVENTARIO_PROVEEDOR_GESTIONAR	Gestionar proveedores	INVENTARIO	Permite crear, editar y administrar proveedores.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
68	INVENTARIO_COMPRA_CONSULTAR	Consultar compras	INVENTARIO	Permite consultar compras.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
69	INVENTARIO_COMPRA_CREAR	Crear compras	INVENTARIO	Permite registrar compras.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
70	INVENTARIO_COMPRA_EDITAR	Editar compras	INVENTARIO	Permite modificar compras.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
71	INVENTARIO_COMPRA_ANULAR	Anular compras	INVENTARIO	Permite anular compras.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
72	INVENTARIO_RECEPCION_CREAR	Registrar recepción de compras	INVENTARIO	Permite registrar recepciones de compras.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
73	INVENTARIO_RECEPCION_CONFIRMAR	Confirmar recepción de compras	INVENTARIO	Permite confirmar recepciones de compras.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
74	INVENTARIO_DEVOLUCION_CREAR	Crear devoluciones a proveedores	INVENTARIO	Permite registrar devoluciones a proveedores.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
75	INVENTARIO_DEVOLUCION_CONFIRMAR	Confirmar devoluciones a proveedores	INVENTARIO	Permite confirmar devoluciones a proveedores.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
76	INVENTARIO_TRANSFERENCIA_CONSULTAR	Consultar transferencias	INVENTARIO	Permite consultar transferencias entre almacenes.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
77	INVENTARIO_TRANSFERENCIA_CREAR	Crear transferencias	INVENTARIO	Permite crear transferencias entre almacenes.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
78	INVENTARIO_TRANSFERENCIA_ENVIAR	Despachar transferencias	INVENTARIO	Permite despachar transferencias.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
79	INVENTARIO_TRANSFERENCIA_RECIBIR	Recibir transferencias	INVENTARIO	Permite registrar la recepción de transferencias.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
80	INVENTARIO_TRANSFERENCIA_ANULAR	Anular transferencias	INVENTARIO	Permite anular transferencias.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
81	INVENTARIO_FISICO_CONSULTAR	Consultar inventarios físicos	INVENTARIO	Permite consultar inventarios físicos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
82	INVENTARIO_FISICO_CREAR	Crear inventarios físicos	INVENTARIO	Permite iniciar inventarios físicos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
83	INVENTARIO_FISICO_CONTAR	Registrar conteos físicos	INVENTARIO	Permite registrar cantidades contadas.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
84	INVENTARIO_FISICO_REVISAR	Revisar diferencias	INVENTARIO	Permite revisar diferencias de inventario.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
85	INVENTARIO_FISICO_APROBAR	Aprobar inventarios físicos y sus ajustes	INVENTARIO	Permite aprobar inventarios físicos y sus ajustes.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
86	INVENTARIO_VENTA_CONSULTAR	Consultar ventas	INVENTARIO	Permite consultar ventas.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
87	INVENTARIO_VENTA_CREAR	Crear ventas	INVENTARIO	Permite registrar ventas.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
88	INVENTARIO_VENTA_CONFIRMAR	Confirmar ventas	INVENTARIO	Permite confirmar ventas.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
89	INVENTARIO_VENTA_ANULAR	Anular ventas	INVENTARIO	Permite anular ventas.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
90	INVENTARIO_CONSUMO_CONSULTAR	Consultar consumos internos	INVENTARIO	Permite consultar consumos internos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
91	INVENTARIO_CONSUMO_CREAR	Crear consumos internos	INVENTARIO	Permite registrar consumos internos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
92	INVENTARIO_CONSUMO_CONFIRMAR	Confirmar consumos internos	INVENTARIO	Permite confirmar consumos internos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
93	INVENTARIO_CONSUMO_ANULAR	Anular consumos internos	INVENTARIO	Permite anular consumos internos.	ACTIVO	2026-12-14 17:00:49.332463-04	2026-12-14 17:00:49.332463-04
94	PLANILLAS_EMPLEADO_CONSULTAR	Consultar empleados	PLANILLAS	Permite consultar empleados registrados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
95	PLANILLAS_EMPLEADO_CREAR	Registrar empleados	PLANILLAS	Permite registrar nuevos empleados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
96	PLANILLAS_EMPLEADO_EDITAR	Editar empleados	PLANILLAS	Permite modificar información de empleados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
97	PLANILLAS_EMPLEADO_GESTIONAR_ESTADO	Gestionar estado de empleados	PLANILLAS	Permite activar o desactivar empleados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
98	PLANILLAS_TURNO_CONSULTAR	Consultar turnos	PLANILLAS	Permite consultar tipos y turnos programados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
99	PLANILLAS_TURNO_GESTIONAR	Gestionar tipos de turno	PLANILLAS	Permite administrar los tipos de turno.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
100	PLANILLAS_TURNO_PROGRAMAR	Programar turnos	PLANILLAS	Permite programar turnos de empleados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
101	PLANILLAS_TURNO_EDITAR	Editar turnos	PLANILLAS	Permite modificar turnos programados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
102	PLANILLAS_TURNO_CANCELAR	Cancelar turnos	PLANILLAS	Permite cancelar turnos programados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
103	PLANILLAS_ASISTENCIA_CONSULTAR	Consultar asistencias	PLANILLAS	Permite consultar registros de asistencia.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
104	PLANILLAS_ASISTENCIA_REGISTRAR	Registrar asistencias	PLANILLAS	Permite registrar entradas y salidas.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
105	PLANILLAS_ASISTENCIA_EDITAR	Editar asistencias	PLANILLAS	Permite corregir marcaciones.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
106	PLANILLAS_ASISTENCIA_JUSTIFICAR	Justificar asistencias	PLANILLAS	Permite registrar justificaciones.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
107	PLANILLAS_ASISTENCIA_REPORTE	Reportes de asistencia	PLANILLAS	Permite consultar reportes de asistencia.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
108	PLANILLAS_CONCEPTO_CONSULTAR	Consultar conceptos salariales	PLANILLAS	Permite consultar conceptos salariales.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
109	PLANILLAS_CONCEPTO_GESTIONAR	Gestionar conceptos salariales	PLANILLAS	Permite administrar conceptos salariales.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
110	PLANILLAS_BONO_PROPONER	Proponer bonos	PLANILLAS	Permite proponer bonos para empleados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
111	PLANILLAS_BONO_APROBAR	Aprobar bonos	PLANILLAS	Permite aprobar o rechazar bonos.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
112	PLANILLAS_DESCUENTO_PROPONER	Proponer descuentos	PLANILLAS	Permite proponer descuentos para empleados.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
113	PLANILLAS_DESCUENTO_APROBAR	Aprobar descuentos	PLANILLAS	Permite aprobar o rechazar descuentos.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
114	PLANILLAS_BENEFICIO_CONSULTAR	Consultar beneficios por rendimiento	PLANILLAS	Permite consultar beneficios por rendimiento.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
115	PLANILLAS_BENEFICIO_APROBAR	Aprobar beneficios por rendimiento	PLANILLAS	Permite aprobar beneficios por rendimiento.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
116	PLANILLAS_PERIODO_CONSULTAR	Consultar periodos	PLANILLAS	Permite consultar periodos de planilla.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
117	PLANILLAS_PERIODO_CREAR	Crear periodos	PLANILLAS	Permite crear periodos de planilla.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
118	PLANILLAS_CALCULAR	Calcular planillas	PLANILLAS	Permite calcular las liquidaciones.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
119	PLANILLAS_DETALLE_CONSULTAR	Consultar liquidaciones	PLANILLAS	Permite consultar liquidaciones individuales.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
120	PLANILLAS_DETALLE_GESTIONAR	Gestionar liquidaciones	PLANILLAS	Permite gestionar detalles de liquidación.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
121	PLANILLAS_APROBAR	Aprobar planillas	PLANILLAS	Permite aprobar planillas.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
122	PLANILLAS_CERRAR	Cerrar periodos	PLANILLAS	Permite cerrar periodos de planilla.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
123	PLANILLAS_REPORTE	Reportes de planillas	PLANILLAS	Permite generar reportes de planillas.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
124	PLANILLAS_PAGO_CONSULTAR	Consultar pagos	PLANILLAS	Permite consultar pagos de sueldos.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
125	PLANILLAS_PAGO_REGISTRAR	Registrar pagos	PLANILLAS	Permite registrar pagos de sueldos.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
126	PLANILLAS_PAGO_ANULAR	Anular pagos	PLANILLAS	Permite anular pagos de sueldos.	ACTIVO	2026-12-14 17:03:05.351149-04	2026-12-14 17:03:05.351149-04
130	CONTABILIDAD_PLAN_CUENTA_CONSULTAR	Consultar plan de cuentas	CONTABILIDAD	Permite consultar el plan de cuentas contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
131	CONTABILIDAD_PLAN_CUENTA_GESTIONAR	Gestionar plan de cuentas	CONTABILIDAD	Permite crear, editar y administrar cuentas contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
132	CONTABILIDAD_PERIODO_CONSULTAR	Consultar periodos contables	CONTABILIDAD	Permite consultar periodos contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
133	CONTABILIDAD_PERIODO_CREAR	Crear periodos contables	CONTABILIDAD	Permite crear periodos contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
134	CONTABILIDAD_PERIODO_CERRAR	Cerrar periodos contables	CONTABILIDAD	Permite cerrar periodos contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
135	CONTABILIDAD_CENTRO_COSTO_CONSULTAR	Consultar centros de costo	CONTABILIDAD	Permite consultar centros de costo.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
136	CONTABILIDAD_CENTRO_COSTO_GESTIONAR	Gestionar centros de costo	CONTABILIDAD	Permite administrar centros de costo.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
137	CONTABILIDAD_REGLA_CONSULTAR	Consultar reglas contables	CONTABILIDAD	Permite consultar reglas de contabilización.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
138	CONTABILIDAD_REGLA_GESTIONAR	Gestionar reglas contables	CONTABILIDAD	Permite administrar reglas de contabilización.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
139	CONTABILIDAD_ASIENTO_CONSULTAR	Consultar asientos contables	CONTABILIDAD	Permite consultar asientos contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
140	CONTABILIDAD_ASIENTO_CREAR	Crear asientos contables	CONTABILIDAD	Permite crear asientos contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
141	CONTABILIDAD_ASIENTO_EDITAR	Editar asientos contables	CONTABILIDAD	Permite editar asientos en borrador.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
142	CONTABILIDAD_ASIENTO_CONTABILIZAR	Contabilizar asientos	CONTABILIDAD	Permite contabilizar asientos contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
143	CONTABILIDAD_ASIENTO_ANULAR	Anular asientos	CONTABILIDAD	Permite anular asientos según las reglas contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
144	CONTABILIDAD_APERTURA_CONSULTAR	Consultar aperturas contables	CONTABILIDAD	Permite consultar aperturas contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
145	CONTABILIDAD_APERTURA_REGISTRAR	Registrar aperturas contables	CONTABILIDAD	Permite registrar aperturas contables.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
146	CONTABILIDAD_CUENTA_TESORERIA_CONSULTAR	Consultar cuentas de tesorería	CONTABILIDAD	Permite consultar cuentas de tesorería.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
147	CONTABILIDAD_CUENTA_TESORERIA_GESTIONAR	Gestionar cuentas de tesorería	CONTABILIDAD	Permite administrar cuentas de tesorería.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
148	CONTABILIDAD_CAJA_CONSULTAR	Consultar cajas	CONTABILIDAD	Permite consultar cajas.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
149	CONTABILIDAD_CAJA_GESTIONAR	Gestionar cajas	CONTABILIDAD	Permite administrar cajas.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
150	CONTABILIDAD_CUENTA_BANCARIA_CONSULTAR	Consultar cuentas bancarias	CONTABILIDAD	Permite consultar cuentas bancarias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
151	CONTABILIDAD_CUENTA_BANCARIA_GESTIONAR	Gestionar cuentas bancarias	CONTABILIDAD	Permite administrar cuentas bancarias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
152	CONTABILIDAD_APERTURA_CAJA_CONSULTAR	Consultar aperturas de caja	CONTABILIDAD	Permite consultar aperturas y cierres de caja.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
153	CONTABILIDAD_APERTURA_CAJA_ABRIR	Abrir cajas	CONTABILIDAD	Permite abrir cajas.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
154	CONTABILIDAD_APERTURA_CAJA_CERRAR	Cerrar cajas	CONTABILIDAD	Permite cerrar cajas.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
155	CONTABILIDAD_APERTURA_CAJA_ANULAR	Anular aperturas de caja	CONTABILIDAD	Permite anular aperturas de caja.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
156	CONTABILIDAD_TRANSFERENCIA_CONSULTAR	Consultar transferencias	CONTABILIDAD	Permite consultar transferencias entre cuentas de tesorería.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
157	CONTABILIDAD_TRANSFERENCIA_REGISTRAR	Registrar transferencias	CONTABILIDAD	Permite registrar transferencias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
158	CONTABILIDAD_TRANSFERENCIA_CONFIRMAR	Confirmar transferencias	CONTABILIDAD	Permite confirmar transferencias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
159	CONTABILIDAD_TRANSFERENCIA_ANULAR	Anular transferencias	CONTABILIDAD	Permite anular transferencias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
160	CONTABILIDAD_MOVIMIENTO_TESORERIA_CONSULTAR	Consultar movimientos de tesorería	CONTABILIDAD	Permite consultar movimientos de tesorería.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
161	CONTABILIDAD_MOVIMIENTO_TESORERIA_REGISTRAR	Registrar movimientos de tesorería	CONTABILIDAD	Permite registrar movimientos de tesorería.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
162	CONTABILIDAD_MOVIMIENTO_TESORERIA_CONFIRMAR	Confirmar movimientos de tesorería	CONTABILIDAD	Permite confirmar movimientos de tesorería.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
163	CONTABILIDAD_MOVIMIENTO_TESORERIA_ANULAR	Anular movimientos de tesorería	CONTABILIDAD	Permite anular movimientos de tesorería.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
164	CONTABILIDAD_CATEGORIA_INGRESO_CONSULTAR	Consultar categorías de ingresos	CONTABILIDAD	Permite consultar categorías contables de ingresos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
165	CONTABILIDAD_CATEGORIA_INGRESO_GESTIONAR	Gestionar categorías de ingresos	CONTABILIDAD	Permite administrar categorías contables de ingresos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
166	CONTABILIDAD_CATEGORIA_GASTO_CONSULTAR	Consultar categorías de gastos	CONTABILIDAD	Permite consultar categorías contables de gastos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
167	CONTABILIDAD_CATEGORIA_GASTO_GESTIONAR	Gestionar categorías de gastos	CONTABILIDAD	Permite administrar categorías contables de gastos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
168	CONTABILIDAD_GASTO_CONSULTAR	Consultar gastos	CONTABILIDAD	Permite consultar gastos registrados en contabilidad.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
169	CONTABILIDAD_GASTO_REGISTRAR	Registrar gastos	CONTABILIDAD	Permite registrar gastos propios de contabilidad.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
170	CONTABILIDAD_GASTO_EDITAR	Editar gastos	CONTABILIDAD	Permite editar gastos según su estado.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
171	CONTABILIDAD_GASTO_CONTABILIZAR	Contabilizar gastos	CONTABILIDAD	Permite contabilizar gastos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
172	CONTABILIDAD_GASTO_ANULAR	Anular gastos	CONTABILIDAD	Permite anular gastos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
173	CONTABILIDAD_GASTO_PAGO_CONSULTAR	Consultar pagos de gastos	CONTABILIDAD	Permite consultar pagos asociados a gastos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
174	CONTABILIDAD_GASTO_PAGO_REGISTRAR	Registrar pagos de gastos	CONTABILIDAD	Permite registrar pagos asociados a gastos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
175	CONTABILIDAD_GASTO_PAGO_ANULAR	Anular pagos de gastos	CONTABILIDAD	Permite anular pagos asociados a gastos.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
176	CONTABILIDAD_CONCILIACION_CONSULTAR	Consultar conciliaciones bancarias	CONTABILIDAD	Permite consultar conciliaciones bancarias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
177	CONTABILIDAD_CONCILIACION_CREAR	Crear conciliaciones bancarias	CONTABILIDAD	Permite crear conciliaciones bancarias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
178	CONTABILIDAD_CONCILIACION_EDITAR	Editar conciliaciones bancarias	CONTABILIDAD	Permite editar conciliaciones en proceso.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
179	CONTABILIDAD_CONCILIACION_CONCILIAR	Conciliar movimientos bancarios	CONTABILIDAD	Permite conciliar movimientos bancarios.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
180	CONTABILIDAD_CONCILIACION_CERRAR	Cerrar conciliaciones bancarias	CONTABILIDAD	Permite cerrar conciliaciones bancarias.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
181	CONTABILIDAD_AUDITORIA_CONSULTAR	Consultar auditoría contable	CONTABILIDAD	Permite consultar el historial de auditoría contable.	ACTIVO	2026-12-14 17:08:44.781838-04	2026-12-14 17:08:44.781838-04
182	USUARIO_CONSULTAR	Consultar usuarios	USUARIOS	Permite consultar usuarios registrados.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
183	USUARIO_CREAR	Registrar usuarios	USUARIOS	Permite registrar nuevos usuarios.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
184	USUARIO_EDITAR	Editar usuarios	USUARIOS	Permite modificar información de usuarios.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
185	USUARIO_GESTIONAR_ESTADO	Gestionar estado de usuarios	USUARIOS	Permite activar o desactivar usuarios.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
186	USUARIO_ASIGNAR_ROL	Asignar roles	USUARIOS	Permite asignar roles a usuarios.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
187	USUARIO_QUITAR_ROL	Retirar roles	USUARIOS	Permite retirar roles de usuarios.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
188	ROL_CONSULTAR	Consultar roles	ROLES	Permite consultar roles registrados.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
189	ROL_CREAR	Crear roles	ROLES	Permite crear nuevos roles.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
190	ROL_EDITAR	Editar roles	ROLES	Permite modificar roles.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
191	ROL_GESTIONAR_ESTADO	Gestionar estado de roles	ROLES	Permite activar o desactivar roles.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
192	ROL_GESTIONAR_PERMISOS	Gestionar permisos de roles	ROLES	Permite asignar y retirar permisos de los roles.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
193	PERMISO_CONSULTAR	Consultar permisos	PERMISOS	Permite consultar el catálogo de permisos.	ACTIVO	2026-12-15 08:58:34.096685-04	2026-12-15 08:58:34.096685-04
194	CATEGORIA_CONSULTAR	Consultar categorías	RECEPCION	Permite consultar las categorías.	ACTIVO	2026-12-15 16:43:04.009371-04	2026-12-15 16:43:04.009371-04
195	CATEGORIA_CREAR	Crear categorías	RECEPCION	Permite registrar nuevas categorías.	ACTIVO	2026-12-15 16:43:04.009371-04	2026-12-15 16:43:04.009371-04
196	CATEGORIA_EDITAR	Editar categorías	RECEPCION	Permite modificar categorías existentes.	ACTIVO	2026-12-15 16:43:04.009371-04	2026-12-15 16:43:04.009371-04
197	CATEGORIA_GESTIONAR_ESTADO	Gestionar estado de categorías	RECEPCION	Permite activar y desactivar categorías.	ACTIVO	2026-12-15 16:43:04.009371-04	2026-12-15 16:43:04.009371-04
198	NIVEL_CONSULTAR	Consultar niveles	RECEPCION	Permite consultar los niveles registrados.	ACTIVO	2026-12-15 17:15:05.04505-04	2026-12-15 17:15:05.04505-04
199	NIVEL_CREAR	Crear niveles	RECEPCION	Permite registrar nuevos niveles.	ACTIVO	2026-12-15 17:15:05.04505-04	2026-12-15 17:15:05.04505-04
200	NIVEL_EDITAR	Editar niveles	RECEPCION	Permite modificar los niveles registrados.	ACTIVO	2026-12-15 17:15:05.04505-04	2026-12-15 17:15:05.04505-04
201	NIVEL_GESTIONAR_ESTADO	Gestionar estado de niveles	RECEPCION	Permite activar y desactivar niveles.	ACTIVO	2026-12-15 17:15:05.04505-04	2026-12-15 17:15:05.04505-04
202	PERMISO_CREAR	Crear permisos	ROLES	Permite registrar nuevos permisos en el catálogo.	ACTIVO	2026-12-15 17:29:07.439088-04	2026-12-15 17:29:07.439088-04
203	PERMISO_EDITAR	Editar permisos	ROLES	Permite modificar la información descriptiva de los permisos.	ACTIVO	2026-12-15 17:29:07.439088-04	2026-12-15 17:29:07.439088-04
204	PERMISO_GESTIONAR_ESTADO	Gestionar estado de permisos	ROLES	Permite activar o desactivar permisos.	ACTIVO	2026-12-15 17:29:07.439088-04	2026-12-15 17:29:07.439088-04
205	PRUEBA_PERMISO_GHI	Permiso de prueba GHI actualizado	ROLES	Prueba de actualización de los datos descriptivos del permiso.	ACTIVO	2026-12-15 17:34:14.791674-04	2026-12-15 17:36:44.996106-04
206	CAPACIDAD_CONSULTAR	Consultar capacidades	RECEPCION	Permite consultar las capacidades registradas.	ACTIVO	2026-12-16 09:48:56.536308-04	2026-12-16 09:48:56.536308-04
207	CAPACIDAD_CREAR	Crear capacidades	RECEPCION	Permite registrar nuevas capacidades.	ACTIVO	2026-12-16 09:48:56.536308-04	2026-12-16 09:48:56.536308-04
208	CAPACIDAD_EDITAR	Editar capacidades	RECEPCION	Permite modificar capacidades existentes.	ACTIVO	2026-12-16 09:48:56.536308-04	2026-12-16 09:48:56.536308-04
209	CAPACIDAD_GESTIONAR_ESTADO	Gestionar estado de capacidades	RECEPCION	Permite activar y desactivar capacidades.	ACTIVO	2026-12-16 09:48:56.536308-04	2026-12-16 09:48:56.536308-04
210	CAPACIDAD_GRUPO_CONSULTAR	Consultar capacidades de grupos	RECEPCION	Permite consultar las capacidades configuradas para los grupos de habitaciones.	ACTIVO	2026-12-16 10:01:54.945936-04	2026-12-16 10:01:54.945936-04
211	CAPACIDAD_GRUPO_CREAR	Registrar capacidades en grupos	RECEPCION	Permite registrar capacidades y cantidades en los grupos de habitaciones.	ACTIVO	2026-12-16 10:01:54.945936-04	2026-12-16 10:01:54.945936-04
212	CAPACIDAD_GRUPO_EDITAR	Editar capacidades de grupos	RECEPCION	Permite modificar las cantidades de capacidad configuradas en los grupos.	ACTIVO	2026-12-16 10:01:54.945936-04	2026-12-16 10:01:54.945936-04
213	GRUPO_CONSULTAR	Consultar grupos	RECEPCION	Permite consultar los grupos de habitaciones.	ACTIVO	2026-12-16 10:25:01.395346-04	2026-12-16 10:25:01.395346-04
214	GRUPO_CREAR	Crear grupos	RECEPCION	Permite registrar grupos de habitaciones.	ACTIVO	2026-12-16 10:25:01.395346-04	2026-12-16 10:25:01.395346-04
215	GRUPO_EDITAR	Editar grupos	RECEPCION	Permite modificar grupos de habitaciones.	ACTIVO	2026-12-16 10:25:01.395346-04	2026-12-16 10:25:01.395346-04
216	TIPO_SERVICIO_CONSULTAR	Consultar tipos de servicio	RECEPCION	Permite consultar los tipos de servicio.	ACTIVO	2026-12-16 10:49:35.740602-04	2026-12-16 10:49:35.740602-04
217	TIPO_SERVICIO_CREAR	Crear tipos de servicio	RECEPCION	Permite registrar tipos de servicio.	ACTIVO	2026-12-16 10:49:35.740602-04	2026-12-16 10:49:35.740602-04
218	TIPO_SERVICIO_EDITAR	Editar tipos de servicio	RECEPCION	Permite modificar tipos de servicio.	ACTIVO	2026-12-16 10:49:35.740602-04	2026-12-16 10:49:35.740602-04
219	TIPO_SERVICIO_GESTIONAR_ESTADO	Gestionar estado de tipos de servicio	RECEPCION	Permite activar y desactivar tipos de servicio.	ACTIVO	2026-12-16 10:49:35.740602-04	2026-12-16 10:49:35.740602-04
220	HABITACION_CONSULTAR	Consultar habitaciones	RECEPCION	Permite consultar las habitaciones.	ACTIVO	2026-12-16 11:04:41.762923-04	2026-12-16 11:04:41.762923-04
221	HABITACION_CREAR	Crear habitaciones	RECEPCION	Permite registrar habitaciones.	ACTIVO	2026-12-16 11:04:41.762923-04	2026-12-16 11:04:41.762923-04
222	HABITACION_EDITAR	Editar habitaciones	RECEPCION	Permite modificar los datos de las habitaciones.	ACTIVO	2026-12-16 11:04:41.762923-04	2026-12-16 11:04:41.762923-04
223	HABITACION_GESTIONAR_ESTADO	Gestionar estado de habitaciones	RECEPCION	Permite gestionar el estado operativo y administrativo de las habitaciones.	ACTIVO	2026-12-16 11:04:41.762923-04	2026-12-16 11:04:41.762923-04
224	CAMA_CONSULTAR	Consultar camas	RECEPCION	Permite consultar los tipos de cama.	ACTIVO	2026-12-16 11:22:25.696679-04	2026-12-16 11:22:25.696679-04
225	CAMA_CREAR	Crear camas	RECEPCION	Permite registrar tipos de cama.	ACTIVO	2026-12-16 11:22:25.696679-04	2026-12-16 11:22:25.696679-04
226	CAMA_EDITAR	Editar camas	RECEPCION	Permite modificar tipos de cama.	ACTIVO	2026-12-16 11:22:25.696679-04	2026-12-16 11:22:25.696679-04
227	CAMA_GESTIONAR_ESTADO	Gestionar estado de camas	RECEPCION	Permite activar y desactivar tipos de cama.	ACTIVO	2026-12-16 11:22:25.696679-04	2026-12-16 11:22:25.696679-04
228	HABITACION_CAMA_CONSULTAR	Consultar camas por habitación	RECEPCION	Permite consultar las camas asignadas a las habitaciones.	ACTIVO	2026-12-16 11:28:12.733701-04	2026-12-16 11:28:12.733701-04
229	HABITACION_CAMA_CREAR	Asignar camas a habitaciones	RECEPCION	Permite asignar camas a las habitaciones.	ACTIVO	2026-12-16 11:28:12.733701-04	2026-12-16 11:28:12.733701-04
230	HABITACION_CAMA_EDITAR	Editar camas de habitaciones	RECEPCION	Permite modificar las asignaciones de camas.	ACTIVO	2026-12-16 11:28:12.733701-04	2026-12-16 11:28:12.733701-04
231	HABITACION_CAMA_ELIMINAR	Eliminar camas de habitaciones	RECEPCION	Permite retirar asignaciones de camas de las habitaciones.	ACTIVO	2026-12-16 11:28:12.733701-04	2026-12-16 11:28:12.733701-04
232	CATEGORIA_LENCERIA_CONSULTAR	Consultar categorías de lencería	RECEPCION	Permite consultar las categorías de lencería.	ACTIVO	2026-12-16 11:43:46.642437-04	2026-12-16 11:43:46.642437-04
233	CATEGORIA_LENCERIA_CREAR	Crear categorías de lencería	RECEPCION	Permite registrar nuevas categorías de lencería.	ACTIVO	2026-12-16 11:43:46.642437-04	2026-12-16 11:43:46.642437-04
234	CATEGORIA_LENCERIA_EDITAR	Editar categorías de lencería	RECEPCION	Permite modificar categorías de lencería.	ACTIVO	2026-12-16 11:43:46.642437-04	2026-12-16 11:43:46.642437-04
235	CATEGORIA_LENCERIA_GESTIONAR_ESTADO	Gestionar estado de categorías de lencería	RECEPCION	Permite activar o desactivar categorías de lencería.	ACTIVO	2026-12-16 11:43:46.642437-04	2026-12-16 11:43:46.642437-04
236	LENCERIA_CONSULTAR	Consultar lencería	RECEPCION	Permite consultar los registros de lencería.	ACTIVO	2026-12-16 12:00:38.745027-04	2026-12-16 12:00:38.745027-04
237	LENCERIA_CREAR	Crear lencería	RECEPCION	Permite registrar nuevos elementos de lencería.	ACTIVO	2026-12-16 12:00:38.745027-04	2026-12-16 12:00:38.745027-04
238	LENCERIA_EDITAR	Editar lencería	RECEPCION	Permite modificar los registros de lencería.	ACTIVO	2026-12-16 12:00:38.745027-04	2026-12-16 12:00:38.745027-04
239	LENCERIA_GESTIONAR_ESTADO	Gestionar estado de lencería	RECEPCION	Permite activar o desactivar registros de lencería.	ACTIVO	2026-12-16 12:00:38.745027-04	2026-12-16 12:00:38.745027-04
240	COMPOSICION_CAMA_CONSULTAR	Consultar composición de camas	RECEPCION	Permite consultar los elementos de lencería que componen cada tipo de cama.	ACTIVO	2026-12-16 12:10:10.266831-04	2026-12-16 12:10:10.266831-04
241	COMPOSICION_CAMA_CREAR	Crear composición de camas	RECEPCION	Permite registrar elementos de lencería en la composición de cada tipo de cama.	ACTIVO	2026-12-16 12:10:10.266831-04	2026-12-16 12:10:10.266831-04
242	COMPOSICION_CAMA_EDITAR	Editar composición de camas	RECEPCION	Permite modificar las cantidades y características de la composición de camas.	ACTIVO	2026-12-16 12:10:10.266831-04	2026-12-16 12:10:10.266831-04
243	COMPOSICION_CAMA_ELIMINAR	Eliminar composición de camas	RECEPCION	Permite eliminar elementos de la composición de camas.	ACTIVO	2026-12-16 12:10:10.266831-04	2026-12-16 12:10:10.266831-04
244	CONFIG_HABITACION_LENCERIA_CONSULTAR	Consultar configuración de lencería por habitación	RECEPCION	Permite consultar la configuración de lencería de las habitaciones.	ACTIVO	2026-12-16 14:18:46.853615-04	2026-12-16 14:18:46.853615-04
245	CONFIG_HABITACION_LENCERIA_CREAR	Crear configuración de lencería por habitación	RECEPCION	Permite registrar la configuración de lencería de las habitaciones.	ACTIVO	2026-12-16 14:18:46.853615-04	2026-12-16 14:18:46.853615-04
246	CONFIG_HABITACION_LENCERIA_EDITAR	Editar configuración de lencería por habitación	RECEPCION	Permite modificar la cantidad requerida y observaciones de la configuración.	ACTIVO	2026-12-16 14:18:46.853615-04	2026-12-16 14:18:46.853615-04
247	CONFIG_HABITACION_LENCERIA_ELIMINAR	Eliminar configuración de lencería por habitación	RECEPCION	Permite eliminar configuraciones de lencería de las habitaciones.	ACTIVO	2026-12-16 14:18:46.853615-04	2026-12-16 14:18:46.853615-04
248	TIPO_SERVICIO_HABITACION_CONSULTAR	Consultar tipos de servicio por habitación	RECEPCION	Permite consultar los tipos de servicio asignados a las habitaciones.	ACTIVO	2026-12-16 18:44:05.506509-04	2026-12-16 18:44:05.506509-04
249	TIPO_SERVICIO_HABITACION_CREAR	Asignar tipos de servicio a habitaciones	RECEPCION	Permite asignar tipos de servicio a las habitaciones.	ACTIVO	2026-12-16 18:44:05.506509-04	2026-12-16 18:44:05.506509-04
250	TIPO_SERVICIO_HABITACION_ELIMINAR	Eliminar tipos de servicio de habitaciones	RECEPCION	Permite eliminar asignaciones de tipos de servicio a habitaciones.	ACTIVO	2026-12-16 18:44:05.506509-04	2026-12-16 18:44:05.506509-04
251	HABITACION_GRUPO_CONSULTAR	Consultar grupos de habitación	RECEPCION	Permite consultar los grupos asignados a las habitaciones.	ACTIVO	2026-12-22 09:24:05.288741-04	2026-12-22 09:24:05.288741-04
252	HABITACION_GRUPO_CREAR	Asignar grupos a habitaciones	RECEPCION	Permite asignar grupos a las habitaciones.	ACTIVO	2026-12-22 09:24:05.288741-04	2026-12-22 09:24:05.288741-04
253	HABITACION_GRUPO_EDITAR	Editar grupos de habitación	RECEPCION	Permite modificar las asignaciones y prioridades de grupos.	ACTIVO	2026-12-22 09:24:05.288741-04	2026-12-22 09:24:05.288741-04
254	HABITACION_GRUPO_ELIMINAR	Retirar grupos de habitaciones	RECEPCION	Permite retirar grupos asignados a las habitaciones.	ACTIVO	2026-12-22 09:24:05.288741-04	2026-12-22 09:24:05.288741-04
255	HABITACION_CAMA_LENCERIA_CONSULTAR	Consultar lencería de camas por habitación	RECEPCION	Permite consultar los elementos de lencería asignados a cada cama de una habitación.	ACTIVO	2026-12-23 08:41:21.703342-04	2026-12-23 08:41:21.703342-04
256	HABITACION_CAMA_LENCERIA_CREAR	Asignar lencería a camas de habitación	RECEPCION	Permite asignar elementos de lencería a las camas de una habitación.	ACTIVO	2026-12-23 08:41:21.703342-04	2026-12-23 08:41:21.703342-04
257	HABITACION_CAMA_LENCERIA_EDITAR	Editar lencería de camas por habitación	RECEPCION	Permite modificar cantidades y obligatoriedad de los elementos de lencería asignados.	ACTIVO	2026-12-23 08:41:21.703342-04	2026-12-23 08:41:21.703342-04
258	HABITACION_CAMA_LENCERIA_ELIMINAR	Retirar lencería de camas por habitación	RECEPCION	Permite retirar elementos de lencería de la configuración de una cama en una habitación.	ACTIVO	2026-12-23 08:41:21.703342-04	2026-12-23 08:41:21.703342-04
259	RESERVA_CONSULTAR	Consultar disponibilidad	RESERVAS	Permite consultar la disponibilidad de habitaciones considerando fechas y horas de hospedaje.	ACTIVO	2026-12-23 19:23:34.734996-04	2026-12-23 19:23:34.734996-04
260	RESERVA_REGISTRAR	Registrar reservas	RESERVAS	Permite registrar reservas individuales.	ACTIVO	2026-12-23 19:35:35.414402-04	2026-12-23 19:35:35.414402-04
261	ANTICIPO_REGISTRAR	Registrar anticipos	RESERVAS	Permite registrar anticipos asociados a reservas individuales.	ACTIVO	2026-12-23 20:31:02.263869-04	2026-12-23 20:31:02.263869-04
262	CAJA_ABRIR	Abrir caja	CONTABILIDAD	\N	ACTIVO	2026-12-24 14:46:23.317234-04	2026-12-24 14:46:23.317234-04
263	PERSONA_CONSULTAR	Consultar personas	PERSONAS	Buscar y consultar información de personas registradas.	ACTIVO	2026-12-28 09:04:58.752767-04	2026-12-28 09:04:58.752767-04
264	PERSONA_REGISTRAR	Registrar personas	PERSONAS	Registrar nuevas personas en el sistema.	ACTIVO	2026-12-28 09:04:58.752767-04	2026-12-28 09:04:58.752767-04
265	CAJA_CONSULTAR	Consultar caja	CONTABILIDAD	Consultar cajas disponibles, apertura actual y movimientos de tesorería	ACTIVO	2026-12-28 19:51:00.769194-04	2026-12-28 19:51:00.769194-04
\.


--
-- TOC entry 7668 (class 0 OID 63422)
-- Dependencies: 229
-- Data for Name: persona; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.persona (persona_id, nombres, apellidos, tipo_documento, numero_documento, expedicion, fecha_nacimiento, telefono, email, direccion, estado_civil, razon_social, numero_nit, profesion, procedencia, visita, tipo, observaciones, estado, created_at, updated_at) FROM stdin;
1	ANA MARIA	SANCHEZ	CARNET_IDENTIDAD	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	NORMAL	\N	ACTIVO	2026-12-14 11:59:44.048738-04	2026-12-14 11:59:44.048738-04
2	BRUNO	DIAZ	CARNET_IDENTIDAD	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	NORMAL	\N	ACTIVO	2026-12-14 12:19:53.991494-04	2026-12-14 12:19:53.991494-04
4	CARLOS ALBERTO	PEREZ	CARNET_IDENTIDAD	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	NORMAL	\N	ACTIVO	2026-12-15 09:25:34.161513-04	2026-12-15 09:25:34.161513-04
5	CARLOS	MENDOZA	CARNET_IDENTIDAD	12345678	\N	\N	70000000	\N	\N	\N	\N	\N	\N	\N	\N	NORMAL	\N	ACTIVO	2026-12-23 19:37:45.537121-04	2026-12-23 19:37:45.537121-04
6	MARIA	MENDOZA	CARNET_IDENTIDAD	87654321	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	NORMAL	\N	ACTIVO	2026-12-23 19:37:45.537121-04	2026-12-23 19:37:45.537121-04
3	BRUNO	BATMAN	CARNET_IDENTIDAD	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	NORMAL	\N	ACTIVO	2026-12-15 08:48:31.518263-04	2026-12-15 08:48:31.518263-04
7	ROBERTO CARLOS	SUAREZ	CARNET_IDENTIDAD	598541 SC	\N	\N	60487956	\N	\N	\N	\N	\N	\N	\N	\N	NORMAL	\N	ACTIVO	2026-12-28 17:40:54.599226-04	2026-12-28 17:40:54.599226-04
\.


--
-- TOC entry 7913 (class 0 OID 67402)
-- Dependencies: 474
-- Data for Name: recuperacion_password; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.recuperacion_password (recuperacion_password_id, usuario_id, token_hash, fecha_expiracion, utilizado_en, revocado_en, ip_solicitud, user_agent, created_at) FROM stdin;
\.


--
-- TOC entry 7676 (class 0 OID 63506)
-- Dependencies: 237
-- Data for Name: rol; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.rol (rol_id, codigo, nombre, descripcion, activo) FROM stdin;
2	RECEPCIONISTA	Recepcionista	Personal encargado de las operaciones de recepción del hotel.	t
3	SUPERVISOR	Supervisor	Personal encargado de supervisar las operaciones del hotel.	t
1	ADMINISTRADOR	Administrador	Rol principal con acceso administrativo a los módulos de Gestión de Hoteles Itzel (GHI).	t
\.


--
-- TOC entry 7682 (class 0 OID 63565)
-- Dependencies: 243
-- Data for Name: rol_permiso; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.rol_permiso (rol_permiso_id, rol_id, permiso_id, created_at) FROM stdin;
1	1	1	2026-12-14 16:46:26.472492-04
2	1	2	2026-12-14 16:46:26.472492-04
3	1	3	2026-12-14 16:46:26.472492-04
4	1	4	2026-12-14 16:46:26.472492-04
5	1	5	2026-12-14 16:46:26.472492-04
6	1	6	2026-12-14 16:46:26.472492-04
7	1	7	2026-12-14 16:46:26.472492-04
8	1	8	2026-12-14 16:46:26.472492-04
9	1	9	2026-12-14 16:46:26.472492-04
10	1	10	2026-12-14 16:46:26.472492-04
11	1	11	2026-12-14 16:46:26.472492-04
12	1	12	2026-12-14 16:46:26.472492-04
13	1	13	2026-12-14 16:46:26.472492-04
14	1	14	2026-12-14 16:46:26.472492-04
15	1	15	2026-12-14 16:46:26.472492-04
16	1	16	2026-12-14 16:46:26.472492-04
17	1	17	2026-12-14 16:46:26.472492-04
18	1	18	2026-12-14 16:46:26.472492-04
19	1	19	2026-12-14 16:46:26.472492-04
20	1	20	2026-12-14 16:46:26.472492-04
21	1	21	2026-12-14 16:46:26.472492-04
22	1	22	2026-12-14 16:46:26.472492-04
23	1	23	2026-12-14 16:46:26.472492-04
24	1	24	2026-12-14 16:46:26.472492-04
25	1	25	2026-12-14 16:46:26.472492-04
26	1	26	2026-12-14 16:46:26.472492-04
27	1	27	2026-12-14 16:46:26.472492-04
28	1	28	2026-12-14 16:46:26.472492-04
29	1	29	2026-12-14 16:46:26.472492-04
30	1	30	2026-12-14 16:46:26.472492-04
31	1	31	2026-12-14 16:46:26.472492-04
32	1	32	2026-12-14 16:56:14.043651-04
33	1	33	2026-12-14 16:56:14.043651-04
34	1	34	2026-12-14 16:56:14.043651-04
35	1	35	2026-12-14 16:56:14.043651-04
36	1	36	2026-12-14 16:56:14.043651-04
37	1	37	2026-12-14 16:56:14.043651-04
38	1	38	2026-12-14 16:56:14.043651-04
39	1	39	2026-12-14 16:56:14.043651-04
40	1	40	2026-12-14 16:56:14.043651-04
41	1	41	2026-12-14 16:56:14.043651-04
42	1	42	2026-12-14 16:56:14.043651-04
43	1	43	2026-12-14 16:56:14.043651-04
44	1	44	2026-12-14 16:56:14.043651-04
45	1	45	2026-12-14 16:56:14.043651-04
46	1	46	2026-12-14 16:56:14.043651-04
47	1	47	2026-12-14 16:56:14.043651-04
48	1	48	2026-12-14 16:56:14.043651-04
49	1	49	2026-12-14 16:56:14.043651-04
50	1	50	2026-12-14 16:56:14.043651-04
51	1	51	2026-12-14 16:56:14.043651-04
52	1	52	2026-12-14 16:56:14.043651-04
53	1	53	2026-12-14 16:56:14.043651-04
54	1	54	2026-12-14 16:56:14.043651-04
55	1	55	2026-12-14 17:00:49.332463-04
56	1	56	2026-12-14 17:00:49.332463-04
57	1	57	2026-12-14 17:00:49.332463-04
58	1	58	2026-12-14 17:00:49.332463-04
59	1	59	2026-12-14 17:00:49.332463-04
60	1	60	2026-12-14 17:00:49.332463-04
61	1	61	2026-12-14 17:00:49.332463-04
62	1	62	2026-12-14 17:00:49.332463-04
63	1	63	2026-12-14 17:00:49.332463-04
64	1	64	2026-12-14 17:00:49.332463-04
65	1	65	2026-12-14 17:00:49.332463-04
66	1	66	2026-12-14 17:00:49.332463-04
67	1	67	2026-12-14 17:00:49.332463-04
68	1	68	2026-12-14 17:00:49.332463-04
69	1	69	2026-12-14 17:00:49.332463-04
70	1	70	2026-12-14 17:00:49.332463-04
71	1	71	2026-12-14 17:00:49.332463-04
72	1	72	2026-12-14 17:00:49.332463-04
73	1	73	2026-12-14 17:00:49.332463-04
74	1	74	2026-12-14 17:00:49.332463-04
75	1	75	2026-12-14 17:00:49.332463-04
76	1	76	2026-12-14 17:00:49.332463-04
77	1	77	2026-12-14 17:00:49.332463-04
78	1	78	2026-12-14 17:00:49.332463-04
79	1	79	2026-12-14 17:00:49.332463-04
80	1	80	2026-12-14 17:00:49.332463-04
81	1	81	2026-12-14 17:00:49.332463-04
82	1	82	2026-12-14 17:00:49.332463-04
83	1	83	2026-12-14 17:00:49.332463-04
84	1	84	2026-12-14 17:00:49.332463-04
85	1	85	2026-12-14 17:00:49.332463-04
86	1	86	2026-12-14 17:00:49.332463-04
87	1	87	2026-12-14 17:00:49.332463-04
88	1	88	2026-12-14 17:00:49.332463-04
89	1	89	2026-12-14 17:00:49.332463-04
90	1	90	2026-12-14 17:00:49.332463-04
91	1	91	2026-12-14 17:00:49.332463-04
92	1	92	2026-12-14 17:00:49.332463-04
93	1	93	2026-12-14 17:00:49.332463-04
94	1	94	2026-12-14 17:03:05.351149-04
95	1	95	2026-12-14 17:03:05.351149-04
96	1	96	2026-12-14 17:03:05.351149-04
97	1	97	2026-12-14 17:03:05.351149-04
98	1	98	2026-12-14 17:03:05.351149-04
99	1	99	2026-12-14 17:03:05.351149-04
100	1	100	2026-12-14 17:03:05.351149-04
101	1	101	2026-12-14 17:03:05.351149-04
102	1	102	2026-12-14 17:03:05.351149-04
103	1	103	2026-12-14 17:03:05.351149-04
104	1	104	2026-12-14 17:03:05.351149-04
105	1	105	2026-12-14 17:03:05.351149-04
106	1	106	2026-12-14 17:03:05.351149-04
107	1	107	2026-12-14 17:03:05.351149-04
108	1	108	2026-12-14 17:03:05.351149-04
109	1	109	2026-12-14 17:03:05.351149-04
110	1	110	2026-12-14 17:03:05.351149-04
111	1	111	2026-12-14 17:03:05.351149-04
112	1	112	2026-12-14 17:03:05.351149-04
113	1	113	2026-12-14 17:03:05.351149-04
114	1	114	2026-12-14 17:03:05.351149-04
115	1	115	2026-12-14 17:03:05.351149-04
116	1	116	2026-12-14 17:03:05.351149-04
117	1	117	2026-12-14 17:03:05.351149-04
118	1	118	2026-12-14 17:03:05.351149-04
119	1	119	2026-12-14 17:03:05.351149-04
120	1	120	2026-12-14 17:03:05.351149-04
121	1	121	2026-12-14 17:03:05.351149-04
122	1	122	2026-12-14 17:03:05.351149-04
123	1	123	2026-12-14 17:03:05.351149-04
124	1	124	2026-12-14 17:03:05.351149-04
125	1	125	2026-12-14 17:03:05.351149-04
126	1	126	2026-12-14 17:03:05.351149-04
130	1	130	2026-12-14 17:08:44.781838-04
131	1	131	2026-12-14 17:08:44.781838-04
132	1	132	2026-12-14 17:08:44.781838-04
133	1	133	2026-12-14 17:08:44.781838-04
134	1	134	2026-12-14 17:08:44.781838-04
135	1	135	2026-12-14 17:08:44.781838-04
136	1	136	2026-12-14 17:08:44.781838-04
137	1	137	2026-12-14 17:08:44.781838-04
138	1	138	2026-12-14 17:08:44.781838-04
139	1	139	2026-12-14 17:08:44.781838-04
140	1	140	2026-12-14 17:08:44.781838-04
141	1	141	2026-12-14 17:08:44.781838-04
142	1	142	2026-12-14 17:08:44.781838-04
143	1	143	2026-12-14 17:08:44.781838-04
144	1	144	2026-12-14 17:08:44.781838-04
145	1	145	2026-12-14 17:08:44.781838-04
146	1	146	2026-12-14 17:08:44.781838-04
147	1	147	2026-12-14 17:08:44.781838-04
148	1	148	2026-12-14 17:08:44.781838-04
149	1	149	2026-12-14 17:08:44.781838-04
150	1	150	2026-12-14 17:08:44.781838-04
151	1	151	2026-12-14 17:08:44.781838-04
152	1	152	2026-12-14 17:08:44.781838-04
153	1	153	2026-12-14 17:08:44.781838-04
154	1	154	2026-12-14 17:08:44.781838-04
155	1	155	2026-12-14 17:08:44.781838-04
156	1	156	2026-12-14 17:08:44.781838-04
157	1	157	2026-12-14 17:08:44.781838-04
158	1	158	2026-12-14 17:08:44.781838-04
159	1	159	2026-12-14 17:08:44.781838-04
160	1	160	2026-12-14 17:08:44.781838-04
161	1	161	2026-12-14 17:08:44.781838-04
162	1	162	2026-12-14 17:08:44.781838-04
163	1	163	2026-12-14 17:08:44.781838-04
164	1	164	2026-12-14 17:08:44.781838-04
165	1	165	2026-12-14 17:08:44.781838-04
166	1	166	2026-12-14 17:08:44.781838-04
167	1	167	2026-12-14 17:08:44.781838-04
168	1	168	2026-12-14 17:08:44.781838-04
169	1	169	2026-12-14 17:08:44.781838-04
170	1	170	2026-12-14 17:08:44.781838-04
171	1	171	2026-12-14 17:08:44.781838-04
172	1	172	2026-12-14 17:08:44.781838-04
173	1	173	2026-12-14 17:08:44.781838-04
174	1	174	2026-12-14 17:08:44.781838-04
175	1	175	2026-12-14 17:08:44.781838-04
176	1	176	2026-12-14 17:08:44.781838-04
177	1	177	2026-12-14 17:08:44.781838-04
178	1	178	2026-12-14 17:08:44.781838-04
179	1	179	2026-12-14 17:08:44.781838-04
180	1	180	2026-12-14 17:08:44.781838-04
181	1	181	2026-12-14 17:08:44.781838-04
182	1	182	2026-12-15 08:58:34.096685-04
183	1	183	2026-12-15 08:58:34.096685-04
184	1	184	2026-12-15 08:58:34.096685-04
185	1	185	2026-12-15 08:58:34.096685-04
186	1	186	2026-12-15 08:58:34.096685-04
187	1	187	2026-12-15 08:58:34.096685-04
188	1	188	2026-12-15 08:58:34.096685-04
189	1	189	2026-12-15 08:58:34.096685-04
190	1	190	2026-12-15 08:58:34.096685-04
191	1	191	2026-12-15 08:58:34.096685-04
192	1	192	2026-12-15 08:58:34.096685-04
193	1	193	2026-12-15 08:58:34.096685-04
194	2	8	2026-12-15 12:19:20.363576-04
196	1	194	2026-12-15 17:05:59.960759-04
197	2	194	2026-12-15 17:05:59.960759-04
198	1	195	2026-12-15 17:05:59.960759-04
199	2	195	2026-12-15 17:05:59.960759-04
200	1	196	2026-12-15 17:05:59.960759-04
201	2	196	2026-12-15 17:05:59.960759-04
202	1	197	2026-12-15 17:05:59.960759-04
203	2	197	2026-12-15 17:05:59.960759-04
204	1	198	2026-12-15 17:15:12.419909-04
205	2	198	2026-12-15 17:15:12.419909-04
206	1	199	2026-12-15 17:15:12.419909-04
207	2	199	2026-12-15 17:15:12.419909-04
208	1	200	2026-12-15 17:15:12.419909-04
209	2	200	2026-12-15 17:15:12.419909-04
210	1	201	2026-12-15 17:15:12.419909-04
211	2	201	2026-12-15 17:15:12.419909-04
212	1	202	2026-12-15 17:29:07.439088-04
213	1	203	2026-12-15 17:29:07.439088-04
214	1	204	2026-12-15 17:29:07.439088-04
215	1	205	2026-12-15 17:34:14.791674-04
217	1	206	2026-12-16 09:49:47.876072-04
218	2	206	2026-12-16 09:49:47.876072-04
219	1	207	2026-12-16 09:49:47.876072-04
220	2	207	2026-12-16 09:49:47.876072-04
221	1	208	2026-12-16 09:49:47.876072-04
222	2	208	2026-12-16 09:49:47.876072-04
223	1	209	2026-12-16 09:49:47.876072-04
224	2	209	2026-12-16 09:49:47.876072-04
225	1	210	2026-12-16 10:01:54.945936-04
226	2	210	2026-12-16 10:01:54.945936-04
227	1	211	2026-12-16 10:01:54.945936-04
228	2	211	2026-12-16 10:01:54.945936-04
229	1	212	2026-12-16 10:01:54.945936-04
230	2	212	2026-12-16 10:01:54.945936-04
231	1	213	2026-12-16 10:25:01.395346-04
232	2	213	2026-12-16 10:25:01.395346-04
233	1	214	2026-12-16 10:25:01.395346-04
234	2	214	2026-12-16 10:25:01.395346-04
235	1	215	2026-12-16 10:25:01.395346-04
236	2	215	2026-12-16 10:25:01.395346-04
237	1	216	2026-12-16 10:49:35.740602-04
238	2	216	2026-12-16 10:49:35.740602-04
239	1	217	2026-12-16 10:49:35.740602-04
240	2	217	2026-12-16 10:49:35.740602-04
241	1	218	2026-12-16 10:49:35.740602-04
242	2	218	2026-12-16 10:49:35.740602-04
243	1	219	2026-12-16 10:49:35.740602-04
244	2	219	2026-12-16 10:49:35.740602-04
245	1	220	2026-12-16 11:04:41.762923-04
246	2	220	2026-12-16 11:04:41.762923-04
247	1	221	2026-12-16 11:04:41.762923-04
248	2	221	2026-12-16 11:04:41.762923-04
249	1	222	2026-12-16 11:04:41.762923-04
250	2	222	2026-12-16 11:04:41.762923-04
251	1	223	2026-12-16 11:04:41.762923-04
252	2	223	2026-12-16 11:04:41.762923-04
253	1	224	2026-12-16 11:22:25.696679-04
254	2	224	2026-12-16 11:22:25.696679-04
255	1	225	2026-12-16 11:22:25.696679-04
256	2	225	2026-12-16 11:22:25.696679-04
257	1	226	2026-12-16 11:22:25.696679-04
258	2	226	2026-12-16 11:22:25.696679-04
259	1	227	2026-12-16 11:22:25.696679-04
260	2	227	2026-12-16 11:22:25.696679-04
261	1	228	2026-12-16 11:28:48.499684-04
262	2	228	2026-12-16 11:28:48.499684-04
263	1	229	2026-12-16 11:28:48.499684-04
264	2	229	2026-12-16 11:28:48.499684-04
265	1	230	2026-12-16 11:28:48.499684-04
266	2	230	2026-12-16 11:28:48.499684-04
267	1	231	2026-12-16 11:28:48.499684-04
268	2	231	2026-12-16 11:28:48.499684-04
269	1	232	2026-12-16 11:44:13.284012-04
270	2	232	2026-12-16 11:44:13.284012-04
271	1	233	2026-12-16 11:44:13.284012-04
272	2	233	2026-12-16 11:44:13.284012-04
273	1	234	2026-12-16 11:44:13.284012-04
274	2	234	2026-12-16 11:44:13.284012-04
275	1	235	2026-12-16 11:44:13.284012-04
276	2	235	2026-12-16 11:44:13.284012-04
277	1	236	2026-12-16 12:01:09.42718-04
278	2	236	2026-12-16 12:01:09.42718-04
279	1	237	2026-12-16 12:01:09.42718-04
280	2	237	2026-12-16 12:01:09.42718-04
281	1	238	2026-12-16 12:01:09.42718-04
282	2	238	2026-12-16 12:01:09.42718-04
283	1	239	2026-12-16 12:01:09.42718-04
284	2	239	2026-12-16 12:01:09.42718-04
285	1	240	2026-12-16 12:10:37.184868-04
286	2	240	2026-12-16 12:10:37.184868-04
287	1	241	2026-12-16 12:10:37.184868-04
288	2	241	2026-12-16 12:10:37.184868-04
289	1	242	2026-12-16 12:10:37.184868-04
290	2	242	2026-12-16 12:10:37.184868-04
291	1	243	2026-12-16 12:10:37.184868-04
292	2	243	2026-12-16 12:10:37.184868-04
293	1	244	2026-12-16 14:19:08.579069-04
294	2	244	2026-12-16 14:19:08.579069-04
295	1	245	2026-12-16 14:19:08.579069-04
296	2	245	2026-12-16 14:19:08.579069-04
297	1	246	2026-12-16 14:19:08.579069-04
298	2	246	2026-12-16 14:19:08.579069-04
299	1	247	2026-12-16 14:19:08.579069-04
300	2	247	2026-12-16 14:19:08.579069-04
301	1	249	2026-12-16 18:46:34.727862-04
302	1	248	2026-12-16 18:46:34.727862-04
303	2	250	2026-12-16 18:46:34.727862-04
304	1	250	2026-12-16 18:46:34.727862-04
305	2	248	2026-12-16 18:46:34.727862-04
306	2	249	2026-12-16 18:46:34.727862-04
307	1	251	2026-12-22 09:24:05.288741-04
308	1	252	2026-12-22 09:24:05.288741-04
309	1	253	2026-12-22 09:24:05.288741-04
310	1	254	2026-12-22 09:24:05.288741-04
311	1	255	2026-12-23 08:41:28.825403-04
312	1	256	2026-12-23 08:41:28.825403-04
313	1	257	2026-12-23 08:41:28.825403-04
314	1	258	2026-12-23 08:41:28.825403-04
315	1	259	2026-12-23 19:26:06.936531-04
316	2	259	2026-12-23 19:26:06.936531-04
317	3	259	2026-12-23 19:26:06.936531-04
318	1	260	2026-12-23 19:35:44.511267-04
319	2	260	2026-12-23 19:35:44.511267-04
320	1	261	2026-12-23 20:31:02.263869-04
321	2	261	2026-12-23 20:31:02.263869-04
322	3	261	2026-12-23 20:31:02.263869-04
323	1	262	2026-12-24 14:46:23.317234-04
324	2	262	2026-12-24 14:46:23.317234-04
325	1	263	2026-12-28 09:04:58.752767-04
326	2	264	2026-12-28 09:04:58.752767-04
327	2	263	2026-12-28 09:04:58.752767-04
328	1	264	2026-12-28 09:04:58.752767-04
\.


--
-- TOC entry 7674 (class 0 OID 63486)
-- Dependencies: 235
-- Data for Name: sesion_usuario; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.sesion_usuario (sesion_id, usuario_id, token_hash, dispositivo, fecha_expiracion, ultimo_uso, revocado_en, motivo_revocacion, created_at) FROM stdin;
1	1	b5e84e8f4d65e029815ecf8ce23254c17a3f36caa0df86604dcd102d6fa9fed3	PostmanRuntime/7.37.3	2026-12-15 17:23:21.9-04	\N	2026-12-15 09:23:55.26748-04	Nuevo inicio de sesión	2026-12-15 09:23:21.901375-04
3	2	7b179b8991722a4a9fa8d09f55932ad6752268c4816b1ef6b0276bdc6277b1f7	PostmanRuntime/7.37.3	2026-12-15 17:26:38.178-04	\N	2026-12-15 09:33:06.759365-04	Nuevo inicio de sesión	2026-12-15 09:26:38.17909-04
2	1	6318a8a21a35bbbd12f638d27ee4f339a558ca54104307a548bfb441fab0d80b	PostmanRuntime/7.37.3	2026-12-15 17:23:55.264-04	\N	2026-12-15 09:34:24.851035-04	Nuevo inicio de sesión	2026-12-15 09:23:55.26748-04
4	2	c266c7c4d5a798dae028b0bc40c0f308070d95ba689d0f717d878affa55213da	PostmanRuntime/7.37.3	2026-12-15 17:33:06.758-04	\N	2026-12-15 12:11:48.794857-04	Nuevo inicio de sesión	2026-12-15 09:33:06.759365-04
5	1	d3971e3d2a2cbf5c7b2eddccc63e7e198f8e873ec64dffca2eb2dfd884be8303	PostmanRuntime/7.37.3	2026-12-15 17:34:24.85-04	\N	2026-12-15 12:12:30.673064-04	Nuevo inicio de sesión	2026-12-15 09:34:24.851035-04
6	2	954e62159fe0470d1bf0c68a0330c8d34a3d3c242c7f204a8d4707d7435c38f0	PostmanRuntime/7.37.3	2026-12-15 20:11:48.794-04	\N	2026-12-15 12:21:16.810025-04	Nuevo inicio de sesión	2026-12-15 12:11:48.794857-04
7	1	86cfbf074f0e92c2c580d144c5bb5737e234384b4489ed0826aa0878893731d0	PostmanRuntime/7.37.3	2026-12-15 20:12:30.672-04	\N	2026-12-15 12:28:32.146733-04	Nuevo inicio de sesión	2026-12-15 12:12:30.673064-04
8	2	41374f677a3531244ec9b3dc8793a49f3d907a20439f93da7b3d16c37931010e	PostmanRuntime/7.37.3	2026-12-15 20:21:16.809-04	\N	2026-12-15 12:29:30.698388-04	Nuevo inicio de sesión	2026-12-15 12:21:16.810025-04
9	1	4b664215110992e943de09391e80d739d945582cc0e284058465dfe5a2352e21	PostmanRuntime/7.37.3	2026-12-15 20:28:32.146-04	\N	2026-12-15 15:55:37.270997-04	Nuevo inicio de sesión	2026-12-15 12:28:32.146733-04
11	1	0456a88b9121315a9602457893271448c9274f135c5c2f0c5b7a9f882931402d	PostmanRuntime/7.37.3	2026-12-15 23:55:37.27-04	\N	2026-12-15 16:09:47.341155-04	Nuevo inicio de sesión	2026-12-15 15:55:37.270997-04
10	2	49610571172dc4d98e1b1771114ce43239f948f7a81bfd5fc23480a3bf58ada5	PostmanRuntime/7.37.3	2026-12-15 20:29:30.697-04	\N	2026-12-15 16:40:06.615142-04	Nuevo inicio de sesión	2026-12-15 12:29:30.698388-04
13	2	d678c57edd9e3b259f5ecb70b3ea040ad15875945a55ef07c964e286e9ae3aea	PostmanRuntime/7.37.3	2026-12-16 00:40:06.614-04	\N	2026-12-15 17:07:35.957822-04	Nuevo inicio de sesión	2026-12-15 16:40:06.615142-04
14	2	e9ad6c91ee1c44540eb4fcbf1c21ed8b1954418f67171fdce303439d86edd08d	PostmanRuntime/7.37.3	2026-12-16 01:07:35.957-04	\N	2026-12-15 17:30:51.142994-04	Nuevo inicio de sesión	2026-12-15 17:07:35.957822-04
12	1	50e38b01204627941fb8103515a9f3f701aa2899736953956ce8500912f90d27	PostmanRuntime/7.37.3	2026-12-16 00:09:47.34-04	\N	2026-12-15 17:31:27.706192-04	Nuevo inicio de sesión	2026-12-15 16:09:47.341155-04
16	1	614f32bf9e920c753832999b8d3d010e816aab6e07d0c514223c918ed756e10d	PostmanRuntime/7.37.3	2026-12-16 01:31:27.705-04	\N	2026-12-16 07:11:04.918846-04	Nuevo inicio de sesión	2026-12-15 17:31:27.706192-04
17	1	81a18e3933f5c6041026b06a2854d1e8e6cab03bc50a2b325529fbe256972ad5	PostmanRuntime/7.37.3	2026-12-16 15:11:04.918-04	\N	2026-12-16 10:27:41.121491-04	Nuevo inicio de sesión	2026-12-16 07:11:04.918846-04
15	2	54945d8c12ffcc52c12bbe2f7aa38d193fcbe016d825238acb4a3f2cc73c40ce	PostmanRuntime/7.37.3	2026-12-16 01:30:51.142-04	\N	2026-12-16 10:56:53.984671-04	Nuevo inicio de sesión	2026-12-15 17:30:51.142994-04
19	2	61428f18d3f375467cea042eefabf395e962e937535951e51c8f252d5172dbf4	PostmanRuntime/7.37.3	2026-12-16 18:56:53.983-04	\N	\N	\N	2026-12-16 10:56:53.984671-04
18	1	a27e23820ff00737c34fba0afc304f54eb688b33e36882d3e2d4b1e10dd9eb20	PostmanRuntime/7.37.3	2026-12-16 18:27:41.12-04	\N	2026-12-16 18:36:29.458643-04	Nuevo inicio de sesión	2026-12-16 10:27:41.121491-04
20	1	7f69c69e5a3293bf54be43a95ba6d56f232c2300c335fb025f941ba66a4bb0d7	PostmanRuntime/7.37.3	2026-12-17 02:36:29.457-04	\N	2026-12-16 18:37:10.832757-04	Nuevo inicio de sesión	2026-12-16 18:36:29.458643-04
21	1	69bad87946249af77c80b7bda5d6bf45898d91e72d43a80c237dc06c94deb6ec	PostmanRuntime/7.37.3	2026-12-17 02:37:10.832-04	\N	2026-12-17 17:11:58.171913-04	Nuevo inicio de sesión	2026-12-16 18:37:10.832757-04
22	1	837f00972024f71d2014e8d58e56a398d5e9c1df19bb8047149357f6a42a748a	PostmanRuntime/7.37.3	2026-12-18 01:11:58.171-04	\N	2026-12-17 17:16:14.800846-04	Nuevo inicio de sesión	2026-12-17 17:11:58.171913-04
23	1	5617fa4e84804698737cc9dc17737d342d1ddf011c4186e4ad3b50ed4c25ef5f	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:16:14.8-04	\N	2026-12-17 17:23:39.146023-04	Nuevo inicio de sesión	2026-12-17 17:16:14.800846-04
24	1	5b2cb1fc19aa80a3238c9a7462a8b702f2b13e69555ddf968bc09f4714f1bbef	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:23:39.145-04	\N	2026-12-17 17:24:25.92137-04	Nuevo inicio de sesión	2026-12-17 17:23:39.146023-04
25	1	ef7c28a49f3273cffc2b28f3d36378782b60ec4f35b71dba6788197422bc5078	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:24:25.921-04	\N	2026-12-17 17:34:52.997827-04	Nuevo inicio de sesión	2026-12-17 17:24:25.92137-04
26	1	d14e1bfa4190134a3f668d6db24f66200a60664d022118e06e66c9925fdc22bb	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:34:52.997-04	\N	2026-12-17 17:51:23.991107-04	Nuevo inicio de sesión	2026-12-17 17:34:52.997827-04
27	1	98ac858befa876357f7998056831e5ade9ed3eb6323947ccaf038c95fe224ff1	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:51:23.99-04	\N	2026-12-17 17:53:49.71914-04	Nuevo inicio de sesión	2026-12-17 17:51:23.991107-04
28	1	ae41210e950de53b61713e8f36e8c15c094b8afc977a0647e6429e58a2d1002e	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:53:49.718-04	\N	2026-12-17 17:54:12.280529-04	Nuevo inicio de sesión	2026-12-17 17:53:49.71914-04
29	1	7805fda95e02b515f2598007f8011057352d7f15a5bb5f2c8b305c29eece8370	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:54:12.279-04	\N	2026-12-17 17:54:52.74403-04	Nuevo inicio de sesión	2026-12-17 17:54:12.280529-04
30	1	b243a34d9d640c3b5e7368bfd0c5252fc9bc2e7dc555437958cfe10253d52752	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:54:52.743-04	\N	2026-12-17 17:56:03.345772-04	Nuevo inicio de sesión	2026-12-17 17:54:52.74403-04
31	1	bec7ac61bc930fd406f315eba534b0452443e0c0d60a6eeb019c994ba41331b5	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-18 01:56:03.345-04	\N	2026-12-18 15:32:37.881537-04	Nuevo inicio de sesión	2026-12-17 17:56:03.345772-04
32	1	8e8c71a305429a1ade126138018a3347cfaade75678fa8fb448525f32bc2167e	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-18 23:32:37.881-04	\N	2026-12-19 08:35:12.865668-04	Nuevo inicio de sesión	2026-12-18 15:32:37.881537-04
33	1	a34f811d238fadfe82b1305be6f338b1431087e0eb4e18deaa83adbb69c6d202	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-19 16:35:12.865-04	\N	2026-12-19 08:35:37.377017-04	Nuevo inicio de sesión	2026-12-19 08:35:12.865668-04
34	1	dfb4398d6fc6e585b70db63d0d21523e3d02bb9839fc8a824bb871f677028cbc	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-19 16:35:37.376-04	\N	2026-12-19 08:37:39.290582-04	Nuevo inicio de sesión	2026-12-19 08:35:37.377017-04
35	1	f6adcce80b42f7ad1099175ea2d36062c52d9d93807677aee202662b7a1e4279	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-19 16:37:39.289-04	\N	2026-12-19 08:38:22.740936-04	Nuevo inicio de sesión	2026-12-19 08:37:39.290582-04
36	1	885bc125baddd5f997ce3dbff620201c06d20a9ce7b830241bd2d4e0fb9f1763	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-19 16:38:22.74-04	\N	2026-12-19 08:38:56.114846-04	Nuevo inicio de sesión	2026-12-19 08:38:22.740936-04
37	1	20ed3e5433b26b911e3e5c7638227f71e437b15c3d1da5b614c34a1790b2398c	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-19 16:38:56.113-04	\N	2026-12-19 08:44:58.29224-04	Nuevo inicio de sesión	2026-12-19 08:38:56.114846-04
38	1	9cb5378f36bd2776c24d10051eb8129b013dfc8d6791eb5c8150ed619251db2c	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-19 16:44:58.291-04	\N	2026-12-19 19:24:57.710947-04	Nuevo inicio de sesión	2026-12-19 08:44:58.29224-04
39	1	308f8e0d914d67c646b3b7680d94fa8a191007251b1515b078407df0e2fd66cf	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-20 03:24:57.71-04	\N	2026-12-20 13:32:58.299198-04	Nuevo inicio de sesión	2026-12-19 19:24:57.710947-04
40	1	64da2b5d668657f5151f0d3777970ab66c1eb63e63483ba5e9a27d996fb633eb	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-20 21:32:58.298-04	\N	2026-12-21 08:01:46.947425-04	Nuevo inicio de sesión	2026-12-20 13:32:58.299198-04
41	1	defeadeba8da7d24b17a1374369a96ee4ee582352fccdfba8cb768d1229c4004	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-21 16:01:46.946-04	\N	2026-12-21 13:52:19.526865-04	Nuevo inicio de sesión	2026-12-21 08:01:46.947425-04
42	1	941f756add5c01abd209554b62ce1740f62e75ff0d296c5e650d436efe89182c	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-21 21:52:19.526-04	\N	2026-12-21 17:05:51.923601-04	Nuevo inicio de sesión	2026-12-21 13:52:19.526865-04
43	1	effc257d0a574ba358c636196221a807b0d6d783a2bd6943335955b4a1b58714	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-22 01:05:51.922-04	\N	2026-12-22 06:53:57.749784-04	Nuevo inicio de sesión	2026-12-21 17:05:51.923601-04
44	1	9c331ef055c9474c99c60dc8484779a0e6aaaaca535767e31344d396ec54d3ba	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-22 14:53:57.749-04	\N	2026-12-22 08:32:17.64086-04	Nuevo inicio de sesión	2026-12-22 06:53:57.749784-04
45	1	765965987e98b62145ea675e6378c6045bc68f3e769853ecc1474e416fc40616	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-22 16:32:17.631-04	\N	2026-12-22 11:22:26.046039-04	Nuevo inicio de sesión	2026-12-22 08:32:17.64086-04
46	1	66a3cc9fade8deacd99d4540a100b8ff57b9f562dc31177ad77e737ddbbaf6de	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-22 19:22:26.041-04	\N	2026-12-23 08:05:59.551884-04	Nuevo inicio de sesión	2026-12-22 11:22:26.046039-04
47	1	80437ace3e26072b40d570dd85a2ef28cfc1cf96ac8f06fb9ee5928be753cc0b	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-23 16:05:59.551-04	\N	2026-12-23 14:19:55.353737-04	Nuevo inicio de sesión	2026-12-23 08:05:59.551884-04
48	1	5e7b23a67ddb407076daa76eefcfa6383978c16bbd7791461b429af59534f338	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-23 22:19:55.353-04	\N	2026-12-23 19:17:11.931533-04	Nuevo inicio de sesión	2026-12-23 14:19:55.353737-04
49	1	afc5e4695c892b79a38a48e4d6a7c61efb57496490139e4d746b4e9805dd619d	PostmanRuntime/7.37.3	2026-12-24 03:17:11.93-04	\N	2026-12-23 19:30:11.578284-04	Nuevo inicio de sesión	2026-12-23 19:17:11.931533-04
50	1	724ee2d8712609f9b3c3bff05b51c123422538cb7bfe90c8f956c3af15d73eb2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-24 03:30:11.577-04	\N	2026-12-23 19:32:43.724366-04	Nuevo inicio de sesión	2026-12-23 19:30:11.578284-04
51	1	ed76c92f5e3425092f38943a55fe5c1408c42d6d0428e6003658958573616c6b	PostmanRuntime/7.37.3	2026-12-24 03:32:43.723-04	\N	2026-12-24 08:27:22.505022-04	Nuevo inicio de sesión	2026-12-23 19:32:43.724366-04
52	1	e616c0fd090f699eb40618d6a993f5de98d2c1a4d00a200f8291fd5b7849d81d	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-24 16:27:22.501-04	\N	2026-12-24 14:51:44.051908-04	Nuevo inicio de sesión	2026-12-24 08:27:22.505022-04
53	1	6ad65f23c0287d3891cda25fafe3a71e69f5b555b29b5274ef09750346367e6a	PostmanRuntime/7.37.3	2026-12-24 22:51:44.051-04	\N	2026-12-24 18:11:08.387544-04	Nuevo inicio de sesión	2026-12-24 14:51:44.051908-04
54	1	a56293d61b615f7db5be0df45fe18c0c78dc71a4e1eaa14dbfa1f95b288a14f8	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-25 02:11:08.385-04	\N	2026-12-25 09:07:05.427146-04	Nuevo inicio de sesión	2026-12-24 18:11:08.387544-04
55	1	b8908a4b81caa89ca9f53dad57279d5d0ccae90540872654f0a0d01e551c2ae0	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-25 17:07:05.426-04	\N	2026-12-25 12:02:22.152077-04	Nuevo inicio de sesión	2026-12-25 09:07:05.427146-04
56	1	62033760ada51ebda9c1eca5cd511d522efa570bbf9ae4a4a7b514053a8e8bdd	PostmanRuntime/7.37.3	2026-12-25 20:02:22.151-04	\N	2026-12-25 12:26:50.495655-04	Nuevo inicio de sesión	2026-12-25 12:02:22.152077-04
57	1	dfc59527e53c4664670936dc7ac0ede6b1cbafda3bd0f97c282ea342ef26a65e	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-25 20:26:50.494-04	\N	2026-12-26 09:25:21.667525-04	Nuevo inicio de sesión	2026-12-25 12:26:50.495655-04
58	1	25e43691ed2b853729ad4d6e06fd4678af1bfd815d90cef1694d5ee97f3d6b38	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-26 17:25:21.666-04	\N	2026-12-28 08:28:21.495356-04	Nuevo inicio de sesión	2026-12-26 09:25:21.667525-04
59	1	f611cfbdfac94c2caf173ee31b4a8331cbd55b448d1258d1df549da32e188bb4	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-28 16:28:21.494-04	\N	2026-12-28 09:01:23.044334-04	Nuevo inicio de sesión	2026-12-28 08:28:21.495356-04
60	1	41f6524f6d0e6941bae5776142dc5bfe22a0d327cbb14ab674ec9fd47df563a9	PostmanRuntime/7.37.3	2026-12-28 17:01:23.043-04	\N	2026-12-28 09:19:19.846278-04	Nuevo inicio de sesión	2026-12-28 09:01:23.044334-04
61	1	88172080e7db16e91682eb9fce1bbeb459340c567b8260068e17591bb56c6363	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-28 17:19:19.846-04	\N	2026-12-28 10:14:49.057368-04	Nuevo inicio de sesión	2026-12-28 09:19:19.846278-04
62	1	b1e6b2fe6942e80ebfc840cc47eb680235ce569a8f9851fce3089e7b2aaa3bee	PostmanRuntime/7.37.3	2026-12-28 18:14:49.057-04	\N	2026-12-28 10:23:34.727713-04	Nuevo inicio de sesión	2026-12-28 10:14:49.057368-04
63	1	c89a0d24640e5ea3a6d4a2261d5432bcce94b03ca3f673788ca0a9b96a68293e	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-28 18:23:34.727-04	\N	2026-12-28 16:48:22.288397-04	Nuevo inicio de sesión	2026-12-28 10:23:34.727713-04
64	1	77b9c7be81e35d16341e977bcbe9a597b876bfd2bbb9de3ee2b2edc8ce2facc0	PostmanRuntime/7.37.3	2026-12-29 00:48:22.287-04	\N	2026-12-28 17:05:48.51042-04	Nuevo inicio de sesión	2026-12-28 16:48:22.288397-04
65	1	2d2cbb91e4f4173fd1e1c79a19b338477e393d1fb76653be3d996edcdc0dd3cd	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-29 01:05:48.509-04	\N	2026-12-28 19:48:04.608372-04	Nuevo inicio de sesión	2026-12-28 17:05:48.51042-04
66	1	b1acd3179be8234bf0250047b92c77236b2b94515875df8c52a0b518d2a40a27	PostmanRuntime/7.37.3	2026-12-29 03:48:04.607-04	\N	2026-12-28 20:06:00.898824-04	Nuevo inicio de sesión	2026-12-28 19:48:04.608372-04
67	1	ec07004422a8369534fbb4d598ec079c0dd01fb36570049115717ba857aa6d1e	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-29 04:06:00.897-04	\N	2026-12-29 10:29:30.414208-04	Nuevo inicio de sesión	2026-12-28 20:06:00.898824-04
68	1	a28b2c49446093fbd1e563cb73aecc9e9dc092082bf211fd9b94e8eea296f1cb	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-29 18:29:30.413-04	\N	2026-12-29 14:37:03.76883-04	Nuevo inicio de sesión	2026-12-29 10:29:30.414208-04
69	1	fa120084ea65de801391940a41698fcec0da9217ae53e94bafd3bb27cb2bb3d3	PostmanRuntime/7.37.3	2026-12-29 22:37:03.768-04	\N	2026-12-29 14:42:17.502486-04	Nuevo inicio de sesión	2026-12-29 14:37:03.76883-04
70	1	b2e69a713bc7341698118005bc56603c998e87cc1ee4844e891860ecbeb2a91b	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-29 22:42:17.501-04	\N	2026-12-29 16:58:02.712572-04	Nuevo inicio de sesión	2026-12-29 14:42:17.502486-04
71	1	490a760e6112489f2910677a126cabcc3805c6755ee432adf85b5b2679607ae6	PostmanRuntime/7.37.3	2026-12-30 00:58:02.712-04	\N	2026-12-29 17:04:06.16361-04	Nuevo inicio de sesión	2026-12-29 16:58:02.712572-04
72	1	93ac61b01cdd0860e77674bedf65a4d640f9791bda8be011703ec584a7540e22	Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Mobile Safari/537.36	2026-12-30 01:04:06.162-04	\N	2026-12-30 09:08:09.998372-04	Nuevo inicio de sesión	2026-12-29 17:04:06.16361-04
73	1	953800bc229d713f52933775ec650b2e9866c6f54b2a991df3e81e13bf48a49c	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	2026-12-30 17:08:09.997-04	\N	\N	\N	2026-12-30 09:08:09.998372-04
\.


--
-- TOC entry 7672 (class 0 OID 63459)
-- Dependencies: 233
-- Data for Name: usuario; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.usuario (usuario_id, persona_id, username, password, activo, ultimo_acceso, created_at, updated_at) FROM stdin;
1	3	bruno	$2b$12$HWOgyA8QhvIH2cJbmpEDe.AuTnotf0A1mIyo2n3IPfuixp8gz.Rim	t	\N	2026-12-15 08:48:31.518263-04	2026-12-15 08:48:31.518263-04
2	4	carlos.perez	$2b$12$JvF4luYWWV.qILPrT7ZZleA3bDiSw5RC6pXyzvaGQn.JLggJCImTW	t	\N	2026-12-15 09:25:34.161513-04	2026-12-15 16:21:40.25531-04
\.


--
-- TOC entry 7678 (class 0 OID 63522)
-- Dependencies: 239
-- Data for Name: usuario_rol; Type: TABLE DATA; Schema: comun; Owner: postgres
--

COPY comun.usuario_rol (usuario_rol_id, usuario_id, rol_id, asignado_en) FROM stdin;
1	1	1	2026-12-15 08:48:31.518263-04
2	2	2	2026-12-15 09:25:34.161513-04
\.


--
-- TOC entry 7827 (class 0 OID 65773)
-- Dependencies: 388
-- Data for Name: apertura_caja; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.apertura_caja (apertura_id, caja_id, usuario_id, usuario_entrega_id, apertura_anterior_id, fecha_apertura, fecha_cierre, monto_inicial, monto_esperado, monto_contado, diferencia, monto_inicial_qr, monto_esperado_qr, monto_contado_qr, diferencia_qr, observaciones, estado, created_at, updated_at, cuenta_bancaria_qr_id) FROM stdin;
1	2	1	\N	\N	2026-12-24 14:53:48.127617-04	2026-12-30 09:20:40.926387-04	150.00	250.00	250.00	0.00	250.00	350.00	250.00	-100.00	Apertura inicial de caja - turno de recepción	CERRADA	2026-12-24 14:53:48.127617-04	2026-12-30 09:20:40.926387-04	2
2	2	1	\N	1	2026-12-30 09:21:26.564233-04	\N	100.00	\N	\N	\N	100.00	\N	\N	\N	las quiero conmigo	ABIERTA	2026-12-30 09:21:26.564233-04	2026-12-30 09:21:26.564233-04	2
\.


--
-- TOC entry 7819 (class 0 OID 65661)
-- Dependencies: 380
-- Data for Name: apertura_contable; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.apertura_contable (apertura_contable_id, periodo_id, asiento_id, fecha_apertura, tipo_apertura, descripcion, usuario_id, created_at) FROM stdin;
\.


--
-- TOC entry 7815 (class 0 OID 65575)
-- Dependencies: 376
-- Data for Name: asiento_contable; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.asiento_contable (asiento_id, periodo_id, regla_id, regla_version, numero_asiento, fecha_contable, tipo_asiento, descripcion, estado, usuario_id, fecha_contabilizacion, asiento_referencia_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7817 (class 0 OID 65623)
-- Dependencies: 378
-- Data for Name: asiento_detalle; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.asiento_detalle (asiento_detalle_id, asiento_id, cuenta_id, centro_costo_id, numero_linea, descripcion, debe, haber, created_at) FROM stdin;
\.


--
-- TOC entry 7845 (class 0 OID 66103)
-- Dependencies: 406
-- Data for Name: auditoria_contable; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.auditoria_contable (auditoria_id, usuario_id, tabla_afectada, registro_id, accion, datos_anteriores, datos_nuevos, motivo, fecha_accion, ip_origen, identificador_operacion) FROM stdin;
\.


--
-- TOC entry 7823 (class 0 OID 65719)
-- Dependencies: 384
-- Data for Name: caja; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.caja (caja_id, cuenta_tesoreria_id, nombre, ubicacion, fondo_referencia, activo, created_at, updated_at) FROM stdin;
2	3	Caja principal	Recepción	0.00	t	2026-12-24 12:47:03.819977-04	2026-12-24 12:47:03.819977-04
\.


--
-- TOC entry 7835 (class 0 OID 65937)
-- Dependencies: 396
-- Data for Name: categoria_gasto; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.categoria_gasto (categoria_gasto_id, codigo, nombre, cuenta_contable_id, descripcion, activo) FROM stdin;
1	OTROS	Otros gastos	49	Otros gastos operativos	t
2	DEPRECIACION	Depreciación	50	Depreciación del período	t
3	SUMINISTROS	Suministros	51	Suministros consumidos	t
4	MANTENIMIENTO	Mantenimiento	52	Mantenimiento y reparaciones	t
5	LIMPIEZA	Limpieza y lavandería	53	Limpieza y lavandería	t
6	INTERNET	Internet y telefonía	54	Conectividad y comunicaciones	t
7	SERVICIOS_BASICOS	Servicios básicos	55	Agua, electricidad y gas	t
8	PERSONAL	Personal	56	Sueldos y salarios	t
\.


--
-- TOC entry 7833 (class 0 OID 65915)
-- Dependencies: 394
-- Data for Name: categoria_ingreso; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.categoria_ingreso (categoria_ingreso_id, codigo, nombre, cuenta_contable_id, descripcion, activo) FROM stdin;
1	OTROS	Otros ingresos	45	Otros ingresos operativos autorizados	t
2	SERVICIOS	Servicios adicionales	46	Servicios adicionales efectivamente prestados	t
3	PRODUCTOS	Venta de productos	47	Productos entregados al huésped	t
4	HOSPEDAJE	Hospedaje	48	Alojamiento efectivamente prestado	t
\.


--
-- TOC entry 7809 (class 0 OID 65489)
-- Dependencies: 370
-- Data for Name: centro_costo; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.centro_costo (centro_costo_id, centro_padre_id, codigo, nombre, descripcion, activo, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7841 (class 0 OID 66038)
-- Dependencies: 402
-- Data for Name: conciliacion_bancaria; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.conciliacion_bancaria (conciliacion_id, cuenta_bancaria_id, periodo_id, fecha_inicio, fecha_fin, saldo_inicial_extracto, saldo_final_extracto, saldo_sistema, diferencia, estado, usuario_id, fecha_cierre, created_at) FROM stdin;
\.


--
-- TOC entry 7843 (class 0 OID 66076)
-- Dependencies: 404
-- Data for Name: conciliacion_detalle; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.conciliacion_detalle (conciliacion_detalle_id, conciliacion_id, movimiento_id, fecha_extracto, descripcion_extracto, importe_extracto, referencia_extracto, estado, observacion, created_at) FROM stdin;
\.


--
-- TOC entry 7925 (class 0 OID 83953)
-- Dependencies: 487
-- Data for Name: configuracion_caja; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.configuracion_caja (configuracion_caja_id, cuenta_bancaria_qr_id, activo, creado_por_usuario_id, actualizado_por_usuario_id, created_at, updated_at) FROM stdin;
1	2	t	1	1	2026-12-29 17:46:07.071408	2026-12-29 17:46:07.071408
\.


--
-- TOC entry 7825 (class 0 OID 65745)
-- Dependencies: 386
-- Data for Name: cuenta_bancaria; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.cuenta_bancaria (cuenta_bancaria_id, cuenta_tesoreria_id, banco, numero_cuenta, titular, tipo_cuenta, moneda, activo, created_at, updated_at) FROM stdin;
2	5	Banco Unión	1000000654865	Fernando Gasparin	CORRIENTE	BOB	t	2026-12-24 15:19:34.444304-04	2026-12-24 15:19:34.444304-04
\.


--
-- TOC entry 7821 (class 0 OID 65695)
-- Dependencies: 382
-- Data for Name: cuenta_tesoreria; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.cuenta_tesoreria (cuenta_tesoreria_id, cuenta_contable_id, nombre, tipo, moneda, activo, created_at, updated_at) FROM stdin;
3	38	Caja principal	CAJA	BOB	t	2026-12-24 12:47:03.819977-04	2026-12-24 12:47:03.819977-04
5	37	Banco Unión - Cuenta corriente	BANCO	BOB	t	2026-12-24 15:19:34.444304-04	2026-12-24 15:19:34.444304-04
\.


--
-- TOC entry 7837 (class 0 OID 65959)
-- Dependencies: 398
-- Data for Name: gasto; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.gasto (gasto_id, proveedor_id, categoria_gasto_id, fecha_gasto, descripcion, importe, centro_costo_id, asiento_id, estado, usuario_id, created_at) FROM stdin;
\.


--
-- TOC entry 7839 (class 0 OID 66004)
-- Dependencies: 400
-- Data for Name: gasto_pago; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.gasto_pago (gasto_pago_id, gasto_id, movimiento_id, importe, fecha_pago, estado, usuario_id) FROM stdin;
\.


--
-- TOC entry 7831 (class 0 OID 65867)
-- Dependencies: 392
-- Data for Name: movimiento_tesoreria; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.movimiento_tesoreria (movimiento_id, cuenta_tesoreria_id, metodo_pago_id, apertura_id, transferencia_id, tipo_movimiento, importe, fecha_movimiento, referencia, descripcion, estado, usuario_id, created_at, updated_at, pago_id) FROM stdin;
1	3	1	1	\N	INGRESO	100.00	2026-12-24 15:56:28.167383-04	\N	ANTICIPO DE RESERVA 5 - PAGO 1	CONFIRMADO	1	2026-12-24 15:56:28.167383-04	2026-12-24 15:56:28.167383-04	2
2	5	2	1	\N	INGRESO	100.00	2026-12-24 15:59:52.043348-04	QR-PRUEBA-002	ANTICIPO DE RESERVA 4 - PAGO 1	CONFIRMADO	1	2026-12-24 15:59:52.043348-04	2026-12-24 15:59:52.043348-04	3
\.


--
-- TOC entry 7807 (class 0 OID 65459)
-- Dependencies: 368
-- Data for Name: periodo_contable; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.periodo_contable (periodo_id, nombre, anio, mes, fecha_inicio, fecha_fin, estado, fecha_cierre, usuario_cierre_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7805 (class 0 OID 65425)
-- Dependencies: 366
-- Data for Name: plan_cuenta; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.plan_cuenta (cuenta_id, cuenta_padre_id, codigo, nombre, tipo_cuenta, naturaleza, nivel, acepta_movimientos, requiere_centro_costo, descripcion, activo, created_at, updated_at) FROM stdin;
1	\N	1	ACTIVO	ACTIVO	DEUDORA	1	f	f	Bienes y derechos del hotel	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
2	\N	2	PASIVO	PASIVO	ACREEDORA	1	f	f	Obligaciones del hotel	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
3	\N	3	PATRIMONIO	PATRIMONIO	ACREEDORA	1	f	f	Patrimonio del establecimiento	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
4	\N	4	INGRESOS	INGRESO	ACREEDORA	1	f	f	Ingresos generados por operaciones	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
5	\N	5	GASTOS	GASTO	DEUDORA	1	f	f	Gastos y costos del establecimiento	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
6	1	1.2	ACTIVO NO CORRIENTE	ACTIVO	DEUDORA	2	f	f	Bienes de uso y activos de largo plazo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
7	1	1.1	ACTIVO CORRIENTE	ACTIVO	DEUDORA	2	f	f	Disponibilidades y derechos de corto plazo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
8	2	2.1	PASIVO CORRIENTE	PASIVO	ACREEDORA	2	f	f	Obligaciones de corto plazo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
9	3	3.1	CAPITAL Y RESULTADOS	PATRIMONIO	ACREEDORA	2	f	f	Aportes y resultados acumulados	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
10	4	4.1	INGRESOS OPERATIVOS	INGRESO	ACREEDORA	2	f	f	Ingresos de la actividad hotelera	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
11	5	5.1	GASTOS OPERATIVOS	GASTO	DEUDORA	2	f	f	Gastos necesarios para operar el hotel	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
12	6	1.2.01	BIENES DE USO	ACTIVO	DEUDORA	3	f	f	Muebles, equipos e instalaciones	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
13	7	1.1.03	INVENTARIOS	ACTIVO	DEUDORA	3	f	f	Existencias de productos e insumos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
14	7	1.1.02	CUENTAS POR COBRAR	ACTIVO	DEUDORA	3	f	f	Saldos pendientes de huéspedes y terceros	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
15	7	1.1.01	DISPONIBILIDADES	ACTIVO	DEUDORA	3	f	f	Caja y bancos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
16	8	2.1.03	OBLIGACIONES TRIBUTARIAS	PASIVO	ACREEDORA	3	f	f	Impuestos por pagar, según corresponda	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
17	8	2.1.02	OBLIGACIONES CON HUÉSPEDES	PASIVO	ACREEDORA	3	f	f	Anticipos y saldos a favor de huéspedes	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
18	8	2.1.01	OBLIGACIONES COMERCIALES	PASIVO	ACREEDORA	3	f	f	Deudas con proveedores	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
19	9	3.1.02	RESULTADOS ACUMULADOS	PATRIMONIO	ACREEDORA	3	f	f	Resultados de gestiones anteriores	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
20	9	3.1.01	CAPITAL	PATRIMONIO	ACREEDORA	3	f	f	Aportes del propietario	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
21	10	4.1.04	OTROS INGRESOS OPERATIVOS	INGRESO	ACREEDORA	3	f	f	Otros ingresos operativos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
22	10	4.1.03	INGRESOS POR SERVICIOS ADICIONALES	INGRESO	ACREEDORA	3	f	f	Servicios adicionales prestados	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
23	10	4.1.02	INGRESOS POR PRODUCTOS	INGRESO	ACREEDORA	3	f	f	Venta de productos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
24	10	4.1.01	INGRESOS POR HOSPEDAJE	INGRESO	ACREEDORA	3	f	f	Servicios de alojamiento prestados	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
25	11	5.1.07	OTROS GASTOS OPERATIVOS	GASTO	DEUDORA	3	f	f	Otros gastos de operación	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
26	11	5.1.06	DEPRECIACIÓN	GASTO	DEUDORA	3	f	f	Depreciación de bienes de uso	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
27	11	5.1.05	SUMINISTROS Y CONSUMIBLES	GASTO	DEUDORA	3	f	f	Materiales consumidos en la operación	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
28	11	5.1.04	MANTENIMIENTO Y REPARACIONES	GASTO	DEUDORA	3	f	f	Mantenimiento de instalaciones y equipos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
29	11	5.1.03	LIMPIEZA Y LAVANDERÍA	GASTO	DEUDORA	3	f	f	Limpieza, lavandería e higiene	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
30	11	5.1.02	SERVICIOS BÁSICOS	GASTO	DEUDORA	3	f	f	Agua, electricidad, gas e internet	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
31	11	5.1.01	GASTOS DE PERSONAL	GASTO	DEUDORA	3	f	f	Sueldos, cargas y beneficios	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
32	12	1.2.01.03	DEPRECIACIÓN ACUMULADA	ACTIVO	ACREEDORA	4	t	f	Cuenta correctora del activo fijo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
33	12	1.2.01.02	EQUIPOS	ACTIVO	DEUDORA	4	t	f	Equipos del establecimiento	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
34	12	1.2.01.01	MUEBLES Y ENSERES	ACTIVO	DEUDORA	4	t	f	Muebles y enseres	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
35	13	1.1.03.01	INVENTARIO DE PRODUCTOS	ACTIVO	DEUDORA	4	t	f	Productos destinados a la venta o consumo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
36	14	1.1.02.01	CUENTAS POR COBRAR A HUÉSPEDES	ACTIVO	DEUDORA	4	t	f	Cargos prestados pendientes de cobro	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
37	15	1.1.01.02	BANCOS	ACTIVO	DEUDORA	4	t	f	Saldos en cuentas bancarias	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
38	15	1.1.01.01	CAJA GENERAL	ACTIVO	DEUDORA	4	t	f	Efectivo físico en caja	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
39	16	2.1.03.01	IMPUESTOS POR PAGAR	PASIVO	ACREEDORA	4	t	f	Obligaciones tributarias configurables	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
40	17	2.1.02.02	DEVOLUCIONES A HUÉSPEDES POR PAGAR	PASIVO	ACREEDORA	4	t	f	Devoluciones aprobadas pendientes de pago	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
41	17	2.1.02.01	ANTICIPOS DE HUÉSPEDES	PASIVO	ACREEDORA	4	t	f	Importes recibidos antes de prestar el servicio	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
42	18	2.1.01.01	PROVEEDORES POR PAGAR	PASIVO	ACREEDORA	4	t	f	Obligaciones con proveedores	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
43	19	3.1.02.01	RESULTADOS DE GESTIONES ANTERIORES	PATRIMONIO	ACREEDORA	4	t	f	Resultados acumulados	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
44	20	3.1.01.01	CAPITAL DEL PROPIETARIO	PATRIMONIO	ACREEDORA	4	t	f	Capital aportado	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
45	21	4.1.04.01	OTROS INGRESOS	INGRESO	ACREEDORA	4	t	f	Otros ingresos operativos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
46	22	4.1.03.01	SERVICIOS ADICIONALES	INGRESO	ACREEDORA	4	t	f	Ingresos por servicios adicionales	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
47	23	4.1.02.01	VENTA DE PRODUCTOS	INGRESO	ACREEDORA	4	t	f	Ingresos por venta de productos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
48	24	4.1.01.01	HOSPEDAJE	INGRESO	ACREEDORA	4	t	f	Ingresos por alojamiento	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
49	25	5.1.07.01	OTROS GASTOS	GASTO	DEUDORA	4	t	f	Otros gastos operativos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
50	26	5.1.06.01	DEPRECIACIÓN DEL PERÍODO	GASTO	DEUDORA	4	t	f	Depreciación del período	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
51	27	5.1.05.01	SUMINISTROS CONSUMIDOS	GASTO	DEUDORA	4	t	f	Insumos consumidos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
52	28	5.1.04.01	MANTENIMIENTO Y REPARACIONES	GASTO	DEUDORA	4	t	f	Reparaciones y mantenimiento	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
53	29	5.1.03.01	LIMPIEZA Y LAVANDERÍA	GASTO	DEUDORA	4	t	f	Servicios y materiales de limpieza	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
54	30	5.1.02.02	INTERNET Y TELEFONÍA	GASTO	DEUDORA	4	t	f	Conectividad y comunicaciones	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
55	30	5.1.02.01	AGUA, ELECTRICIDAD Y GAS	GASTO	DEUDORA	4	t	f	Servicios básicos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
56	31	5.1.01.01	SUELDOS Y SALARIOS	GASTO	DEUDORA	4	t	f	Remuneraciones del personal	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
\.


--
-- TOC entry 7811 (class 0 OID 65515)
-- Dependencies: 372
-- Data for Name: regla_contable; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.regla_contable (regla_id, codigo_evento, nombre, descripcion, tipo_operacion, version, activo, created_at, updated_at) FROM stdin;
1	RECONOCER_HOSPEDAJE	Reconocimiento de hospedaje	Reconoce el ingreso cuando el servicio de hospedaje fue prestado.	INGRESO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
2	RECONOCER_PRODUCTO	Reconocimiento de venta de producto	Reconoce la venta cuando el producto fue entregado.	INGRESO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
3	RECONOCER_SERVICIO	Reconocimiento de servicio adicional	Reconoce el ingreso cuando el servicio adicional fue prestado.	INGRESO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
4	COBRO_CUENTA_CAJA	Cobro de cuenta por caja	Cobro de saldo previamente reconocido, recibido en efectivo.	TESORERIA	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
5	COBRO_CUENTA_BANCO	Cobro de cuenta por banco	Cobro de saldo previamente reconocido, recibido en banco/QR/tarjeta.	TESORERIA	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
6	RECIBIR_ANTICIPO_CAJA	Recepción de anticipo por caja	Recibe dinero antes de prestar el servicio; genera obligación con el huésped.	ANTICIPO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
7	RECIBIR_ANTICIPO_BANCO	Recepción de anticipo por banco	Recibe dinero por banco antes de prestar el servicio.	ANTICIPO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
8	GASTO_PERSONAL_CREDITO	Reconocimiento de gasto de personal	Reconoce gasto de personal devengado pendiente de pago.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
9	GASTO_SERVICIOS_BASICOS_CREDITO	Reconocimiento de servicios básicos	Reconoce servicios básicos devengados pendientes de pago.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
10	GASTO_INTERNET_CREDITO	Reconocimiento de internet y telefonía	Reconoce conectividad devengada pendiente de pago.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
11	GASTO_LIMPIEZA_CREDITO	Reconocimiento de limpieza y lavandería	Reconoce limpieza y lavandería devengadas pendientes de pago.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
12	GASTO_MANTENIMIENTO_CREDITO	Reconocimiento de mantenimiento	Reconoce mantenimiento devengado pendiente de pago.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
13	GASTO_SUMINISTROS_CREDITO	Reconocimiento de suministros consumidos	Reconoce suministros consumidos pendientes de pago.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
14	GASTO_DEPRECIACION	Reconocimiento de depreciación	Reconoce depreciación del período.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
15	GASTO_OTROS_CREDITO	Reconocimiento de otros gastos	Reconoce otros gastos operativos devengados pendientes de pago.	GASTO	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
16	PAGO_PROVEEDOR_CAJA	Pago a proveedor por caja	Cancela una obligación con proveedor usando efectivo.	TESORERIA	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
17	PAGO_PROVEEDOR_BANCO	Pago a proveedor por banco	Cancela una obligación con proveedor mediante banco.	TESORERIA	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
18	COMPRA_INVENTARIO_CREDITO	Compra de inventario a crédito	Registra inventario adquirido y obligación con proveedor.	COMPRA	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
19	TRANSFERENCIA_CAJA_BANCO	Transferencia caja a banco	Traslado interno de fondos; no constituye ingreso ni gasto.	TRANSFERENCIA	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
20	TRANSFERENCIA_BANCO_CAJA	Transferencia banco a caja	Traslado interno de fondos; no constituye ingreso ni gasto.	TRANSFERENCIA	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
21	DEVOLVER_ANTICIPO_CAJA	Devolución de anticipo por caja	Devuelve al huésped un anticipo aún no reconocido como ingreso.	DEVOLUCION	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
22	DEVOLVER_ANTICIPO_BANCO	Devolución de anticipo por banco	Devuelve por banco un anticipo aún no reconocido como ingreso.	DEVOLUCION	1	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
\.


--
-- TOC entry 7813 (class 0 OID 65539)
-- Dependencies: 374
-- Data for Name: regla_contable_detalle; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.regla_contable_detalle (regla_detalle_id, regla_id, cuenta_id, lado, orden, base_calculo, porcentaje, condicion, descripcion, activo, created_at, updated_at) FROM stdin;
1	1	36	DEBE	1	IMPORTE_TOTAL	\N	\N	Cuenta por cobrar al huésped	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
2	1	48	HABER	2	IMPORTE_TOTAL	\N	\N	Ingreso por hospedaje prestado	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
3	2	36	DEBE	1	IMPORTE_TOTAL	\N	\N	Cuenta por cobrar al huésped	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
4	2	47	HABER	2	IMPORTE_TOTAL	\N	\N	Ingreso por producto entregado	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
5	3	36	DEBE	1	IMPORTE_TOTAL	\N	\N	Cuenta por cobrar al huésped	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
6	3	46	HABER	2	IMPORTE_TOTAL	\N	\N	Ingreso por servicio prestado	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
7	4	38	DEBE	1	IMPORTE_TOTAL	\N	{"tesoreria": "CAJA"}	Entrada de efectivo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
8	4	36	HABER	2	IMPORTE_TOTAL	\N	\N	Cancelación de cuenta por cobrar	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
9	5	37	DEBE	1	IMPORTE_TOTAL	\N	{"tesoreria": "BANCO"}	Entrada en cuenta bancaria	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
10	5	36	HABER	2	IMPORTE_TOTAL	\N	\N	Cancelación de cuenta por cobrar	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
11	6	38	DEBE	1	IMPORTE_TOTAL	\N	{"tesoreria": "CAJA"}	Entrada de efectivo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
12	6	41	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación por anticipo recibido	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
13	7	37	DEBE	1	IMPORTE_TOTAL	\N	{"tesoreria": "BANCO"}	Entrada en cuenta bancaria	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
14	7	41	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación por anticipo recibido	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
15	8	56	DEBE	1	IMPORTE_TOTAL	\N	\N	Gasto de personal devengado	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
16	8	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
17	9	55	DEBE	1	IMPORTE_TOTAL	\N	\N	Servicios básicos devengados	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
18	9	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
19	10	54	DEBE	1	IMPORTE_TOTAL	\N	\N	Internet y telefonía devengados	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
20	10	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
21	11	53	DEBE	1	IMPORTE_TOTAL	\N	\N	Limpieza y lavandería devengadas	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
22	11	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
23	12	52	DEBE	1	IMPORTE_TOTAL	\N	\N	Mantenimiento devengado	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
24	12	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
25	13	51	DEBE	1	IMPORTE_TOTAL	\N	\N	Suministros consumidos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
26	13	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
27	14	50	DEBE	1	IMPORTE_TOTAL	\N	\N	Depreciación del período	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
28	14	32	HABER	2	IMPORTE_TOTAL	\N	\N	Depreciación acumulada del activo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
29	15	49	DEBE	1	IMPORTE_TOTAL	\N	\N	Otros gastos operativos	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
30	15	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
31	16	42	DEBE	1	IMPORTE_TOTAL	\N	\N	Cancelación de obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
32	16	38	HABER	2	IMPORTE_TOTAL	\N	{"tesoreria": "CAJA"}	Salida de efectivo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
33	17	42	DEBE	1	IMPORTE_TOTAL	\N	\N	Cancelación de obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
34	17	37	HABER	2	IMPORTE_TOTAL	\N	{"tesoreria": "BANCO"}	Salida bancaria	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
35	18	35	DEBE	1	IMPORTE_TOTAL	\N	\N	Ingreso de inventario valorizado	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
36	18	42	HABER	2	IMPORTE_TOTAL	\N	\N	Obligación con proveedor	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
37	19	37	DEBE	1	IMPORTE_TOTAL	\N	{"tesoreria": "BANCO_DESTINO"}	Aumento de saldo bancario	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
38	19	38	HABER	2	IMPORTE_TOTAL	\N	{"tesoreria": "CAJA_ORIGEN"}	Disminución de efectivo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
39	20	38	DEBE	1	IMPORTE_TOTAL	\N	{"tesoreria": "CAJA_DESTINO"}	Aumento de efectivo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
40	20	37	HABER	2	IMPORTE_TOTAL	\N	{"tesoreria": "BANCO_ORIGEN"}	Disminución de saldo bancario	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
41	21	41	DEBE	1	IMPORTE_TOTAL	\N	\N	Disminución de obligación por anticipo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
42	21	38	HABER	2	IMPORTE_TOTAL	\N	{"tesoreria": "CAJA"}	Salida de efectivo por devolución	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
43	22	41	DEBE	1	IMPORTE_TOTAL	\N	\N	Disminución de obligación por anticipo	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
44	22	37	HABER	2	IMPORTE_TOTAL	\N	{"tesoreria": "BANCO"}	Salida bancaria por devolución	t	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
\.


--
-- TOC entry 7829 (class 0 OID 65826)
-- Dependencies: 390
-- Data for Name: transferencia; Type: TABLE DATA; Schema: contabilidad; Owner: postgres
--

COPY contabilidad.transferencia (transferencia_id, cuenta_origen_id, cuenta_destino_id, importe, fecha_solicitud, fecha_confirmacion, motivo, comprobante, estado, usuario_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7747 (class 0 OID 64428)
-- Dependencies: 308
-- Data for Name: almacen; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.almacen (almacen_id, nombre, codigo, tipo_almacen, ubicacion, observacion, estado, fecha_creacion) FROM stdin;
\.


--
-- TOC entry 7741 (class 0 OID 64354)
-- Dependencies: 302
-- Data for Name: categoria_producto; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.categoria_producto (categoria_id, nombre, descripcion, estado, fecha_creacion) FROM stdin;
\.


--
-- TOC entry 7761 (class 0 OID 64596)
-- Dependencies: 322
-- Data for Name: compra; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.compra (compra_id, proveedor_id, fecha_compra, tipo_documento, numero_documento, tiene_factura, fecha_documento, estado, observacion, total_compra, usuario_id) FROM stdin;
\.


--
-- TOC entry 7785 (class 0 OID 65028)
-- Dependencies: 346
-- Data for Name: consumo_interno; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.consumo_interno (consumo_interno_id, almacen_id, fecha_consumo, area_destino, responsable, motivo, estado, movimiento_id, usuario_id) FROM stdin;
\.


--
-- TOC entry 7763 (class 0 OID 64628)
-- Dependencies: 324
-- Data for Name: detalle_compra; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_compra (detalle_compra_id, compra_id, producto_id, cantidad_solicitada, costo_unitario, subtotal, observacion) FROM stdin;
\.


--
-- TOC entry 7787 (class 0 OID 65063)
-- Dependencies: 348
-- Data for Name: detalle_consumo_interno; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_consumo_interno (detalle_consumo_id, consumo_interno_id, producto_id, cantidad, costo_unitario, subtotal, detalle_movimiento_id) FROM stdin;
\.


--
-- TOC entry 7771 (class 0 OID 64765)
-- Dependencies: 332
-- Data for Name: detalle_devolucion_compra; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_devolucion_compra (detalle_devolucion_id, devolucion_id, detalle_compra_id, detalle_recepcion_id, producto_id, cantidad, costo_unitario, motivo, detalle_movimiento_id) FROM stdin;
\.


--
-- TOC entry 7779 (class 0 OID 64932)
-- Dependencies: 340
-- Data for Name: detalle_inventario; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_inventario (detalle_inventario_id, inventario_fisico_id, producto_id, cantidad_sistema, cantidad_contada, diferencia, observacion) FROM stdin;
\.


--
-- TOC entry 7753 (class 0 OID 64505)
-- Dependencies: 314
-- Data for Name: detalle_movimiento; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_movimiento (detalle_movimiento_id, movimiento_id, producto_id, cantidad, costo_unitario, observacion) FROM stdin;
\.


--
-- TOC entry 7767 (class 0 OID 64695)
-- Dependencies: 328
-- Data for Name: detalle_recepcion_compra; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_recepcion_compra (detalle_recepcion_id, recepcion_id, detalle_compra_id, cantidad_recibida, costo_unitario, detalle_movimiento_id, observacion) FROM stdin;
\.


--
-- TOC entry 7775 (class 0 OID 64857)
-- Dependencies: 336
-- Data for Name: detalle_transferencia; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_transferencia (detalle_transferencia_id, transferencia_id, producto_id, cantidad_enviada, cantidad_recibida, id_detalle_movimiento_salida, id_detalle_movimiento_entrada, observacion) FROM stdin;
\.


--
-- TOC entry 7783 (class 0 OID 64995)
-- Dependencies: 344
-- Data for Name: detalle_venta; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.detalle_venta (detalle_venta_id, venta_id, producto_id, cantidad, precio_unitario, costo_unitario, subtotal, detalle_movimiento_id) FROM stdin;
\.


--
-- TOC entry 7769 (class 0 OID 64730)
-- Dependencies: 330
-- Data for Name: devolucion_compra; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.devolucion_compra (devolucion_id, compra_id, fecha_devolucion, tipo_documento, numero_documento, motivo, estado, movimiento_id, usuario_id) FROM stdin;
\.


--
-- TOC entry 7749 (class 0 OID 64448)
-- Dependencies: 310
-- Data for Name: existencia; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.existencia (existencia_id, producto_id, almacen_id, cantidad_actual, costo_promedio, fecha_actualizacion) FROM stdin;
\.


--
-- TOC entry 7777 (class 0 OID 64898)
-- Dependencies: 338
-- Data for Name: inventario_fisico; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.inventario_fisico (inventario_fisico_id, almacen_id, fecha_inicio, fecha_finalizacion, estado, observacion, usuario_id, id_movimiento_ajuste) FROM stdin;
\.


--
-- TOC entry 7755 (class 0 OID 64534)
-- Dependencies: 316
-- Data for Name: lote_producto; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.lote_producto (lote_id, producto_id, numero_lote, fecha_fabricacion, fecha_vencimiento, fecha_registro) FROM stdin;
\.


--
-- TOC entry 7751 (class 0 OID 64478)
-- Dependencies: 312
-- Data for Name: movimiento_inventario; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.movimiento_inventario (movimiento_id, almacen_id, tipo_movimiento, fecha_movimiento, estado, observacion, usuario_id, referencia, fecha_confirmacion) FROM stdin;
\.


--
-- TOC entry 7757 (class 0 OID 64555)
-- Dependencies: 318
-- Data for Name: movimiento_lote; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.movimiento_lote (movimiento_lote_id, detalle_movimiento_id, lote_id, cantidad, costo_unitario) FROM stdin;
\.


--
-- TOC entry 7745 (class 0 OID 64390)
-- Dependencies: 306
-- Data for Name: producto; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.producto (producto_id, categoria_id, unidad_id, codigo, nombre, descripcion, controla_inventario, controla_lote, controla_vencimiento, precio_venta, estado, fecha_creacion) FROM stdin;
\.


--
-- TOC entry 7759 (class 0 OID 64582)
-- Dependencies: 320
-- Data for Name: proveedor; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.proveedor (proveedor_id, nombre, nit_documento, telefono, direccion, correo, estado) FROM stdin;
\.


--
-- TOC entry 7765 (class 0 OID 64656)
-- Dependencies: 326
-- Data for Name: recepcion_compra; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.recepcion_compra (recepcion_id, compra_id, almacen_id, fecha_recepcion, estado, observacion, movimiento_id, usuario_id) FROM stdin;
\.


--
-- TOC entry 7773 (class 0 OID 64810)
-- Dependencies: 334
-- Data for Name: transferencia; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.transferencia (transferencia_id, id_almacen_origen, id_almacen_destino, fecha_transferencia, estado, id_movimiento_salida, id_movimiento_entrada, observacion, usuario_id) FROM stdin;
\.


--
-- TOC entry 7743 (class 0 OID 64370)
-- Dependencies: 304
-- Data for Name: unidad_medida; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.unidad_medida (unidad_id, nombre, abreviatura, permite_fracciones, estado) FROM stdin;
\.


--
-- TOC entry 7781 (class 0 OID 64961)
-- Dependencies: 342
-- Data for Name: venta; Type: TABLE DATA; Schema: inventario; Owner: postgres
--

COPY inventario.venta (venta_id, almacen_id, fecha_venta, nombre_cliente, documento_cliente, total, estado, movimiento_id, usuario_id) FROM stdin;
\.


--
-- TOC entry 7859 (class 0 OID 66448)
-- Dependencies: 420
-- Data for Name: almacen_lenceria; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.almacen_lenceria (almacen_lenceria_id, codigo, nombre, ubicacion, activo, almacen_id) FROM stdin;
\.


--
-- TOC entry 7871 (class 0 OID 66629)
-- Dependencies: 432
-- Data for Name: aplicacion_lavado; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.aplicacion_lavado (aplicacion_lavado_id, lavado_id, etapa_lavado_id, detalle_lavado_id, usuario_id, cantidad_procesada, inicio, fin, observaciones) FROM stdin;
\.


--
-- TOC entry 7849 (class 0 OID 66296)
-- Dependencies: 410
-- Data for Name: detalle_gobernancia; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.detalle_gobernancia (detalle_gobernancia_id, gobernancia_id, habitacion_id, registro_id, tipo_servicio, estado_habitacion, observaciones) FROM stdin;
\.


--
-- TOC entry 7867 (class 0 OID 66571)
-- Dependencies: 428
-- Data for Name: detalle_lavado; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.detalle_lavado (detalle_lavado_id, lavado_id, lenceria_id, cantidad_solicitada, cantidad_procesada, cantidad_rechazada, observaciones) FROM stdin;
\.


--
-- TOC entry 7869 (class 0 OID 66604)
-- Dependencies: 430
-- Data for Name: etapa_lavado; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.etapa_lavado (etapa_lavado_id, lavado_id, etapa, orden, obligatoria) FROM stdin;
\.


--
-- TOC entry 7861 (class 0 OID 66462)
-- Dependencies: 422
-- Data for Name: existencias_lenceria; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.existencias_lenceria (existencia_lenceria_id, almacen_lenceria_id, lenceria_id, estado, cantidad, updated_at) FROM stdin;
\.


--
-- TOC entry 7847 (class 0 OID 66269)
-- Dependencies: 408
-- Data for Name: gobernancia; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.gobernancia (gobernancia_id, fecha_reporte, generado_en, usuario_generador_id, usuario_supervisora_id, estado, observaciones) FROM stdin;
\.


--
-- TOC entry 7873 (class 0 OID 66663)
-- Dependencies: 434
-- Data for Name: incidencia_habitacion; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.incidencia_habitacion (incidencia_habitacion_id, habitacion_id, limpieza_habitacion_id, usuario_reporta_id, tipo, descripcion, prioridad, fecha_reporte, estado) FROM stdin;
\.


--
-- TOC entry 7863 (class 0 OID 66490)
-- Dependencies: 424
-- Data for Name: lavado; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.lavado (lavado_id, gobernancia_id, almacen_lenceria_id, fecha_solicitud, estado, usuario_responsable_id, observaciones) FROM stdin;
\.


--
-- TOC entry 7855 (class 0 OID 66396)
-- Dependencies: 416
-- Data for Name: limpieza_habitacion; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.limpieza_habitacion (limpieza_habitacion_id, detalle_gobernancia_id, usuario_ejecutor_id, inicio, fin, observaciones, estado) FROM stdin;
\.


--
-- TOC entry 7865 (class 0 OID 66519)
-- Dependencies: 426
-- Data for Name: movimiento_lenceria; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.movimiento_lenceria (movimiento_lenceria_id, almacen_origen_id, almacen_destino_id, habitacion_id, lenceria_id, tipo_movimiento, estado_origen, estado_destino, cantidad, fecha_movimiento, usuario_id, detalle_recepcion_id, lavado_id, observaciones) FROM stdin;
\.


--
-- TOC entry 7877 (class 0 OID 66727)
-- Dependencies: 438
-- Data for Name: seguimiento_mantenimiento; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.seguimiento_mantenimiento (seguimiento_mantenimiento_id, tarea_mantenimiento_id, usuario_id, estado_anterior, estado_nuevo, comentario, fecha_accion) FROM stdin;
\.


--
-- TOC entry 7853 (class 0 OID 66371)
-- Dependencies: 414
-- Data for Name: seguimiento_tarea; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.seguimiento_tarea (seguimiento_tarea_id, tarea_personal_id, usuario_id, estado_anterior, estado_nuevo, comentario, fecha_accion) FROM stdin;
\.


--
-- TOC entry 7875 (class 0 OID 66698)
-- Dependencies: 436
-- Data for Name: tarea_mantenimiento; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.tarea_mantenimiento (tarea_mantenimiento_id, incidencia_habitacion_id, tecnico_usuario_id, asignado_por_usuario_id, descripcion_trabajo, fecha_asignacion, inicio, fin, estado, observaciones) FROM stdin;
\.


--
-- TOC entry 7851 (class 0 OID 66328)
-- Dependencies: 412
-- Data for Name: tarea_personal; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.tarea_personal (tarea_personal_id, detalle_gobernancia_id, habitacion_id, tipo_tarea, titulo, descripcion, prioridad, estado, asignado_a_usuario_id, asignado_por_usuario_id, fecha_programada, iniciada_en, finalizada_en, duracion_minutos, visible_movil, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7857 (class 0 OID 66423)
-- Dependencies: 418
-- Data for Name: verificacion_limpieza; Type: TABLE DATA; Schema: limpieza; Owner: postgres
--

COPY limpieza.verificacion_limpieza (verificacion_limpieza_id, limpieza_habitacion_id, usuario_verificador_id, fecha_verificacion, estado, observaciones) FROM stdin;
\.


--
-- TOC entry 7891 (class 0 OID 66980)
-- Dependencies: 452
-- Data for Name: asistencia; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.asistencia (asistencia_id, turno_programado_id, empleado_id, fecha, entrada_real, salida_real, estado, minutos_atraso, minutos_trabajados, registrado_por_usuario_id, observaciones) FROM stdin;
1	26	1	2026-11-01	2026-11-01 08:00:00-04	2026-11-01 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
2	5	1	2026-11-02	2026-11-02 08:00:00-04	2026-11-02 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
3	9	1	2026-11-03	2026-11-03 08:00:00-04	2026-11-03 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
4	13	1	2026-11-05	2026-11-05 08:05:00-04	2026-11-05 16:00:00-04	ATRASO	5	475	\N	Marcación ficticia de prueba: retraso leve.
5	17	1	2026-11-06	2026-11-06 08:00:00-04	2026-11-06 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
6	21	1	2026-11-07	2026-11-07 08:00:00-04	2026-11-07 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
7	25	1	2026-11-08	2026-11-08 08:00:00-04	2026-11-08 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
8	4	1	2026-11-09	2026-11-09 08:00:00-04	2026-11-09 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
9	8	1	2026-11-10	2026-11-10 08:00:00-04	2026-11-10 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
10	12	1	2026-11-12	2026-11-12 08:07:00-04	2026-11-12 16:00:00-04	ATRASO	7	473	\N	Marcación ficticia de prueba: retraso leve.
11	16	1	2026-11-13	2026-11-13 08:00:00-04	2026-11-13 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
12	20	1	2026-11-14	2026-11-14 08:00:00-04	2026-11-14 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
13	24	1	2026-11-15	2026-11-15 08:00:00-04	2026-11-15 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
14	3	1	2026-11-16	2026-11-16 08:00:00-04	2026-11-16 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
15	7	1	2026-11-17	2026-11-17 08:00:00-04	2026-11-17 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
16	11	1	2026-11-19	2026-11-19 08:00:00-04	2026-11-19 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
17	15	1	2026-11-20	2026-11-20 08:06:00-04	2026-11-20 16:00:00-04	ATRASO	6	474	\N	Marcación ficticia de prueba: retraso leve.
18	19	1	2026-11-21	2026-11-21 08:00:00-04	2026-11-21 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
19	23	1	2026-11-22	2026-11-22 08:00:00-04	2026-11-22 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
20	2	1	2026-11-23	2026-11-23 08:00:00-04	2026-11-23 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
21	6	1	2026-11-24	2026-11-24 08:00:00-04	2026-11-24 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
22	10	1	2026-11-26	2026-11-26 08:00:00-04	2026-11-26 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
23	14	1	2026-11-27	2026-11-27 08:00:00-04	2026-11-27 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
24	18	1	2026-11-28	2026-11-28 08:00:00-04	2026-11-28 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
25	22	1	2026-11-29	2026-11-29 08:09:00-04	2026-11-29 16:00:00-04	ATRASO	9	471	\N	Marcación ficticia de prueba: retraso leve.
26	1	1	2026-11-30	2026-11-30 08:00:00-04	2026-11-30 16:00:00-04	PRESENTE	0	480	\N	Marcación ficticia de prueba: puntual.
\.


--
-- TOC entry 7905 (class 0 OID 67234)
-- Dependencies: 466
-- Data for Name: beneficio_rendimiento; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.beneficio_rendimiento (beneficio_rendimiento_id, empleado_id, periodo_planilla_id, puntaje, tareas_asignadas, tareas_completadas, tiempo_promedio_minutos, bono_sugerido, aprobado, aprobado_por_usuario_id, observaciones, created_at) FROM stdin;
\.


--
-- TOC entry 7895 (class 0 OID 67039)
-- Dependencies: 456
-- Data for Name: concepto_planilla; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.concepto_planilla (concepto_planilla_id, codigo, nombre, tipo, es_remunerativo, afecta_aportes, afecta_impuesto, calculo_por_defecto, requiere_justificacion, activo, descripcion) FROM stdin;
1	DESCUENTO_ATRASO	Descuento por atraso	DESCUENTO	f	f	f	MANUAL	t	t	Descuento sugerido a partir de los minutos acumulados. Requiere aprobación administrativa.
\.


--
-- TOC entry 7901 (class 0 OID 67162)
-- Dependencies: 462
-- Data for Name: detalle_concepto_planilla; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.detalle_concepto_planilla (detalle_concepto_planilla_id, detalle_planilla_id, concepto_planilla_id, origen, cantidad, base_calculo, porcentaje, importe_propuesto, importe_aprobado, estado_aprobacion, justificacion, motivo_modificacion, aprobado_por_usuario_id, fecha_decision, aplicado, descripcion) FROM stdin;
1	1	1	CALCULADO	27.000	0.50	\N	13.50	\N	PENDIENTE	Propuesta calculada por 27 minutos de atraso acumulados durante noviembre de 2026, utilizando el multiplicador de 0.50 Bs por minuto.	\N	\N	\N	f	Descuento de prueba sujeto a decisión administrativa.
\.


--
-- TOC entry 7899 (class 0 OID 67098)
-- Dependencies: 460
-- Data for Name: detalle_planilla; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.detalle_planilla (detalle_planilla_id, periodo_planilla_id, empleado_id, modalidad_remuneracion_snapshot, salario_base_snapshot, tarifa_turno_snapshot, cantidad_turnos_remunerables, cantidad_dias_trabajados, minutos_atraso_acumulados, multiplicador_atraso_snapshot, total_haberes, total_bonos, total_descuentos, total_aportes, liquido_pagable, dias_trabajados, horas_trabajadas, cerrado_en, cerrado_por_usuario_id, observaciones) FROM stdin;
1	1	1	MENSUAL	3500.00	\N	0.00	26.00	27	0.5000	3500.00	0.00	0.00	0.00	3500.00	26.00	207.55	\N	\N	Liquidación de prueba. Descuentos pendientes de aprobación.
\.


--
-- TOC entry 7879 (class 0 OID 66776)
-- Dependencies: 440
-- Data for Name: empleado; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.empleado (empleado_id, persona_id, usuario_id, codigo_empleado, fecha_ingreso, fecha_retiro, cargo, departamento, tipo_contrato, salario_base, modalidad_remuneracion, estado, observaciones, created_at, updated_at) FROM stdin;
1	1	\N	EMP-ANA-SANCHEZ-202611	2026-11-01	\N	Camarera	Limpieza	INDEFINIDO	3500.00	MENSUAL	ACTIVO	Registro ficticio para pruebas del módulo Planillas.	2026-12-14 11:59:44.048738-04	2026-12-14 11:59:44.048738-04
\.


--
-- TOC entry 7893 (class 0 OID 67016)
-- Dependencies: 454
-- Data for Name: feriado; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.feriado (feriado_id, fecha, nombre, descripcion, activo, registrado_por_usuario_id, registrado_en) FROM stdin;
\.


--
-- TOC entry 7903 (class 0 OID 67207)
-- Dependencies: 464
-- Data for Name: historial_concepto_planilla; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.historial_concepto_planilla (historial_concepto_planilla_id, detalle_concepto_planilla_id, accion, importe_anterior, importe_nuevo, estado_anterior, estado_nuevo, justificacion, usuario_id, fecha_accion) FROM stdin;
\.


--
-- TOC entry 7909 (class 0 OID 67320)
-- Dependencies: 470
-- Data for Name: historial_salarial; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.historial_salarial (historial_salarial_id, empleado_id, salario_anterior, salario_nuevo, vigente_desde, vigente_hasta, motivo, registrado_por_usuario_id, creado_en) FROM stdin;
\.


--
-- TOC entry 7911 (class 0 OID 67349)
-- Dependencies: 472
-- Data for Name: novedad_empleado; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.novedad_empleado (novedad_empleado_id, empleado_id, tipo, fecha_inicio, fecha_fin, estado, motivo, usuario_solicita_id, usuario_aprueba_id, fecha_aprobacion, observaciones, creado_en) FROM stdin;
\.


--
-- TOC entry 7907 (class 0 OID 67276)
-- Dependencies: 468
-- Data for Name: pago_planilla; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.pago_planilla (pago_planilla_id, detalle_planilla_id, fecha_pago, importe, metodo_pago_id, movimiento_tesoreria_id, referencia, estado, usuario_registra_id, comprobante_url, observaciones) FROM stdin;
\.


--
-- TOC entry 7883 (class 0 OID 66853)
-- Dependencies: 444
-- Data for Name: parametro_remuneracion; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.parametro_remuneracion (parametro_remuneracion_id, codigo, nombre, valor, unidad, cargo, departamento, modalidad, vigente_desde, vigente_hasta, activo, descripcion, registrado_por_usuario_id, registrado_en) FROM stdin;
1	MULTIPLICADOR_ATRASO_MINUTO	Multiplicador de atraso por minuto	0.5000	BS/MINUTO	Camarera	Limpieza	MENSUAL	2026-11-01	\N	t	Valor de prueba: 0.50 Bs por minuto de atraso.	\N	2026-12-14 12:07:10.158888-04
\.


--
-- TOC entry 7897 (class 0 OID 67067)
-- Dependencies: 458
-- Data for Name: periodo_planilla; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.periodo_planilla (periodo_planilla_id, anio, mes, fecha_inicio, fecha_fin, estado, creado_por_usuario_id, aprobado_por_usuario_id, fecha_aprobacion, fecha_pago, observaciones) FROM stdin;
1	2026	11	2026-11-01	2026-11-30	BORRADOR	\N	\N	\N	\N	Periodo de prueba del módulo Planillas.
\.


--
-- TOC entry 7887 (class 0 OID 66904)
-- Dependencies: 448
-- Data for Name: programacion_semanal; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.programacion_semanal (programacion_semanal_id, empleado_id, tipo_turno_id, dia_semana, vigente_desde, vigente_hasta, activo, observaciones, asignado_por_usuario_id, registrado_en) FROM stdin;
1	1	1	1	2026-11-01	\N	t	Jornada 08:00 a 16:00	\N	2026-12-14 11:59:44.048738-04
2	1	1	2	2026-11-01	\N	t	Jornada 08:00 a 16:00	\N	2026-12-14 11:59:44.048738-04
3	1	1	4	2026-11-01	\N	t	Jornada 08:00 a 16:00	\N	2026-12-14 11:59:44.048738-04
4	1	1	5	2026-11-01	\N	t	Jornada 08:00 a 16:00	\N	2026-12-14 11:59:44.048738-04
5	1	1	6	2026-11-01	\N	t	Jornada 08:00 a 16:00	\N	2026-12-14 11:59:44.048738-04
6	1	1	7	2026-11-01	\N	t	Jornada 08:00 a 16:00	\N	2026-12-14 11:59:44.048738-04
\.


--
-- TOC entry 7881 (class 0 OID 66818)
-- Dependencies: 442
-- Data for Name: tarifa_remuneracion; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.tarifa_remuneracion (tarifa_remuneracion_id, empleado_id, nombre_tarifa, modalidad, importe, unidad, vigente_desde, vigente_hasta, activo, motivo_cambio, registrado_por_usuario_id, registrado_en) FROM stdin;
1	1	Sueldo mensual - Ana María Sánchez	MENSUAL	3500.00	MES	2026-11-01	\N	t	Tarifa inicial de prueba.	\N	2026-12-14 11:59:44.048738-04
\.


--
-- TOC entry 7885 (class 0 OID 66880)
-- Dependencies: 446
-- Data for Name: tipo_turno; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.tipo_turno (tipo_turno_id, codigo, nombre, tipo, hora_inicio, hora_fin, tolerancia_minutos, duracion_descanso_minutos, activo) FROM stdin;
1	JORNADA-0800-1600	Jornada completa 08:00 a 16:00	MANANA	08:00:00	16:00:00	0	0	t
\.


--
-- TOC entry 7889 (class 0 OID 66940)
-- Dependencies: 450
-- Data for Name: turno_programado; Type: TABLE DATA; Schema: planillas; Owner: postgres
--

COPY planillas.turno_programado (turno_programado_id, empleado_id, tipo_turno_id, fecha, hora_inicio, hora_fin, asignado_por_usuario_id, programacion_semanal_id, tarifa_turno_snapshot, observaciones) FROM stdin;
1	1	1	2026-11-30	2026-11-30 08:00:00-04	2026-11-30 16:00:00-04	\N	1	\N	Turno programado de prueba.
2	1	1	2026-11-23	2026-11-23 08:00:00-04	2026-11-23 16:00:00-04	\N	1	\N	Turno programado de prueba.
3	1	1	2026-11-16	2026-11-16 08:00:00-04	2026-11-16 16:00:00-04	\N	1	\N	Turno programado de prueba.
4	1	1	2026-11-09	2026-11-09 08:00:00-04	2026-11-09 16:00:00-04	\N	1	\N	Turno programado de prueba.
5	1	1	2026-11-02	2026-11-02 08:00:00-04	2026-11-02 16:00:00-04	\N	1	\N	Turno programado de prueba.
6	1	1	2026-11-24	2026-11-24 08:00:00-04	2026-11-24 16:00:00-04	\N	2	\N	Turno programado de prueba.
7	1	1	2026-11-17	2026-11-17 08:00:00-04	2026-11-17 16:00:00-04	\N	2	\N	Turno programado de prueba.
8	1	1	2026-11-10	2026-11-10 08:00:00-04	2026-11-10 16:00:00-04	\N	2	\N	Turno programado de prueba.
9	1	1	2026-11-03	2026-11-03 08:00:00-04	2026-11-03 16:00:00-04	\N	2	\N	Turno programado de prueba.
10	1	1	2026-11-26	2026-11-26 08:00:00-04	2026-11-26 16:00:00-04	\N	3	\N	Turno programado de prueba.
11	1	1	2026-11-19	2026-11-19 08:00:00-04	2026-11-19 16:00:00-04	\N	3	\N	Turno programado de prueba.
12	1	1	2026-11-12	2026-11-12 08:00:00-04	2026-11-12 16:00:00-04	\N	3	\N	Turno programado de prueba.
13	1	1	2026-11-05	2026-11-05 08:00:00-04	2026-11-05 16:00:00-04	\N	3	\N	Turno programado de prueba.
14	1	1	2026-11-27	2026-11-27 08:00:00-04	2026-11-27 16:00:00-04	\N	4	\N	Turno programado de prueba.
15	1	1	2026-11-20	2026-11-20 08:00:00-04	2026-11-20 16:00:00-04	\N	4	\N	Turno programado de prueba.
16	1	1	2026-11-13	2026-11-13 08:00:00-04	2026-11-13 16:00:00-04	\N	4	\N	Turno programado de prueba.
17	1	1	2026-11-06	2026-11-06 08:00:00-04	2026-11-06 16:00:00-04	\N	4	\N	Turno programado de prueba.
18	1	1	2026-11-28	2026-11-28 08:00:00-04	2026-11-28 16:00:00-04	\N	5	\N	Turno programado de prueba.
19	1	1	2026-11-21	2026-11-21 08:00:00-04	2026-11-21 16:00:00-04	\N	5	\N	Turno programado de prueba.
20	1	1	2026-11-14	2026-11-14 08:00:00-04	2026-11-14 16:00:00-04	\N	5	\N	Turno programado de prueba.
21	1	1	2026-11-07	2026-11-07 08:00:00-04	2026-11-07 16:00:00-04	\N	5	\N	Turno programado de prueba.
22	1	1	2026-11-29	2026-11-29 08:00:00-04	2026-11-29 16:00:00-04	\N	6	\N	Turno programado de prueba.
23	1	1	2026-11-22	2026-11-22 08:00:00-04	2026-11-22 16:00:00-04	\N	6	\N	Turno programado de prueba.
24	1	1	2026-11-15	2026-11-15 08:00:00-04	2026-11-15 16:00:00-04	\N	6	\N	Turno programado de prueba.
25	1	1	2026-11-08	2026-11-08 08:00:00-04	2026-11-08 16:00:00-04	\N	6	\N	Turno programado de prueba.
26	1	1	2026-11-01	2026-11-01 08:00:00-04	2026-11-01 16:00:00-04	\N	6	\N	Turno programado de prueba.
\.


--
-- TOC entry 7737 (class 0 OID 64271)
-- Dependencies: 298
-- Data for Name: anticipo; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.anticipo (anticipo_id, pago_id, reserva_id, importe_original, estado, created_at) FROM stdin;
1	1	6	100.00	DISPONIBLE	2026-12-23 20:33:11.492777-04
2	2	5	100.00	DISPONIBLE	2026-12-24 15:56:28.167383-04
3	3	4	100.00	DISPONIBLE	2026-12-24 15:59:52.043348-04
\.


--
-- TOC entry 7801 (class 0 OID 65335)
-- Dependencies: 362
-- Data for Name: aplicacion_anticipo; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.aplicacion_anticipo (aplicacion_anticipo_id, anticipo_id, movimiento_cuenta_id, usuario_id, importe_aplicado, saldo_disponible, saldo_pendiente, fecha_aplicacion, observaciones, estado, fecha_anulacion, usuario_anulacion_id) FROM stdin;
\.


--
-- TOC entry 7799 (class 0 OID 65293)
-- Dependencies: 360
-- Data for Name: aplicacion_pago; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.aplicacion_pago (aplicacion_pago_id, pago_id, movimiento_cuenta_id, usuario_id, importe_aplicado, saldo_disponible, saldo_pendiente, fecha_aplicacion, observaciones, estado, fecha_anulacion, usuario_anulacion_id) FROM stdin;
\.


--
-- TOC entry 7700 (class 0 OID 63743)
-- Dependencies: 261
-- Data for Name: cama; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.cama (cama_id, nombre, detalle, descripcion, icono, estado) FROM stdin;
2	cama simple	cama de 1½ plaza	la cama es para 1 sola persona	bed-single	ACTIVO
3	camas doble simple	2 camas de 1½ plazas	2 camas de 1½ plaza para 2 persona individuales	bunk-bed	ACTIVO
1	cama matrimonial	cama 2 de plazas	Cama matrimonial para 1 pareja (2 personas)	bed-king	ACTIVO
\.


--
-- TOC entry 7690 (class 0 OID 63632)
-- Dependencies: 251
-- Data for Name: capacidad; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.capacidad (capacidad_id, tipo, detalle, icono_capacidad, estado) FROM stdin;
4	Mujer	Mujer adulta	human-female	ACTIVO
5	Hombre	Hombre Adulto	human-male	ACTIVO
2	Pareja	Dos personas como pareja	human-male-female	ACTIVO
3	niñ@	Puede ser niña o niño	human-child	ACTIVO
1	Perro	Un perro de mascota	dog-side	ACTIVO
7	Dos Personas	Dos Personas hombres, mujeres o pareja	human-male-male	ACTIVO
6	Tres Personas	Tres Persona Adultas, hombres o mujeres	human-queue	ACTIVO
\.


--
-- TOC entry 7696 (class 0 OID 63697)
-- Dependencies: 257
-- Data for Name: capacidad_grupo; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.capacidad_grupo (capacidad_habitacion_id, capacidad_id, grupo_id, cantidad) FROM stdin;
9	2	2	2
10	3	2	2
11	5	4	1
12	6	5	3
14	7	1	1
20	7	3	2
21	2	3	2
\.


--
-- TOC entry 7721 (class 0 OID 64012)
-- Dependencies: 282
-- Data for Name: carpeta; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.carpeta (carpeta_id, numero, origen, fecha_apertura, fecha_cierre, estado, observacion, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7684 (class 0 OID 63589)
-- Dependencies: 245
-- Data for Name: categoria; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.categoria (categoria_id, nombre, descripcion, precio_antes, precio_ahora, estado, created_at, updated_at) FROM stdin;
1	Simple	Habitación individual con servicios adicionales.	170.00	150.00	ACTIVO	2026-12-15 17:08:05.671801-04	2026-12-19 09:06:21.777521-04
2	Triple Familiar	habitacion familiar para 4 personas.	370.00	350.00	ACTIVO	2026-12-21 17:58:52.747063-04	2026-12-21 17:58:52.747063-04
\.


--
-- TOC entry 7704 (class 0 OID 63781)
-- Dependencies: 265
-- Data for Name: categoria_lenceria; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.categoria_lenceria (categoria_lenceria_id, nombre, descripcion, estado) FROM stdin;
1	cama	Categoría que agrupa sábanas, fundas, cubrecamas y otros.	ACTIVO
2	toallas	las toallas son grandes o pequeñas, que pertenecen al baño.	ACTIVO
\.


--
-- TOC entry 7789 (class 0 OID 65095)
-- Dependencies: 350
-- Data for Name: comanda; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.comanda (comanda_id, registro_id, usuario_id, almacen_id, movimiento_inventario_id, numero, fecha_hora, observaciones, total, estado) FROM stdin;
\.


--
-- TOC entry 7708 (class 0 OID 63825)
-- Dependencies: 269
-- Data for Name: composicion_cama; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.composicion_cama (composicion_cama_id, cama_id, lenceria_id, cantidad_requerida, obligatorio) FROM stdin;
5	1	3	1	t
6	1	4	1	t
3	2	1	1	t
7	2	5	1	t
\.


--
-- TOC entry 7710 (class 0 OID 63851)
-- Dependencies: 271
-- Data for Name: config_habitacion_lenceria; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.config_habitacion_lenceria (config_habitacion_lenceria_id, habitacion_id, lenceria_id, cantidad_requerida, observaciones) FROM stdin;
2	1	2	1	\N
4	1	6	1	\N
5	2	6	1	\N
6	2	2	1	\N
7	3	6	1	\N
8	3	2	1	\N
\.


--
-- TOC entry 7791 (class 0 OID 65137)
-- Dependencies: 352
-- Data for Name: detalle_comanda; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.detalle_comanda (detalle_comanda_id, comanda_id, producto_id, descripcion, cantidad, precio_unitario, costo_unitario, detalle_movimiento_id) FROM stdin;
\.


--
-- TOC entry 7803 (class 0 OID 65376)
-- Dependencies: 364
-- Data for Name: detalle_devolucion; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.detalle_devolucion (detalle_devolucion_id, devolucion_id, pago_id, anticipo_id, aplicacion_pago_id, aplicacion_anticipo_id, importe_devuelto, observaciones) FROM stdin;
\.


--
-- TOC entry 7735 (class 0 OID 64254)
-- Dependencies: 296
-- Data for Name: detalle_pago; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.detalle_pago (detalle_pago_id, pago_id, concepto, importe) FROM stdin;
1	1	ANTICIPO DE RESERVA	100.00
2	2	ANTICIPO DE RESERVA	100.00
3	3	ANTICIPO DE RESERVA	100.00
\.


--
-- TOC entry 7795 (class 0 OID 65206)
-- Dependencies: 356
-- Data for Name: detalle_servicio; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.detalle_servicio (detalle_servicio_id, servicio_id, descripcion, cantidad, precio_unitario, estado) FROM stdin;
\.


--
-- TOC entry 7739 (class 0 OID 64304)
-- Dependencies: 300
-- Data for Name: devolucion; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.devolucion (devolucion_id, registro_id, reserva_id, numero_devolucion, fecha_solicitud, fecha_aprobacion, fecha_realizacion, importe_total, motivo, estado, usuario_solicita_id, usuario_aprueba_id, usuario_realiza_id, observaciones, created_at) FROM stdin;
\.


--
-- TOC entry 7714 (class 0 OID 63911)
-- Dependencies: 275
-- Data for Name: estancia; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.estancia (estancia_id, hospedaje_id, fecha_inicio, fecha_fin, noches, precio, created_at) FROM stdin;
\.


--
-- TOC entry 7694 (class 0 OID 63679)
-- Dependencies: 255
-- Data for Name: grupo; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.grupo (grupo_id, nombre, cantidad_total) FROM stdin;
2	familiar	4
4	simple	1
5	triple	3
1	doble	1
3	familia adultos	4
\.


--
-- TOC entry 7921 (class 0 OID 75685)
-- Dependencies: 482
-- Data for Name: grupo_reserva; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.grupo_reserva (grupo_reserva_id, persona_id, codigo_grupo, nombre_grupo, fecha_inicio, fecha_final, observaciones, estado, usuario_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7692 (class 0 OID 63645)
-- Dependencies: 253
-- Data for Name: habitacion; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.habitacion (habitacion_id, categoria_id, nivel_id, numero, nombre, detalle, descripcion, estado, activo, created_at, updated_at, posicion) FROM stdin;
2	1	1	01	01 S	Habitación simple	Habitación individual estándar con servicios mejorados.	LIMPIEZA	ACTIVO	2026-12-16 11:09:44.874912-04	2026-12-21 18:18:14.367053-04	1
1	1	1	101	101 S	Habitación simple	Habitación individual estándar.	VACANTE	ACTIVO	2026-12-16 10:20:38.69561-04	2026-12-21 18:53:11.459379-04	2
3	2	1	104	104 TM	habitacion para familia grande	habitacion familiar	VACANTE	ACTIVO	2026-12-23 12:15:32.441277-04	2026-12-23 12:15:32.441277-04	3
\.


--
-- TOC entry 7702 (class 0 OID 63756)
-- Dependencies: 263
-- Data for Name: habitacion_cama; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.habitacion_cama (habitacion_cama_id, habitacion_id, cama_id, cantidad, referencia) FROM stdin;
3	2	2	1	\N
4	1	2	1	\N
5	1	2	1	\N
6	3	1	1	\N
7	3	2	1	\N
8	3	2	1	\N
\.


--
-- TOC entry 7919 (class 0 OID 75656)
-- Dependencies: 480
-- Data for Name: habitacion_cama_lenceria; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.habitacion_cama_lenceria (habitacion_cama_lenceria_id, habitacion_cama_id, lenceria_id, cantidad_requerida, obligatorio, observaciones) FROM stdin;
3	3	1	1	t	\N
4	3	5	1	t	\N
5	4	1	1	t	\N
6	4	5	1	t	\N
9	6	4	1	t	\N
10	6	3	1	t	\N
\.


--
-- TOC entry 7915 (class 0 OID 67431)
-- Dependencies: 476
-- Data for Name: habitacion_grupo; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.habitacion_grupo (habitacion_grupo_id, habitacion_id, grupo_id, prioridad) FROM stdin;
4	2	4	t
6	1	4	f
7	3	2	f
8	3	3	t
\.


--
-- TOC entry 7923 (class 0 OID 75726)
-- Dependencies: 484
-- Data for Name: historial_reserva; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.historial_reserva (historial_reserva_id, reserva_id, usuario_id, accion, fecha_accion, datos_anteriores, datos_nuevos, observaciones) FROM stdin;
\.


--
-- TOC entry 7712 (class 0 OID 63877)
-- Dependencies: 273
-- Data for Name: hospedaje; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.hospedaje (hospedaje_id, habitacion_id, fecha_inicial, hora_inicial, fecha_final, hora_final, noches, precio_noche, observacion, estado, created_at, updated_at) FROM stdin;
1	2	2026-12-28	14:00:00	2026-12-30	12:00:00	2	150.00	Reserva de prueba	INICIADO	2026-12-23 19:37:45.537121-04	2026-12-23 19:37:45.537121-04
2	2	2026-12-30	12:00:00	2027-01-01	12:00:00	2	150.00	\N	INICIADO	2026-12-23 19:47:25.217125-04	2026-12-23 19:47:25.217125-04
3	2	2027-01-02	14:00:00	2027-01-04	12:00:00	2	150.00	\N	INICIADO	2026-12-23 19:48:24.359857-04	2026-12-23 19:48:24.359857-04
4	2	2027-01-05	14:00:00	2027-01-07	12:00:00	2	150.00	\N	INICIADO	2026-12-23 19:49:54.584812-04	2026-12-23 19:49:54.584812-04
5	2	2027-01-08	14:00:00	2027-01-10	12:00:00	2	150.00	\N	INICIADO	2026-12-23 19:52:09.704423-04	2026-12-23 19:52:09.704423-04
6	2	2027-01-11	14:00:00	2027-01-13	12:00:00	2	150.00	\N	INICIADO	2026-12-23 19:59:50.088704-04	2026-12-23 19:59:50.088704-04
7	3	2027-01-04	08:00:00	2027-01-09	12:00:00	5	350.00	\N	INICIADO	2026-12-28 17:40:54.599226-04	2026-12-28 17:40:54.599226-04
\.


--
-- TOC entry 7917 (class 0 OID 75632)
-- Dependencies: 478
-- Data for Name: imagen_habitacion; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.imagen_habitacion (imagen_habitacion_id, habitacion_id, url, nombre, orden, created_at) FROM stdin;
1	2	/uploads/habitaciones/2/15698061-6e81-4f52-a9a3-804db22d7315.png	Formulario Nueva HabitaciÃ³n Hotelera.png	1	2026-12-21 18:18:14.564015-04
2	2	/uploads/habitaciones/2/662d8986-6b61-468d-a1f7-653bfdbac3fd.png	Panel de GestiÃ³n de Habitaciones del Hotel.png	2	2026-12-21 18:18:14.564015-04
3	2	/uploads/habitaciones/2/ed8d50dd-86a9-4892-8a30-b06855780e12.png	Panel moderno de gestiÃ³n hotelera.png	3	2026-12-21 18:18:14.564015-04
4	2	/uploads/habitaciones/2/47d73b34-7874-4f68-a515-c3fae26b09be.png	Dashboard de GestiÃ³n Hotelera Itzel.png	4	2026-12-21 18:18:14.564015-04
5	2	/uploads/habitaciones/2/81ba1136-cc92-4db2-a55b-fb0fde5af78c.png	categoria.png	5	2026-12-21 18:18:14.564015-04
6	2	/uploads/habitaciones/2/18ae62eb-cb19-44d8-a587-ac3757f1fde2.png	Panel de GestiÃ³n Hotelera GHI.png	6	2026-12-21 18:18:14.564015-04
7	1	/uploads/habitaciones/1/8af4cf9a-f2f5-47c6-990d-007981c1e380.png	Formulario Nueva HabitaciÃ³n Hotelera.png	1	2026-12-21 18:53:11.588958-04
8	1	/uploads/habitaciones/1/c608b1e7-80d7-4f3c-a190-d1ad62012dc7.png	Panel de GestiÃ³n de Habitaciones del Hotel.png	2	2026-12-21 18:53:11.588958-04
9	1	/uploads/habitaciones/1/b9dd85d0-1eb0-44c9-bc61-c16aa26d725c.png	Panel moderno de gestiÃ³n hotelera.png	3	2026-12-21 18:53:11.588958-04
10	1	/uploads/habitaciones/1/9cfc3b16-0bd9-46a3-99e8-58e117b47c91.png	Dashboard de GestiÃ³n Hotelera Itzel.png	4	2026-12-21 18:53:11.588958-04
11	1	/uploads/habitaciones/1/b7ef3f76-163a-4607-bed8-5278d0c91977.png	categoria.png	5	2026-12-21 18:53:11.588958-04
12	1	/uploads/habitaciones/1/9caa7c08-8d3a-4b3f-b90b-980df2fb11c1.png	Panel de GestiÃ³n Hotelera GHI.png	6	2026-12-21 18:53:11.588958-04
\.


--
-- TOC entry 7706 (class 0 OID 63796)
-- Dependencies: 267
-- Data for Name: lenceria; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.lenceria (lenceria_id, categoria_lenceria_id, nombre, descripcion, controla_por_unidad, estado_conservacion, estado_limpieza, estado_mantenimiento, estado, producto_id) FROM stdin;
2	2	toalla de cara	toalla de cara individual con sello del hotel	t	SEMINUEVA	LIMPIA	NO_REQUIERE	ACTIVO	\N
3	1	sabanas colchon (2 plazas)	sabana de 2 plazas de colchon	t	NUEVA	LIMPIA	NO_REQUIERE	ACTIVO	\N
4	1	sobre sabana (2 plazas)	sobre sabana de 2 plazas blancas	t	NUEVA	LIMPIA	NO_REQUIERE	ACTIVO	\N
5	1	sobre sabana (1½ plaza)	sobre sabana de 1½ plaza blanca	t	NUEVA	LIMPIA	NO_REQUIERE	ACTIVO	\N
1	1	sabanas colchon (1½ plaza)	sabana colchón de 1½ plaza blanca	t	BUEN_ESTADO	LIMPIA	NO_REQUIERE	ACTIVO	\N
6	2	toalla cuerpo	toalla de cuerpo color blanco	t	NUEVA	LIMPIA	NO_REQUIERE	ACTIVO	\N
\.


--
-- TOC entry 7727 (class 0 OID 64118)
-- Dependencies: 288
-- Data for Name: mensaje; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.mensaje (mensaje_id, registro_id, reserva_id, usuario_origen_id, persona_origen_id, nombre_origen_externo, origen, asunto, contenido, prioridad, estado, fecha_limite, completado_en, created_at) FROM stdin;
\.


--
-- TOC entry 7731 (class 0 OID 64184)
-- Dependencies: 292
-- Data for Name: metodo_pago; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.metodo_pago (metodo_pago_id, codigo, nombre, descripcion, requiere_referencia, estado, created_at, updated_at) FROM stdin;
1	EFECTIVO	Efectivo	Cobro o pago en efectivo físico.	f	ACTIVO	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
2	QR	QR	Cobro o pago mediante código QR.	t	ACTIVO	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
3	TRANSFERENCIA	Transferencia bancaria	Movimiento mediante transferencia bancaria.	t	ACTIVO	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
4	TARJETA_DEBITO	Tarjeta de débito	Pago mediante tarjeta de débito.	t	ACTIVO	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
5	TARJETA_CREDITO	Tarjeta de crédito	Pago mediante tarjeta de crédito.	t	ACTIVO	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
6	OTRO	Otro	Otro medio de pago registrado por recepción.	f	ACTIVO	2026-12-14 11:46:59.213722-04	2026-12-14 11:46:59.213722-04
\.


--
-- TOC entry 7797 (class 0 OID 65229)
-- Dependencies: 358
-- Data for Name: movimiento_cuenta; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.movimiento_cuenta (movimiento_cuenta_id, registro_id, estancia_id, comanda_id, servicio_id, pago_id, anticipo_id, devolucion_id, tipo, concepto, fecha_movimiento, cargo, abono, observaciones, registrado_por_usuario_id, created_at) FROM stdin;
1	\N	\N	\N	\N	1	1	\N	ANTICIPO	ANTICIPO DE RESERVA	2026-12-23 20:33:11.492777-04	0.00	100.00	Anticipo de reserva	1	2026-12-23 20:33:11.492777-04
2	\N	\N	\N	\N	2	2	\N	ANTICIPO	ANTICIPO DE RESERVA	2026-12-24 15:56:28.167383-04	0.00	100.00	Prueba de integración GHI - CHI	1	2026-12-24 15:56:28.167383-04
3	\N	\N	\N	\N	3	3	\N	ANTICIPO	ANTICIPO DE RESERVA	2026-12-24 15:59:52.043348-04	0.00	100.00	Prueba de integración QR GHI - CHI	1	2026-12-24 15:59:52.043348-04
\.


--
-- TOC entry 7688 (class 0 OID 63619)
-- Dependencies: 249
-- Data for Name: nivel; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.nivel (nivel_id, nombre, descripcion, icono_nivel, estado) FROM stdin;
1	1er Piso	Nivel Primer piso con habitaciones, características, estándar y servicios mejorados.	mdi-elevator-passenger	ACTIVO
\.


--
-- TOC entry 7733 (class 0 OID 64208)
-- Dependencies: 294
-- Data for Name: pago; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.pago (pago_id, registro_id, reserva_id, usuario_id, metodo_pago_id, numero_pago, fecha_pago, importe, referencia, comprobante_url, estado, observaciones, created_at) FROM stdin;
1	\N	6	1	1	1	2026-12-23 20:33:11.492777-04	100.00	\N	\N	REGISTRADO	Anticipo de reserva	2026-12-23 20:33:11.492777-04
2	\N	5	1	1	1	2026-12-24 15:56:28.167383-04	100.00	\N	\N	REGISTRADO	Prueba de integración GHI - CHI	2026-12-24 15:56:28.167383-04
3	\N	4	1	2	1	2026-12-24 15:59:52.043348-04	100.00	QR-PRUEBA-002	\N	REGISTRADO	Prueba de integración QR GHI - CHI	2026-12-24 15:59:52.043348-04
\.


--
-- TOC entry 7718 (class 0 OID 63985)
-- Dependencies: 279
-- Data for Name: persona_reserva; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.persona_reserva (persona_reserva_id, reserva_id, persona_id, es_titular, observaciones) FROM stdin;
1	1	5	t	\N
2	1	6	f	\N
3	2	5	t	\N
4	2	6	f	\N
5	3	5	t	\N
6	3	6	f	\N
7	4	5	t	\N
8	4	6	f	\N
9	5	5	t	\N
10	5	6	f	\N
11	6	5	t	\N
12	6	6	f	\N
13	7	7	t	\N
\.


--
-- TOC entry 7723 (class 0 OID 64037)
-- Dependencies: 284
-- Data for Name: registro; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.registro (registro_id, carpeta_id, hospedaje_id, reserva_id, numero, tipo_estadia, fecha_check_in, fecha_check_out, tipo_salida, estado, usuario_check_in_id, usuario_check_out_id, facturado, observaciones, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 7725 (class 0 OID 64091)
-- Dependencies: 286
-- Data for Name: registro_persona; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.registro_persona (registro_persona_id, registro_id, persona_id, fecha_ingreso, fecha_salida, es_titular, observaciones) FROM stdin;
\.


--
-- TOC entry 7716 (class 0 OID 63934)
-- Dependencies: 277
-- Data for Name: reserva; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.reserva (reserva_id, hospedaje_id, habitacion_id, usuario_id, codigo_reserva, fecha_solicitud, cantidad_adultos, cantidad_ninos, observaciones, tipo, origen, estado, condicion, created_at, updated_at, grupo_reserva_id) FROM stdin;
1	1	2	1	RES-226D22	2026-12-23 19:37:45.537121-04	2	1	Reserva de prueba	NORMAL	RECEPCION	PENDIENTE	HABILITADO	2026-12-23 19:37:45.537121-04	2026-12-23 19:37:45.537121-04	\N
2	2	2	1	RES-30FF2A	2026-12-23 19:47:25.217125-04	2	0	\N	NORMAL	RECEPCION	PENDIENTE	HABILITADO	2026-12-23 19:47:25.217125-04	2026-12-23 19:47:25.217125-04	\N
3	3	2	1	RES-CB5CC5	2026-12-23 19:48:24.359857-04	2	0	\N	NORMAL	RECEPCION	PENDIENTE	HABILITADO	2026-12-23 19:48:24.359857-04	2026-12-23 19:48:24.359857-04	\N
4	4	2	1	RES-50A367	2026-12-23 19:49:54.584812-04	2	0	\N	NORMAL	RECEPCION	PENDIENTE	HABILITADO	2026-12-23 19:49:54.584812-04	2026-12-23 19:49:54.584812-04	\N
5	5	2	1	RES-36AD66	2026-12-23 19:52:09.704423-04	2	0	\N	NORMAL	RECEPCION	PENDIENTE	HABILITADO	2026-12-23 19:52:09.704423-04	2026-12-23 19:52:09.704423-04	\N
6	6	2	1	RES-12FC54	2026-12-23 19:59:50.088704-04	2	0	\N	NORMAL	RECEPCION	PENDIENTE	HABILITADO	2026-12-23 19:59:50.088704-04	2026-12-23 19:59:50.088704-04	\N
7	7	3	1	RES-6C6072	2026-12-28 17:40:54.599226-04	1	0	\N	NORMAL	RECEPCION	PENDIENTE	HABILITADO	2026-12-28 17:40:54.599226-04	2026-12-28 17:40:54.599226-04	\N
\.


--
-- TOC entry 7729 (class 0 OID 64158)
-- Dependencies: 290
-- Data for Name: seguimiento_mensaje; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.seguimiento_mensaje (seguimiento_mensaje_id, mensaje_id, usuario_id, accion, comentario, fecha_accion) FROM stdin;
\.


--
-- TOC entry 7793 (class 0 OID 65172)
-- Dependencies: 354
-- Data for Name: servicio; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.servicio (servicio_id, registro_id, usuario_id, numero, fecha_servicio, tipo_servicio_id, observacion, total, estado) FROM stdin;
\.


--
-- TOC entry 7686 (class 0 OID 63606)
-- Dependencies: 247
-- Data for Name: tipo_servicio; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.tipo_servicio (tipo_servicio_id, nombre, descripcion, icono_servicio, estado) FROM stdin;
1	wifi	Servicio de Internet Entel	wifi	ACTIVO
2	Tv Cable	Television por Cable	television	ACTIVO
3	Frigobar	MiniBar donde tenemos los productos en la nevera	fridge	ACTIVO
4	Desayuno	Desayuno Continental Europeo	coffee	ACTIVO
5	Ascensor	Ascensor las 24/7	elevator-passenger	ACTIVO
6	Baño Privado	Baño Privado, con ducha y agua caliente y fria	toilet	ACTIVO
\.


--
-- TOC entry 7698 (class 0 OID 63721)
-- Dependencies: 259
-- Data for Name: tipo_servicio_habitacion; Type: TABLE DATA; Schema: recepcion; Owner: postgres
--

COPY recepcion.tipo_servicio_habitacion (tipo_servicio_habitacion_id, tipo_servicio_id, habitacion_id) FROM stdin;
7	6	1
8	4	1
9	1	1
10	2	1
11	3	1
12	5	1
13	1	2
14	3	2
15	2	2
16	5	2
17	6	2
18	4	2
19	1	3
20	2	3
21	4	3
22	3	3
23	6	3
24	5	3
\.


--
-- TOC entry 8079 (class 0 OID 0)
-- Dependencies: 230
-- Name: imagen_imagen_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.imagen_imagen_id_seq', 1, false);


--
-- TOC entry 8080 (class 0 OID 0)
-- Dependencies: 240
-- Name: permiso_permiso_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.permiso_permiso_id_seq', 265, true);


--
-- TOC entry 8081 (class 0 OID 0)
-- Dependencies: 228
-- Name: persona_persona_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.persona_persona_id_seq', 10, true);


--
-- TOC entry 8082 (class 0 OID 0)
-- Dependencies: 473
-- Name: recuperacion_password_recuperacion_password_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.recuperacion_password_recuperacion_password_id_seq', 1, false);


--
-- TOC entry 8083 (class 0 OID 0)
-- Dependencies: 242
-- Name: rol_permiso_rol_permiso_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.rol_permiso_rol_permiso_id_seq', 328, true);


--
-- TOC entry 8084 (class 0 OID 0)
-- Dependencies: 236
-- Name: rol_rol_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.rol_rol_id_seq', 3, true);


--
-- TOC entry 8085 (class 0 OID 0)
-- Dependencies: 234
-- Name: sesion_usuario_sesion_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.sesion_usuario_sesion_id_seq', 73, true);


--
-- TOC entry 8086 (class 0 OID 0)
-- Dependencies: 238
-- Name: usuario_rol_usuario_rol_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.usuario_rol_usuario_rol_id_seq', 3, true);


--
-- TOC entry 8087 (class 0 OID 0)
-- Dependencies: 232
-- Name: usuario_usuario_id_seq; Type: SEQUENCE SET; Schema: comun; Owner: postgres
--

SELECT pg_catalog.setval('comun.usuario_usuario_id_seq', 2, true);


--
-- TOC entry 8088 (class 0 OID 0)
-- Dependencies: 387
-- Name: apertura_caja_apertura_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.apertura_caja_apertura_id_seq', 2, true);


--
-- TOC entry 8089 (class 0 OID 0)
-- Dependencies: 379
-- Name: apertura_contable_apertura_contable_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.apertura_contable_apertura_contable_id_seq', 1, false);


--
-- TOC entry 8090 (class 0 OID 0)
-- Dependencies: 375
-- Name: asiento_contable_asiento_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.asiento_contable_asiento_id_seq', 1, false);


--
-- TOC entry 8091 (class 0 OID 0)
-- Dependencies: 377
-- Name: asiento_detalle_asiento_detalle_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.asiento_detalle_asiento_detalle_id_seq', 1, false);


--
-- TOC entry 8092 (class 0 OID 0)
-- Dependencies: 405
-- Name: auditoria_contable_auditoria_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.auditoria_contable_auditoria_id_seq', 1, false);


--
-- TOC entry 8093 (class 0 OID 0)
-- Dependencies: 383
-- Name: caja_caja_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.caja_caja_id_seq', 2, true);


--
-- TOC entry 8094 (class 0 OID 0)
-- Dependencies: 395
-- Name: categoria_gasto_categoria_gasto_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.categoria_gasto_categoria_gasto_id_seq', 8, true);


--
-- TOC entry 8095 (class 0 OID 0)
-- Dependencies: 393
-- Name: categoria_ingreso_categoria_ingreso_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.categoria_ingreso_categoria_ingreso_id_seq', 4, true);


--
-- TOC entry 8096 (class 0 OID 0)
-- Dependencies: 369
-- Name: centro_costo_centro_costo_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.centro_costo_centro_costo_id_seq', 1, false);


--
-- TOC entry 8097 (class 0 OID 0)
-- Dependencies: 401
-- Name: conciliacion_bancaria_conciliacion_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.conciliacion_bancaria_conciliacion_id_seq', 1, false);


--
-- TOC entry 8098 (class 0 OID 0)
-- Dependencies: 403
-- Name: conciliacion_detalle_conciliacion_detalle_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.conciliacion_detalle_conciliacion_detalle_id_seq', 1, false);


--
-- TOC entry 8099 (class 0 OID 0)
-- Dependencies: 486
-- Name: configuracion_caja_configuracion_caja_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.configuracion_caja_configuracion_caja_id_seq', 1, true);


--
-- TOC entry 8100 (class 0 OID 0)
-- Dependencies: 385
-- Name: cuenta_bancaria_cuenta_bancaria_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.cuenta_bancaria_cuenta_bancaria_id_seq', 2, true);


--
-- TOC entry 8101 (class 0 OID 0)
-- Dependencies: 381
-- Name: cuenta_tesoreria_cuenta_tesoreria_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.cuenta_tesoreria_cuenta_tesoreria_id_seq', 5, true);


--
-- TOC entry 8102 (class 0 OID 0)
-- Dependencies: 397
-- Name: gasto_gasto_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.gasto_gasto_id_seq', 1, false);


--
-- TOC entry 8103 (class 0 OID 0)
-- Dependencies: 399
-- Name: gasto_pago_gasto_pago_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.gasto_pago_gasto_pago_id_seq', 1, false);


--
-- TOC entry 8104 (class 0 OID 0)
-- Dependencies: 391
-- Name: movimiento_tesoreria_movimiento_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.movimiento_tesoreria_movimiento_id_seq', 3, true);


--
-- TOC entry 8105 (class 0 OID 0)
-- Dependencies: 367
-- Name: periodo_contable_periodo_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.periodo_contable_periodo_id_seq', 1, false);


--
-- TOC entry 8106 (class 0 OID 0)
-- Dependencies: 365
-- Name: plan_cuenta_cuenta_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.plan_cuenta_cuenta_id_seq', 56, true);


--
-- TOC entry 8107 (class 0 OID 0)
-- Dependencies: 373
-- Name: regla_contable_detalle_regla_detalle_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.regla_contable_detalle_regla_detalle_id_seq', 44, true);


--
-- TOC entry 8108 (class 0 OID 0)
-- Dependencies: 371
-- Name: regla_contable_regla_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.regla_contable_regla_id_seq', 22, true);


--
-- TOC entry 8109 (class 0 OID 0)
-- Dependencies: 389
-- Name: transferencia_transferencia_id_seq; Type: SEQUENCE SET; Schema: contabilidad; Owner: postgres
--

SELECT pg_catalog.setval('contabilidad.transferencia_transferencia_id_seq', 1, false);


--
-- TOC entry 8110 (class 0 OID 0)
-- Dependencies: 307
-- Name: almacen_almacen_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.almacen_almacen_id_seq', 1, false);


--
-- TOC entry 8111 (class 0 OID 0)
-- Dependencies: 301
-- Name: categoria_producto_categoria_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.categoria_producto_categoria_id_seq', 1, false);


--
-- TOC entry 8112 (class 0 OID 0)
-- Dependencies: 321
-- Name: compra_compra_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.compra_compra_id_seq', 1, false);


--
-- TOC entry 8113 (class 0 OID 0)
-- Dependencies: 345
-- Name: consumo_interno_consumo_interno_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.consumo_interno_consumo_interno_id_seq', 1, false);


--
-- TOC entry 8114 (class 0 OID 0)
-- Dependencies: 323
-- Name: detalle_compra_detalle_compra_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_compra_detalle_compra_id_seq', 1, false);


--
-- TOC entry 8115 (class 0 OID 0)
-- Dependencies: 347
-- Name: detalle_consumo_interno_detalle_consumo_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_consumo_interno_detalle_consumo_id_seq', 1, false);


--
-- TOC entry 8116 (class 0 OID 0)
-- Dependencies: 331
-- Name: detalle_devolucion_compra_detalle_devolucion_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_devolucion_compra_detalle_devolucion_id_seq', 1, false);


--
-- TOC entry 8117 (class 0 OID 0)
-- Dependencies: 339
-- Name: detalle_inventario_detalle_inventario_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_inventario_detalle_inventario_id_seq', 1, false);


--
-- TOC entry 8118 (class 0 OID 0)
-- Dependencies: 313
-- Name: detalle_movimiento_detalle_movimiento_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_movimiento_detalle_movimiento_id_seq', 1, false);


--
-- TOC entry 8119 (class 0 OID 0)
-- Dependencies: 327
-- Name: detalle_recepcion_compra_detalle_recepcion_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_recepcion_compra_detalle_recepcion_id_seq', 1, false);


--
-- TOC entry 8120 (class 0 OID 0)
-- Dependencies: 335
-- Name: detalle_transferencia_detalle_transferencia_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_transferencia_detalle_transferencia_id_seq', 1, false);


--
-- TOC entry 8121 (class 0 OID 0)
-- Dependencies: 343
-- Name: detalle_venta_detalle_venta_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.detalle_venta_detalle_venta_id_seq', 1, false);


--
-- TOC entry 8122 (class 0 OID 0)
-- Dependencies: 329
-- Name: devolucion_compra_devolucion_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.devolucion_compra_devolucion_id_seq', 1, false);


--
-- TOC entry 8123 (class 0 OID 0)
-- Dependencies: 309
-- Name: existencia_existencia_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.existencia_existencia_id_seq', 1, false);


--
-- TOC entry 8124 (class 0 OID 0)
-- Dependencies: 337
-- Name: inventario_fisico_inventario_fisico_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.inventario_fisico_inventario_fisico_id_seq', 1, false);


--
-- TOC entry 8125 (class 0 OID 0)
-- Dependencies: 315
-- Name: lote_producto_lote_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.lote_producto_lote_id_seq', 1, false);


--
-- TOC entry 8126 (class 0 OID 0)
-- Dependencies: 311
-- Name: movimiento_inventario_movimiento_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.movimiento_inventario_movimiento_id_seq', 1, false);


--
-- TOC entry 8127 (class 0 OID 0)
-- Dependencies: 317
-- Name: movimiento_lote_movimiento_lote_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.movimiento_lote_movimiento_lote_id_seq', 1, false);


--
-- TOC entry 8128 (class 0 OID 0)
-- Dependencies: 305
-- Name: producto_producto_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.producto_producto_id_seq', 1, false);


--
-- TOC entry 8129 (class 0 OID 0)
-- Dependencies: 319
-- Name: proveedor_proveedor_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.proveedor_proveedor_id_seq', 1, false);


--
-- TOC entry 8130 (class 0 OID 0)
-- Dependencies: 325
-- Name: recepcion_compra_recepcion_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.recepcion_compra_recepcion_id_seq', 1, false);


--
-- TOC entry 8131 (class 0 OID 0)
-- Dependencies: 333
-- Name: transferencia_transferencia_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.transferencia_transferencia_id_seq', 1, false);


--
-- TOC entry 8132 (class 0 OID 0)
-- Dependencies: 303
-- Name: unidad_medida_unidad_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.unidad_medida_unidad_id_seq', 1, false);


--
-- TOC entry 8133 (class 0 OID 0)
-- Dependencies: 341
-- Name: venta_venta_id_seq; Type: SEQUENCE SET; Schema: inventario; Owner: postgres
--

SELECT pg_catalog.setval('inventario.venta_venta_id_seq', 1, false);


--
-- TOC entry 8134 (class 0 OID 0)
-- Dependencies: 419
-- Name: almacen_lenceria_almacen_lenceria_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.almacen_lenceria_almacen_lenceria_id_seq', 1, false);


--
-- TOC entry 8135 (class 0 OID 0)
-- Dependencies: 431
-- Name: aplicacion_lavado_aplicacion_lavado_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.aplicacion_lavado_aplicacion_lavado_id_seq', 1, false);


--
-- TOC entry 8136 (class 0 OID 0)
-- Dependencies: 409
-- Name: detalle_gobernancia_detalle_gobernancia_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.detalle_gobernancia_detalle_gobernancia_id_seq', 1, false);


--
-- TOC entry 8137 (class 0 OID 0)
-- Dependencies: 427
-- Name: detalle_lavado_detalle_lavado_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.detalle_lavado_detalle_lavado_id_seq', 1, false);


--
-- TOC entry 8138 (class 0 OID 0)
-- Dependencies: 429
-- Name: etapa_lavado_etapa_lavado_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.etapa_lavado_etapa_lavado_id_seq', 1, false);


--
-- TOC entry 8139 (class 0 OID 0)
-- Dependencies: 421
-- Name: existencias_lenceria_existencia_lenceria_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.existencias_lenceria_existencia_lenceria_id_seq', 1, false);


--
-- TOC entry 8140 (class 0 OID 0)
-- Dependencies: 407
-- Name: gobernancia_gobernancia_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.gobernancia_gobernancia_id_seq', 1, false);


--
-- TOC entry 8141 (class 0 OID 0)
-- Dependencies: 433
-- Name: incidencia_habitacion_incidencia_habitacion_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.incidencia_habitacion_incidencia_habitacion_id_seq', 1, false);


--
-- TOC entry 8142 (class 0 OID 0)
-- Dependencies: 423
-- Name: lavado_lavado_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.lavado_lavado_id_seq', 1, false);


--
-- TOC entry 8143 (class 0 OID 0)
-- Dependencies: 415
-- Name: limpieza_habitacion_limpieza_habitacion_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.limpieza_habitacion_limpieza_habitacion_id_seq', 1, false);


--
-- TOC entry 8144 (class 0 OID 0)
-- Dependencies: 425
-- Name: movimiento_lenceria_movimiento_lenceria_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.movimiento_lenceria_movimiento_lenceria_id_seq', 1, false);


--
-- TOC entry 8145 (class 0 OID 0)
-- Dependencies: 437
-- Name: seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.seguimiento_mantenimiento_seguimiento_mantenimiento_id_seq', 1, false);


--
-- TOC entry 8146 (class 0 OID 0)
-- Dependencies: 413
-- Name: seguimiento_tarea_seguimiento_tarea_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.seguimiento_tarea_seguimiento_tarea_id_seq', 1, false);


--
-- TOC entry 8147 (class 0 OID 0)
-- Dependencies: 435
-- Name: tarea_mantenimiento_tarea_mantenimiento_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.tarea_mantenimiento_tarea_mantenimiento_id_seq', 1, false);


--
-- TOC entry 8148 (class 0 OID 0)
-- Dependencies: 411
-- Name: tarea_personal_tarea_personal_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.tarea_personal_tarea_personal_id_seq', 1, false);


--
-- TOC entry 8149 (class 0 OID 0)
-- Dependencies: 417
-- Name: verificacion_limpieza_verificacion_limpieza_id_seq; Type: SEQUENCE SET; Schema: limpieza; Owner: postgres
--

SELECT pg_catalog.setval('limpieza.verificacion_limpieza_verificacion_limpieza_id_seq', 1, false);


--
-- TOC entry 8150 (class 0 OID 0)
-- Dependencies: 451
-- Name: asistencia_asistencia_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.asistencia_asistencia_id_seq', 26, true);


--
-- TOC entry 8151 (class 0 OID 0)
-- Dependencies: 465
-- Name: beneficio_rendimiento_beneficio_rendimiento_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.beneficio_rendimiento_beneficio_rendimiento_id_seq', 1, false);


--
-- TOC entry 8152 (class 0 OID 0)
-- Dependencies: 455
-- Name: concepto_planilla_concepto_planilla_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.concepto_planilla_concepto_planilla_id_seq', 1, true);


--
-- TOC entry 8153 (class 0 OID 0)
-- Dependencies: 461
-- Name: detalle_concepto_planilla_detalle_concepto_planilla_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.detalle_concepto_planilla_detalle_concepto_planilla_id_seq', 1, true);


--
-- TOC entry 8154 (class 0 OID 0)
-- Dependencies: 459
-- Name: detalle_planilla_detalle_planilla_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.detalle_planilla_detalle_planilla_id_seq', 1, true);


--
-- TOC entry 8155 (class 0 OID 0)
-- Dependencies: 439
-- Name: empleado_empleado_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.empleado_empleado_id_seq', 1, true);


--
-- TOC entry 8156 (class 0 OID 0)
-- Dependencies: 453
-- Name: feriado_feriado_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.feriado_feriado_id_seq', 1, false);


--
-- TOC entry 8157 (class 0 OID 0)
-- Dependencies: 463
-- Name: historial_concepto_planilla_historial_concepto_planilla_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.historial_concepto_planilla_historial_concepto_planilla_id_seq', 1, false);


--
-- TOC entry 8158 (class 0 OID 0)
-- Dependencies: 469
-- Name: historial_salarial_historial_salarial_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.historial_salarial_historial_salarial_id_seq', 1, false);


--
-- TOC entry 8159 (class 0 OID 0)
-- Dependencies: 471
-- Name: novedad_empleado_novedad_empleado_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.novedad_empleado_novedad_empleado_id_seq', 1, false);


--
-- TOC entry 8160 (class 0 OID 0)
-- Dependencies: 467
-- Name: pago_planilla_pago_planilla_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.pago_planilla_pago_planilla_id_seq', 1, false);


--
-- TOC entry 8161 (class 0 OID 0)
-- Dependencies: 443
-- Name: parametro_remuneracion_parametro_remuneracion_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.parametro_remuneracion_parametro_remuneracion_id_seq', 1, true);


--
-- TOC entry 8162 (class 0 OID 0)
-- Dependencies: 457
-- Name: periodo_planilla_periodo_planilla_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.periodo_planilla_periodo_planilla_id_seq', 1, true);


--
-- TOC entry 8163 (class 0 OID 0)
-- Dependencies: 447
-- Name: programacion_semanal_programacion_semanal_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.programacion_semanal_programacion_semanal_id_seq', 6, true);


--
-- TOC entry 8164 (class 0 OID 0)
-- Dependencies: 441
-- Name: tarifa_remuneracion_tarifa_remuneracion_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.tarifa_remuneracion_tarifa_remuneracion_id_seq', 1, true);


--
-- TOC entry 8165 (class 0 OID 0)
-- Dependencies: 445
-- Name: tipo_turno_tipo_turno_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.tipo_turno_tipo_turno_id_seq', 1, true);


--
-- TOC entry 8166 (class 0 OID 0)
-- Dependencies: 449
-- Name: turno_programado_turno_programado_id_seq; Type: SEQUENCE SET; Schema: planillas; Owner: postgres
--

SELECT pg_catalog.setval('planillas.turno_programado_turno_programado_id_seq', 26, true);


--
-- TOC entry 8167 (class 0 OID 0)
-- Dependencies: 297
-- Name: anticipo_anticipo_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.anticipo_anticipo_id_seq', 4, true);


--
-- TOC entry 8168 (class 0 OID 0)
-- Dependencies: 361
-- Name: aplicacion_anticipo_aplicacion_anticipo_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.aplicacion_anticipo_aplicacion_anticipo_id_seq', 1, false);


--
-- TOC entry 8169 (class 0 OID 0)
-- Dependencies: 359
-- Name: aplicacion_pago_aplicacion_pago_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.aplicacion_pago_aplicacion_pago_id_seq', 1, false);


--
-- TOC entry 8170 (class 0 OID 0)
-- Dependencies: 260
-- Name: cama_cama_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.cama_cama_id_seq', 3, true);


--
-- TOC entry 8171 (class 0 OID 0)
-- Dependencies: 250
-- Name: capacidad_capacidad_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.capacidad_capacidad_id_seq', 7, true);


--
-- TOC entry 8172 (class 0 OID 0)
-- Dependencies: 256
-- Name: capacidad_grupo_capacidad_habitacion_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.capacidad_grupo_capacidad_habitacion_id_seq', 21, true);


--
-- TOC entry 8173 (class 0 OID 0)
-- Dependencies: 280
-- Name: carpeta_carpeta_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.carpeta_carpeta_id_seq', 1, false);


--
-- TOC entry 8174 (class 0 OID 0)
-- Dependencies: 281
-- Name: carpeta_numero_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.carpeta_numero_seq', 1, false);


--
-- TOC entry 8175 (class 0 OID 0)
-- Dependencies: 244
-- Name: categoria_categoria_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.categoria_categoria_id_seq', 2, true);


--
-- TOC entry 8176 (class 0 OID 0)
-- Dependencies: 264
-- Name: categoria_lenceria_categoria_lenceria_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.categoria_lenceria_categoria_lenceria_id_seq', 2, true);


--
-- TOC entry 8177 (class 0 OID 0)
-- Dependencies: 349
-- Name: comanda_comanda_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.comanda_comanda_id_seq', 1, false);


--
-- TOC entry 8178 (class 0 OID 0)
-- Dependencies: 268
-- Name: composicion_cama_composicion_cama_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.composicion_cama_composicion_cama_id_seq', 7, true);


--
-- TOC entry 8179 (class 0 OID 0)
-- Dependencies: 270
-- Name: config_habitacion_lenceria_config_habitacion_lenceria_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.config_habitacion_lenceria_config_habitacion_lenceria_id_seq', 8, true);


--
-- TOC entry 8180 (class 0 OID 0)
-- Dependencies: 351
-- Name: detalle_comanda_detalle_comanda_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.detalle_comanda_detalle_comanda_id_seq', 1, false);


--
-- TOC entry 8181 (class 0 OID 0)
-- Dependencies: 363
-- Name: detalle_devolucion_detalle_devolucion_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.detalle_devolucion_detalle_devolucion_id_seq', 1, false);


--
-- TOC entry 8182 (class 0 OID 0)
-- Dependencies: 295
-- Name: detalle_pago_detalle_pago_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.detalle_pago_detalle_pago_id_seq', 4, true);


--
-- TOC entry 8183 (class 0 OID 0)
-- Dependencies: 355
-- Name: detalle_servicio_detalle_servicio_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.detalle_servicio_detalle_servicio_id_seq', 1, false);


--
-- TOC entry 8184 (class 0 OID 0)
-- Dependencies: 299
-- Name: devolucion_devolucion_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.devolucion_devolucion_id_seq', 1, false);


--
-- TOC entry 8185 (class 0 OID 0)
-- Dependencies: 274
-- Name: estancia_estancia_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.estancia_estancia_id_seq', 1, false);


--
-- TOC entry 8186 (class 0 OID 0)
-- Dependencies: 254
-- Name: grupo_grupo_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.grupo_grupo_id_seq', 5, true);


--
-- TOC entry 8187 (class 0 OID 0)
-- Dependencies: 481
-- Name: grupo_reserva_grupo_reserva_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.grupo_reserva_grupo_reserva_id_seq', 1, false);


--
-- TOC entry 8188 (class 0 OID 0)
-- Dependencies: 262
-- Name: habitacion_cama_habitacion_cama_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.habitacion_cama_habitacion_cama_id_seq', 8, true);


--
-- TOC entry 8189 (class 0 OID 0)
-- Dependencies: 479
-- Name: habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.habitacion_cama_lenceria_habitacion_cama_lenceria_id_seq', 10, true);


--
-- TOC entry 8190 (class 0 OID 0)
-- Dependencies: 475
-- Name: habitacion_grupo_habitacion_grupo_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.habitacion_grupo_habitacion_grupo_id_seq', 8, true);


--
-- TOC entry 8191 (class 0 OID 0)
-- Dependencies: 252
-- Name: habitacion_habitacion_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.habitacion_habitacion_id_seq', 3, true);


--
-- TOC entry 8192 (class 0 OID 0)
-- Dependencies: 483
-- Name: historial_reserva_historial_reserva_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.historial_reserva_historial_reserva_id_seq', 1, false);


--
-- TOC entry 8193 (class 0 OID 0)
-- Dependencies: 272
-- Name: hospedaje_hospedaje_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.hospedaje_hospedaje_id_seq', 10, true);


--
-- TOC entry 8194 (class 0 OID 0)
-- Dependencies: 477
-- Name: imagen_habitacion_imagen_habitacion_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.imagen_habitacion_imagen_habitacion_id_seq', 12, true);


--
-- TOC entry 8195 (class 0 OID 0)
-- Dependencies: 266
-- Name: lenceria_lenceria_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.lenceria_lenceria_id_seq', 6, true);


--
-- TOC entry 8196 (class 0 OID 0)
-- Dependencies: 287
-- Name: mensaje_mensaje_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.mensaje_mensaje_id_seq', 1, false);


--
-- TOC entry 8197 (class 0 OID 0)
-- Dependencies: 291
-- Name: metodo_pago_metodo_pago_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.metodo_pago_metodo_pago_id_seq', 6, true);


--
-- TOC entry 8198 (class 0 OID 0)
-- Dependencies: 357
-- Name: movimiento_cuenta_movimiento_cuenta_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.movimiento_cuenta_movimiento_cuenta_id_seq', 4, true);


--
-- TOC entry 8199 (class 0 OID 0)
-- Dependencies: 248
-- Name: nivel_nivel_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.nivel_nivel_id_seq', 1, true);


--
-- TOC entry 8200 (class 0 OID 0)
-- Dependencies: 293
-- Name: pago_pago_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.pago_pago_id_seq', 4, true);


--
-- TOC entry 8201 (class 0 OID 0)
-- Dependencies: 278
-- Name: persona_reserva_persona_reserva_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.persona_reserva_persona_reserva_id_seq', 16, true);


--
-- TOC entry 8202 (class 0 OID 0)
-- Dependencies: 285
-- Name: registro_persona_registro_persona_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.registro_persona_registro_persona_id_seq', 1, false);


--
-- TOC entry 8203 (class 0 OID 0)
-- Dependencies: 283
-- Name: registro_registro_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.registro_registro_id_seq', 1, false);


--
-- TOC entry 8204 (class 0 OID 0)
-- Dependencies: 276
-- Name: reserva_reserva_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.reserva_reserva_id_seq', 10, true);


--
-- TOC entry 8205 (class 0 OID 0)
-- Dependencies: 289
-- Name: seguimiento_mensaje_seguimiento_mensaje_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.seguimiento_mensaje_seguimiento_mensaje_id_seq', 1, false);


--
-- TOC entry 8206 (class 0 OID 0)
-- Dependencies: 353
-- Name: servicio_servicio_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.servicio_servicio_id_seq', 1, false);


--
-- TOC entry 8207 (class 0 OID 0)
-- Dependencies: 258
-- Name: tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.tipo_servicio_habitacion_tipo_servicio_habitacion_id_seq', 24, true);


--
-- TOC entry 8208 (class 0 OID 0)
-- Dependencies: 246
-- Name: tipo_servicio_tipo_servicio_id_seq; Type: SEQUENCE SET; Schema: recepcion; Owner: postgres
--

SELECT pg_catalog.setval('recepcion.tipo_servicio_tipo_servicio_id_seq', 6, true);


--
-- TOC entry 6609 (class 2606 OID 63452)
-- Name: imagen imagen_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.imagen
    ADD CONSTRAINT imagen_pkey PRIMARY KEY (imagen_id);


--
-- TOC entry 6633 (class 2606 OID 63563)
-- Name: permiso permiso_codigo_key; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.permiso
    ADD CONSTRAINT permiso_codigo_key UNIQUE (codigo);


--
-- TOC entry 6635 (class 2606 OID 63561)
-- Name: permiso permiso_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.permiso
    ADD CONSTRAINT permiso_pkey PRIMARY KEY (permiso_id);


--
-- TOC entry 6604 (class 2606 OID 63436)
-- Name: persona persona_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.persona
    ADD CONSTRAINT persona_pkey PRIMARY KEY (persona_id);


--
-- TOC entry 7186 (class 2606 OID 67416)
-- Name: recuperacion_password recuperacion_password_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.recuperacion_password
    ADD CONSTRAINT recuperacion_password_pkey PRIMARY KEY (recuperacion_password_id);


--
-- TOC entry 7188 (class 2606 OID 67418)
-- Name: recuperacion_password recuperacion_password_token_hash_key; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.recuperacion_password
    ADD CONSTRAINT recuperacion_password_token_hash_key UNIQUE (token_hash);


--
-- TOC entry 6624 (class 2606 OID 63520)
-- Name: rol rol_codigo_key; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol
    ADD CONSTRAINT rol_codigo_key UNIQUE (codigo);


--
-- TOC entry 6638 (class 2606 OID 63575)
-- Name: rol_permiso rol_permiso_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol_permiso
    ADD CONSTRAINT rol_permiso_pkey PRIMARY KEY (rol_permiso_id);


--
-- TOC entry 6640 (class 2606 OID 63577)
-- Name: rol_permiso rol_permiso_unique; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol_permiso
    ADD CONSTRAINT rol_permiso_unique UNIQUE (rol_id, permiso_id);


--
-- TOC entry 6626 (class 2606 OID 63518)
-- Name: rol rol_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol
    ADD CONSTRAINT rol_pkey PRIMARY KEY (rol_id);


--
-- TOC entry 6619 (class 2606 OID 63497)
-- Name: sesion_usuario sesion_usuario_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.sesion_usuario
    ADD CONSTRAINT sesion_usuario_pkey PRIMARY KEY (sesion_id);


--
-- TOC entry 6621 (class 2606 OID 63499)
-- Name: sesion_usuario sesion_usuario_token_hash_key; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.sesion_usuario
    ADD CONSTRAINT sesion_usuario_token_hash_key UNIQUE (token_hash);


--
-- TOC entry 6606 (class 2606 OID 63438)
-- Name: persona uq_persona_documento; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.persona
    ADD CONSTRAINT uq_persona_documento UNIQUE (tipo_documento, numero_documento);


--
-- TOC entry 6629 (class 2606 OID 63534)
-- Name: usuario_rol uq_usuario_rol; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario_rol
    ADD CONSTRAINT uq_usuario_rol UNIQUE (usuario_id, rol_id);


--
-- TOC entry 6612 (class 2606 OID 63477)
-- Name: usuario usuario_persona_id_key; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario
    ADD CONSTRAINT usuario_persona_id_key UNIQUE (persona_id);


--
-- TOC entry 6614 (class 2606 OID 63475)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (usuario_id);


--
-- TOC entry 6631 (class 2606 OID 63532)
-- Name: usuario_rol usuario_rol_pkey; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario_rol
    ADD CONSTRAINT usuario_rol_pkey PRIMARY KEY (usuario_rol_id);


--
-- TOC entry 6616 (class 2606 OID 63479)
-- Name: usuario usuario_username_key; Type: CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario
    ADD CONSTRAINT usuario_username_key UNIQUE (username);


--
-- TOC entry 6992 (class 2606 OID 65804)
-- Name: apertura_caja apertura_caja_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_caja
    ADD CONSTRAINT apertura_caja_pkey PRIMARY KEY (apertura_id);


--
-- TOC entry 6976 (class 2606 OID 65678)
-- Name: apertura_contable apertura_contable_asiento_id_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_contable
    ADD CONSTRAINT apertura_contable_asiento_id_key UNIQUE (asiento_id);


--
-- TOC entry 6978 (class 2606 OID 65676)
-- Name: apertura_contable apertura_contable_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_contable
    ADD CONSTRAINT apertura_contable_pkey PRIMARY KEY (apertura_contable_id);


--
-- TOC entry 6964 (class 2606 OID 65599)
-- Name: asiento_contable asiento_contable_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_contable
    ADD CONSTRAINT asiento_contable_pkey PRIMARY KEY (asiento_id);


--
-- TOC entry 6970 (class 2606 OID 65642)
-- Name: asiento_detalle asiento_detalle_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_detalle
    ADD CONSTRAINT asiento_detalle_pkey PRIMARY KEY (asiento_detalle_id);


--
-- TOC entry 7032 (class 2606 OID 66116)
-- Name: auditoria_contable auditoria_contable_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.auditoria_contable
    ADD CONSTRAINT auditoria_contable_pkey PRIMARY KEY (auditoria_id);


--
-- TOC entry 6984 (class 2606 OID 65738)
-- Name: caja caja_cuenta_tesoreria_id_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.caja
    ADD CONSTRAINT caja_cuenta_tesoreria_id_key UNIQUE (cuenta_tesoreria_id);


--
-- TOC entry 6986 (class 2606 OID 65736)
-- Name: caja caja_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.caja
    ADD CONSTRAINT caja_pkey PRIMARY KEY (caja_id);


--
-- TOC entry 7012 (class 2606 OID 65952)
-- Name: categoria_gasto categoria_gasto_codigo_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_gasto
    ADD CONSTRAINT categoria_gasto_codigo_key UNIQUE (codigo);


--
-- TOC entry 7014 (class 2606 OID 65950)
-- Name: categoria_gasto categoria_gasto_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_gasto
    ADD CONSTRAINT categoria_gasto_pkey PRIMARY KEY (categoria_gasto_id);


--
-- TOC entry 7008 (class 2606 OID 65930)
-- Name: categoria_ingreso categoria_ingreso_codigo_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_ingreso
    ADD CONSTRAINT categoria_ingreso_codigo_key UNIQUE (codigo);


--
-- TOC entry 7010 (class 2606 OID 65928)
-- Name: categoria_ingreso categoria_ingreso_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_ingreso
    ADD CONSTRAINT categoria_ingreso_pkey PRIMARY KEY (categoria_ingreso_id);


--
-- TOC entry 6949 (class 2606 OID 65508)
-- Name: centro_costo centro_costo_codigo_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.centro_costo
    ADD CONSTRAINT centro_costo_codigo_key UNIQUE (codigo);


--
-- TOC entry 6951 (class 2606 OID 65506)
-- Name: centro_costo centro_costo_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.centro_costo
    ADD CONSTRAINT centro_costo_pkey PRIMARY KEY (centro_costo_id);


--
-- TOC entry 7025 (class 2606 OID 66059)
-- Name: conciliacion_bancaria conciliacion_bancaria_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_bancaria
    ADD CONSTRAINT conciliacion_bancaria_pkey PRIMARY KEY (conciliacion_id);


--
-- TOC entry 7028 (class 2606 OID 66091)
-- Name: conciliacion_detalle conciliacion_detalle_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_detalle
    ADD CONSTRAINT conciliacion_detalle_pkey PRIMARY KEY (conciliacion_detalle_id);


--
-- TOC entry 7212 (class 2606 OID 83966)
-- Name: configuracion_caja configuracion_caja_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.configuracion_caja
    ADD CONSTRAINT configuracion_caja_pkey PRIMARY KEY (configuracion_caja_id);


--
-- TOC entry 6988 (class 2606 OID 65766)
-- Name: cuenta_bancaria cuenta_bancaria_cuenta_tesoreria_id_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.cuenta_bancaria
    ADD CONSTRAINT cuenta_bancaria_cuenta_tesoreria_id_key UNIQUE (cuenta_tesoreria_id);


--
-- TOC entry 6990 (class 2606 OID 65764)
-- Name: cuenta_bancaria cuenta_bancaria_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.cuenta_bancaria
    ADD CONSTRAINT cuenta_bancaria_pkey PRIMARY KEY (cuenta_bancaria_id);


--
-- TOC entry 6981 (class 2606 OID 65712)
-- Name: cuenta_tesoreria cuenta_tesoreria_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.cuenta_tesoreria
    ADD CONSTRAINT cuenta_tesoreria_pkey PRIMARY KEY (cuenta_tesoreria_id);


--
-- TOC entry 7020 (class 2606 OID 66021)
-- Name: gasto_pago gasto_pago_movimiento_id_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto_pago
    ADD CONSTRAINT gasto_pago_movimiento_id_key UNIQUE (movimiento_id);


--
-- TOC entry 7022 (class 2606 OID 66019)
-- Name: gasto_pago gasto_pago_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto_pago
    ADD CONSTRAINT gasto_pago_pkey PRIMARY KEY (gasto_pago_id);


--
-- TOC entry 7016 (class 2606 OID 65977)
-- Name: gasto gasto_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto
    ADD CONSTRAINT gasto_pkey PRIMARY KEY (gasto_id);


--
-- TOC entry 7005 (class 2606 OID 65888)
-- Name: movimiento_tesoreria movimiento_tesoreria_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria
    ADD CONSTRAINT movimiento_tesoreria_pkey PRIMARY KEY (movimiento_id);


--
-- TOC entry 6945 (class 2606 OID 65480)
-- Name: periodo_contable periodo_contable_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.periodo_contable
    ADD CONSTRAINT periodo_contable_pkey PRIMARY KEY (periodo_id);


--
-- TOC entry 6940 (class 2606 OID 65452)
-- Name: plan_cuenta plan_cuenta_codigo_key; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.plan_cuenta
    ADD CONSTRAINT plan_cuenta_codigo_key UNIQUE (codigo);


--
-- TOC entry 6942 (class 2606 OID 65450)
-- Name: plan_cuenta plan_cuenta_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.plan_cuenta
    ADD CONSTRAINT plan_cuenta_pkey PRIMARY KEY (cuenta_id);


--
-- TOC entry 6960 (class 2606 OID 65561)
-- Name: regla_contable_detalle regla_contable_detalle_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable_detalle
    ADD CONSTRAINT regla_contable_detalle_pkey PRIMARY KEY (regla_detalle_id);


--
-- TOC entry 6955 (class 2606 OID 65535)
-- Name: regla_contable regla_contable_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable
    ADD CONSTRAINT regla_contable_pkey PRIMARY KEY (regla_id);


--
-- TOC entry 6998 (class 2606 OID 65850)
-- Name: transferencia transferencia_pkey; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.transferencia
    ADD CONSTRAINT transferencia_pkey PRIMARY KEY (transferencia_id);


--
-- TOC entry 6974 (class 2606 OID 65644)
-- Name: asiento_detalle uq_asiento_linea; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_detalle
    ADD CONSTRAINT uq_asiento_linea UNIQUE (asiento_id, numero_linea);


--
-- TOC entry 6968 (class 2606 OID 65601)
-- Name: asiento_contable uq_asiento_numero_periodo; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_contable
    ADD CONSTRAINT uq_asiento_numero_periodo UNIQUE (periodo_id, numero_asiento);


--
-- TOC entry 7214 (class 2606 OID 83968)
-- Name: configuracion_caja uq_configuracion_caja_cuenta; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.configuracion_caja
    ADD CONSTRAINT uq_configuracion_caja_cuenta UNIQUE (cuenta_bancaria_qr_id);


--
-- TOC entry 6947 (class 2606 OID 65482)
-- Name: periodo_contable uq_periodo_anio_mes; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.periodo_contable
    ADD CONSTRAINT uq_periodo_anio_mes UNIQUE (anio, mes);


--
-- TOC entry 6962 (class 2606 OID 65563)
-- Name: regla_contable_detalle uq_regla_detalle_orden; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable_detalle
    ADD CONSTRAINT uq_regla_detalle_orden UNIQUE (regla_id, orden);


--
-- TOC entry 6957 (class 2606 OID 65537)
-- Name: regla_contable uq_regla_evento_version; Type: CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable
    ADD CONSTRAINT uq_regla_evento_version UNIQUE (codigo_evento, version);


--
-- TOC entry 6785 (class 2606 OID 64444)
-- Name: almacen almacen_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.almacen
    ADD CONSTRAINT almacen_pkey PRIMARY KEY (almacen_id);


--
-- TOC entry 6767 (class 2606 OID 64366)
-- Name: categoria_producto categoria_producto_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.categoria_producto
    ADD CONSTRAINT categoria_producto_pkey PRIMARY KEY (categoria_id);


--
-- TOC entry 6819 (class 2606 OID 64616)
-- Name: compra compra_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.compra
    ADD CONSTRAINT compra_pkey PRIMARY KEY (compra_id);


--
-- TOC entry 6890 (class 2606 OID 65046)
-- Name: consumo_interno consumo_interno_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.consumo_interno
    ADD CONSTRAINT consumo_interno_movimiento_id_key UNIQUE (movimiento_id);


--
-- TOC entry 6892 (class 2606 OID 65044)
-- Name: consumo_interno consumo_interno_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.consumo_interno
    ADD CONSTRAINT consumo_interno_pkey PRIMARY KEY (consumo_interno_id);


--
-- TOC entry 6823 (class 2606 OID 64644)
-- Name: detalle_compra detalle_compra_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_compra
    ADD CONSTRAINT detalle_compra_pkey PRIMARY KEY (detalle_compra_id);


--
-- TOC entry 6896 (class 2606 OID 65078)
-- Name: detalle_consumo_interno detalle_consumo_interno_detalle_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_consumo_interno
    ADD CONSTRAINT detalle_consumo_interno_detalle_movimiento_id_key UNIQUE (detalle_movimiento_id);


--
-- TOC entry 6898 (class 2606 OID 65076)
-- Name: detalle_consumo_interno detalle_consumo_interno_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_consumo_interno
    ADD CONSTRAINT detalle_consumo_interno_pkey PRIMARY KEY (detalle_consumo_id);


--
-- TOC entry 6845 (class 2606 OID 64783)
-- Name: detalle_devolucion_compra detalle_devolucion_compra_detalle_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra
    ADD CONSTRAINT detalle_devolucion_compra_detalle_movimiento_id_key UNIQUE (detalle_movimiento_id);


--
-- TOC entry 6847 (class 2606 OID 64781)
-- Name: detalle_devolucion_compra detalle_devolucion_compra_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra
    ADD CONSTRAINT detalle_devolucion_compra_pkey PRIMARY KEY (detalle_devolucion_id);


--
-- TOC entry 6874 (class 2606 OID 64947)
-- Name: detalle_inventario detalle_inventario_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_inventario
    ADD CONSTRAINT detalle_inventario_pkey PRIMARY KEY (detalle_inventario_id);


--
-- TOC entry 6801 (class 2606 OID 64520)
-- Name: detalle_movimiento detalle_movimiento_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_movimiento
    ADD CONSTRAINT detalle_movimiento_pkey PRIMARY KEY (detalle_movimiento_id);


--
-- TOC entry 6832 (class 2606 OID 64711)
-- Name: detalle_recepcion_compra detalle_recepcion_compra_detalle_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_recepcion_compra
    ADD CONSTRAINT detalle_recepcion_compra_detalle_movimiento_id_key UNIQUE (detalle_movimiento_id);


--
-- TOC entry 6834 (class 2606 OID 64709)
-- Name: detalle_recepcion_compra detalle_recepcion_compra_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_recepcion_compra
    ADD CONSTRAINT detalle_recepcion_compra_pkey PRIMARY KEY (detalle_recepcion_id);


--
-- TOC entry 6859 (class 2606 OID 64874)
-- Name: detalle_transferencia detalle_transferencia_id_detalle_movimiento_entrada_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT detalle_transferencia_id_detalle_movimiento_entrada_key UNIQUE (id_detalle_movimiento_entrada);


--
-- TOC entry 6861 (class 2606 OID 64872)
-- Name: detalle_transferencia detalle_transferencia_id_detalle_movimiento_salida_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT detalle_transferencia_id_detalle_movimiento_salida_key UNIQUE (id_detalle_movimiento_salida);


--
-- TOC entry 6863 (class 2606 OID 64870)
-- Name: detalle_transferencia detalle_transferencia_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT detalle_transferencia_pkey PRIMARY KEY (detalle_transferencia_id);


--
-- TOC entry 6885 (class 2606 OID 65011)
-- Name: detalle_venta detalle_venta_detalle_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_venta
    ADD CONSTRAINT detalle_venta_detalle_movimiento_id_key UNIQUE (detalle_movimiento_id);


--
-- TOC entry 6887 (class 2606 OID 65009)
-- Name: detalle_venta detalle_venta_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_venta
    ADD CONSTRAINT detalle_venta_pkey PRIMARY KEY (detalle_venta_id);


--
-- TOC entry 6839 (class 2606 OID 64748)
-- Name: devolucion_compra devolucion_compra_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.devolucion_compra
    ADD CONSTRAINT devolucion_compra_movimiento_id_key UNIQUE (movimiento_id);


--
-- TOC entry 6841 (class 2606 OID 64746)
-- Name: devolucion_compra devolucion_compra_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.devolucion_compra
    ADD CONSTRAINT devolucion_compra_pkey PRIMARY KEY (devolucion_id);


--
-- TOC entry 6789 (class 2606 OID 64464)
-- Name: existencia existencia_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.existencia
    ADD CONSTRAINT existencia_pkey PRIMARY KEY (existencia_id);


--
-- TOC entry 6868 (class 2606 OID 64915)
-- Name: inventario_fisico inventario_fisico_id_movimiento_ajuste_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.inventario_fisico
    ADD CONSTRAINT inventario_fisico_id_movimiento_ajuste_key UNIQUE (id_movimiento_ajuste);


--
-- TOC entry 6870 (class 2606 OID 64913)
-- Name: inventario_fisico inventario_fisico_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.inventario_fisico
    ADD CONSTRAINT inventario_fisico_pkey PRIMARY KEY (inventario_fisico_id);


--
-- TOC entry 6807 (class 2606 OID 64546)
-- Name: lote_producto lote_producto_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.lote_producto
    ADD CONSTRAINT lote_producto_pkey PRIMARY KEY (lote_id);


--
-- TOC entry 6799 (class 2606 OID 64493)
-- Name: movimiento_inventario movimiento_inventario_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_inventario
    ADD CONSTRAINT movimiento_inventario_pkey PRIMARY KEY (movimiento_id);


--
-- TOC entry 6812 (class 2606 OID 64568)
-- Name: movimiento_lote movimiento_lote_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_lote
    ADD CONSTRAINT movimiento_lote_pkey PRIMARY KEY (movimiento_lote_id);


--
-- TOC entry 6781 (class 2606 OID 64414)
-- Name: producto producto_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.producto
    ADD CONSTRAINT producto_pkey PRIMARY KEY (producto_id);


--
-- TOC entry 6817 (class 2606 OID 64594)
-- Name: proveedor proveedor_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.proveedor
    ADD CONSTRAINT proveedor_pkey PRIMARY KEY (proveedor_id);


--
-- TOC entry 6828 (class 2606 OID 64673)
-- Name: recepcion_compra recepcion_compra_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.recepcion_compra
    ADD CONSTRAINT recepcion_compra_movimiento_id_key UNIQUE (movimiento_id);


--
-- TOC entry 6830 (class 2606 OID 64671)
-- Name: recepcion_compra recepcion_compra_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.recepcion_compra
    ADD CONSTRAINT recepcion_compra_pkey PRIMARY KEY (recepcion_id);


--
-- TOC entry 6853 (class 2606 OID 64830)
-- Name: transferencia transferencia_id_movimiento_entrada_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_id_movimiento_entrada_key UNIQUE (id_movimiento_entrada);


--
-- TOC entry 6855 (class 2606 OID 64828)
-- Name: transferencia transferencia_id_movimiento_salida_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_id_movimiento_salida_key UNIQUE (id_movimiento_salida);


--
-- TOC entry 6857 (class 2606 OID 64826)
-- Name: transferencia transferencia_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_pkey PRIMARY KEY (transferencia_id);


--
-- TOC entry 6771 (class 2606 OID 64384)
-- Name: unidad_medida unidad_medida_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.unidad_medida
    ADD CONSTRAINT unidad_medida_pkey PRIMARY KEY (unidad_id);


--
-- TOC entry 6787 (class 2606 OID 64446)
-- Name: almacen uq_almacen_codigo; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.almacen
    ADD CONSTRAINT uq_almacen_codigo UNIQUE (codigo);


--
-- TOC entry 6769 (class 2606 OID 64368)
-- Name: categoria_producto uq_categoria_producto_nombre; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.categoria_producto
    ADD CONSTRAINT uq_categoria_producto_nombre UNIQUE (nombre);


--
-- TOC entry 6804 (class 2606 OID 64522)
-- Name: detalle_movimiento uq_detalle_movimiento_producto; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_movimiento
    ADD CONSTRAINT uq_detalle_movimiento_producto UNIQUE (movimiento_id, producto_id);


--
-- TOC entry 6793 (class 2606 OID 64466)
-- Name: existencia uq_existencia_producto_almacen; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.existencia
    ADD CONSTRAINT uq_existencia_producto_almacen UNIQUE (producto_id, almacen_id);


--
-- TOC entry 6877 (class 2606 OID 64949)
-- Name: detalle_inventario uq_inventario_fisico_producto; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_inventario
    ADD CONSTRAINT uq_inventario_fisico_producto UNIQUE (inventario_fisico_id, producto_id);


--
-- TOC entry 6809 (class 2606 OID 64548)
-- Name: lote_producto uq_lote_producto_numero; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.lote_producto
    ADD CONSTRAINT uq_lote_producto_numero UNIQUE (producto_id, numero_lote);


--
-- TOC entry 6814 (class 2606 OID 64570)
-- Name: movimiento_lote uq_movimiento_lote_detalle_lote; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_lote
    ADD CONSTRAINT uq_movimiento_lote_detalle_lote UNIQUE (detalle_movimiento_id, lote_id);


--
-- TOC entry 6783 (class 2606 OID 64416)
-- Name: producto uq_producto_codigo; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.producto
    ADD CONSTRAINT uq_producto_codigo UNIQUE (codigo);


--
-- TOC entry 6837 (class 2606 OID 64713)
-- Name: detalle_recepcion_compra uq_recepcion_detalle_compra; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_recepcion_compra
    ADD CONSTRAINT uq_recepcion_detalle_compra UNIQUE (recepcion_id, detalle_compra_id);


--
-- TOC entry 6866 (class 2606 OID 64876)
-- Name: detalle_transferencia uq_transferencia_producto; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT uq_transferencia_producto UNIQUE (transferencia_id, producto_id);


--
-- TOC entry 6773 (class 2606 OID 64388)
-- Name: unidad_medida uq_unidad_medida_abreviatura; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.unidad_medida
    ADD CONSTRAINT uq_unidad_medida_abreviatura UNIQUE (abreviatura);


--
-- TOC entry 6775 (class 2606 OID 64386)
-- Name: unidad_medida uq_unidad_medida_nombre; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.unidad_medida
    ADD CONSTRAINT uq_unidad_medida_nombre UNIQUE (nombre);


--
-- TOC entry 6881 (class 2606 OID 64978)
-- Name: venta venta_movimiento_id_key; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.venta
    ADD CONSTRAINT venta_movimiento_id_key UNIQUE (movimiento_id);


--
-- TOC entry 6883 (class 2606 OID 64976)
-- Name: venta venta_pkey; Type: CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.venta
    ADD CONSTRAINT venta_pkey PRIMARY KEY (venta_id);


--
-- TOC entry 7063 (class 2606 OID 66460)
-- Name: almacen_lenceria almacen_lenceria_codigo_key; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.almacen_lenceria
    ADD CONSTRAINT almacen_lenceria_codigo_key UNIQUE (codigo);


--
-- TOC entry 7065 (class 2606 OID 66458)
-- Name: almacen_lenceria almacen_lenceria_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.almacen_lenceria
    ADD CONSTRAINT almacen_lenceria_pkey PRIMARY KEY (almacen_lenceria_id);


--
-- TOC entry 7094 (class 2606 OID 66646)
-- Name: aplicacion_lavado aplicacion_lavado_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.aplicacion_lavado
    ADD CONSTRAINT aplicacion_lavado_pkey PRIMARY KEY (aplicacion_lavado_id);


--
-- TOC entry 7042 (class 2606 OID 66309)
-- Name: detalle_gobernancia detalle_gobernancia_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_gobernancia
    ADD CONSTRAINT detalle_gobernancia_pkey PRIMARY KEY (detalle_gobernancia_id);


--
-- TOC entry 7081 (class 2606 OID 66590)
-- Name: detalle_lavado detalle_lavado_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_lavado
    ADD CONSTRAINT detalle_lavado_pkey PRIMARY KEY (detalle_lavado_id);


--
-- TOC entry 7086 (class 2606 OID 66616)
-- Name: etapa_lavado etapa_lavado_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.etapa_lavado
    ADD CONSTRAINT etapa_lavado_pkey PRIMARY KEY (etapa_lavado_id);


--
-- TOC entry 7068 (class 2606 OID 66476)
-- Name: existencias_lenceria existencias_lenceria_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.existencias_lenceria
    ADD CONSTRAINT existencias_lenceria_pkey PRIMARY KEY (existencia_lenceria_id);


--
-- TOC entry 7037 (class 2606 OID 66282)
-- Name: gobernancia gobernancia_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.gobernancia
    ADD CONSTRAINT gobernancia_pkey PRIMARY KEY (gobernancia_id);


--
-- TOC entry 7097 (class 2606 OID 66681)
-- Name: incidencia_habitacion incidencia_habitacion_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.incidencia_habitacion
    ADD CONSTRAINT incidencia_habitacion_pkey PRIMARY KEY (incidencia_habitacion_id);


--
-- TOC entry 7074 (class 2606 OID 66502)
-- Name: lavado lavado_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.lavado
    ADD CONSTRAINT lavado_pkey PRIMARY KEY (lavado_id);


--
-- TOC entry 7056 (class 2606 OID 66411)
-- Name: limpieza_habitacion limpieza_habitacion_detalle_gobernancia_id_key; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.limpieza_habitacion
    ADD CONSTRAINT limpieza_habitacion_detalle_gobernancia_id_key UNIQUE (detalle_gobernancia_id);


--
-- TOC entry 7058 (class 2606 OID 66409)
-- Name: limpieza_habitacion limpieza_habitacion_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.limpieza_habitacion
    ADD CONSTRAINT limpieza_habitacion_pkey PRIMARY KEY (limpieza_habitacion_id);


--
-- TOC entry 7079 (class 2606 OID 66534)
-- Name: movimiento_lenceria movimiento_lenceria_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_pkey PRIMARY KEY (movimiento_lenceria_id);


--
-- TOC entry 7104 (class 2606 OID 66740)
-- Name: seguimiento_mantenimiento seguimiento_mantenimiento_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_mantenimiento
    ADD CONSTRAINT seguimiento_mantenimiento_pkey PRIMARY KEY (seguimiento_mantenimiento_id);


--
-- TOC entry 7053 (class 2606 OID 66384)
-- Name: seguimiento_tarea seguimiento_tarea_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_tarea
    ADD CONSTRAINT seguimiento_tarea_pkey PRIMARY KEY (seguimiento_tarea_id);


--
-- TOC entry 7102 (class 2606 OID 66710)
-- Name: tarea_mantenimiento tarea_mantenimiento_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_mantenimiento
    ADD CONSTRAINT tarea_mantenimiento_pkey PRIMARY KEY (tarea_mantenimiento_id);


--
-- TOC entry 7050 (class 2606 OID 66349)
-- Name: tarea_personal tarea_personal_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_personal
    ADD CONSTRAINT tarea_personal_pkey PRIMARY KEY (tarea_personal_id);


--
-- TOC entry 7046 (class 2606 OID 66311)
-- Name: detalle_gobernancia uq_detalle_gobernancia_habitacion; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_gobernancia
    ADD CONSTRAINT uq_detalle_gobernancia_habitacion UNIQUE (gobernancia_id, habitacion_id, tipo_servicio);


--
-- TOC entry 7084 (class 2606 OID 66592)
-- Name: detalle_lavado uq_detalle_lavado_compuesta; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_lavado
    ADD CONSTRAINT uq_detalle_lavado_compuesta UNIQUE (lavado_id, detalle_lavado_id);


--
-- TOC entry 7088 (class 2606 OID 66622)
-- Name: etapa_lavado uq_etapa_lavado_compuesta; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.etapa_lavado
    ADD CONSTRAINT uq_etapa_lavado_compuesta UNIQUE (lavado_id, etapa_lavado_id);


--
-- TOC entry 7071 (class 2606 OID 66478)
-- Name: existencias_lenceria uq_existencia_lenceria; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.existencias_lenceria
    ADD CONSTRAINT uq_existencia_lenceria UNIQUE (almacen_lenceria_id, lenceria_id, estado);


--
-- TOC entry 7040 (class 2606 OID 66284)
-- Name: gobernancia uq_gobernancia_fecha; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.gobernancia
    ADD CONSTRAINT uq_gobernancia_fecha UNIQUE (fecha_reporte);


--
-- TOC entry 7090 (class 2606 OID 66618)
-- Name: etapa_lavado uq_lavado_etapa; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.etapa_lavado
    ADD CONSTRAINT uq_lavado_etapa UNIQUE (lavado_id, etapa);


--
-- TOC entry 7092 (class 2606 OID 66620)
-- Name: etapa_lavado uq_lavado_orden; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.etapa_lavado
    ADD CONSTRAINT uq_lavado_orden UNIQUE (lavado_id, orden);


--
-- TOC entry 7061 (class 2606 OID 66436)
-- Name: verificacion_limpieza verificacion_limpieza_pkey; Type: CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.verificacion_limpieza
    ADD CONSTRAINT verificacion_limpieza_pkey PRIMARY KEY (verificacion_limpieza_id);


--
-- TOC entry 7135 (class 2606 OID 66996)
-- Name: asistencia asistencia_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.asistencia
    ADD CONSTRAINT asistencia_pkey PRIMARY KEY (asistencia_id);


--
-- TOC entry 7137 (class 2606 OID 66998)
-- Name: asistencia asistencia_turno_programado_id_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.asistencia
    ADD CONSTRAINT asistencia_turno_programado_id_key UNIQUE (turno_programado_id);


--
-- TOC entry 7167 (class 2606 OID 67259)
-- Name: beneficio_rendimiento beneficio_rendimiento_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.beneficio_rendimiento
    ADD CONSTRAINT beneficio_rendimiento_pkey PRIMARY KEY (beneficio_rendimiento_id);


--
-- TOC entry 7146 (class 2606 OID 67065)
-- Name: concepto_planilla concepto_planilla_codigo_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.concepto_planilla
    ADD CONSTRAINT concepto_planilla_codigo_key UNIQUE (codigo);


--
-- TOC entry 7148 (class 2606 OID 67063)
-- Name: concepto_planilla concepto_planilla_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.concepto_planilla
    ADD CONSTRAINT concepto_planilla_pkey PRIMARY KEY (concepto_planilla_id);


--
-- TOC entry 7161 (class 2606 OID 67189)
-- Name: detalle_concepto_planilla detalle_concepto_planilla_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_concepto_planilla
    ADD CONSTRAINT detalle_concepto_planilla_pkey PRIMARY KEY (detalle_concepto_planilla_id);


--
-- TOC entry 7155 (class 2606 OID 67143)
-- Name: detalle_planilla detalle_planilla_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_planilla
    ADD CONSTRAINT detalle_planilla_pkey PRIMARY KEY (detalle_planilla_id);


--
-- TOC entry 7106 (class 2606 OID 66806)
-- Name: empleado empleado_codigo_empleado_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.empleado
    ADD CONSTRAINT empleado_codigo_empleado_key UNIQUE (codigo_empleado);


--
-- TOC entry 7108 (class 2606 OID 66802)
-- Name: empleado empleado_persona_id_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.empleado
    ADD CONSTRAINT empleado_persona_id_key UNIQUE (persona_id);


--
-- TOC entry 7110 (class 2606 OID 66800)
-- Name: empleado empleado_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.empleado
    ADD CONSTRAINT empleado_pkey PRIMARY KEY (empleado_id);


--
-- TOC entry 7112 (class 2606 OID 66804)
-- Name: empleado empleado_usuario_id_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.empleado
    ADD CONSTRAINT empleado_usuario_id_key UNIQUE (usuario_id);


--
-- TOC entry 7141 (class 2606 OID 67032)
-- Name: feriado feriado_fecha_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.feriado
    ADD CONSTRAINT feriado_fecha_key UNIQUE (fecha);


--
-- TOC entry 7143 (class 2606 OID 67030)
-- Name: feriado feriado_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.feriado
    ADD CONSTRAINT feriado_pkey PRIMARY KEY (feriado_id);


--
-- TOC entry 7164 (class 2606 OID 67221)
-- Name: historial_concepto_planilla historial_concepto_planilla_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_concepto_planilla
    ADD CONSTRAINT historial_concepto_planilla_pkey PRIMARY KEY (historial_concepto_planilla_id);


--
-- TOC entry 7176 (class 2606 OID 67335)
-- Name: historial_salarial historial_salarial_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_salarial
    ADD CONSTRAINT historial_salarial_pkey PRIMARY KEY (historial_salarial_id);


--
-- TOC entry 7182 (class 2606 OID 67370)
-- Name: novedad_empleado novedad_empleado_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.novedad_empleado
    ADD CONSTRAINT novedad_empleado_pkey PRIMARY KEY (novedad_empleado_id);


--
-- TOC entry 7172 (class 2606 OID 67293)
-- Name: pago_planilla pago_planilla_movimiento_tesoreria_id_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.pago_planilla
    ADD CONSTRAINT pago_planilla_movimiento_tesoreria_id_key UNIQUE (movimiento_tesoreria_id);


--
-- TOC entry 7174 (class 2606 OID 67291)
-- Name: pago_planilla pago_planilla_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.pago_planilla
    ADD CONSTRAINT pago_planilla_pkey PRIMARY KEY (pago_planilla_id);


--
-- TOC entry 7120 (class 2606 OID 66872)
-- Name: parametro_remuneracion parametro_remuneracion_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.parametro_remuneracion
    ADD CONSTRAINT parametro_remuneracion_pkey PRIMARY KEY (parametro_remuneracion_id);


--
-- TOC entry 7151 (class 2606 OID 67084)
-- Name: periodo_planilla periodo_planilla_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.periodo_planilla
    ADD CONSTRAINT periodo_planilla_pkey PRIMARY KEY (periodo_planilla_id);


--
-- TOC entry 7127 (class 2606 OID 66922)
-- Name: programacion_semanal programacion_semanal_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.programacion_semanal
    ADD CONSTRAINT programacion_semanal_pkey PRIMARY KEY (programacion_semanal_id);


--
-- TOC entry 7117 (class 2606 OID 66840)
-- Name: tarifa_remuneracion tarifa_remuneracion_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.tarifa_remuneracion
    ADD CONSTRAINT tarifa_remuneracion_pkey PRIMARY KEY (tarifa_remuneracion_id);


--
-- TOC entry 7122 (class 2606 OID 66902)
-- Name: tipo_turno tipo_turno_codigo_key; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.tipo_turno
    ADD CONSTRAINT tipo_turno_codigo_key UNIQUE (codigo);


--
-- TOC entry 7124 (class 2606 OID 66900)
-- Name: tipo_turno tipo_turno_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.tipo_turno
    ADD CONSTRAINT tipo_turno_pkey PRIMARY KEY (tipo_turno_id);


--
-- TOC entry 7131 (class 2606 OID 66955)
-- Name: turno_programado turno_programado_pkey; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.turno_programado
    ADD CONSTRAINT turno_programado_pkey PRIMARY KEY (turno_programado_id);


--
-- TOC entry 7159 (class 2606 OID 67145)
-- Name: detalle_planilla uq_detalle_planilla_empleado; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_planilla
    ADD CONSTRAINT uq_detalle_planilla_empleado UNIQUE (periodo_planilla_id, empleado_id);


--
-- TOC entry 7153 (class 2606 OID 67086)
-- Name: periodo_planilla uq_periodo_planilla; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.periodo_planilla
    ADD CONSTRAINT uq_periodo_planilla UNIQUE (anio, mes);


--
-- TOC entry 7133 (class 2606 OID 66957)
-- Name: turno_programado uq_turno_empleado_inicio; Type: CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.turno_programado
    ADD CONSTRAINT uq_turno_empleado_inicio UNIQUE (empleado_id, hora_inicio);


--
-- TOC entry 6755 (class 2606 OID 64287)
-- Name: anticipo anticipo_pago_id_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.anticipo
    ADD CONSTRAINT anticipo_pago_id_key UNIQUE (pago_id);


--
-- TOC entry 6757 (class 2606 OID 64285)
-- Name: anticipo anticipo_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.anticipo
    ADD CONSTRAINT anticipo_pkey PRIMARY KEY (anticipo_id);


--
-- TOC entry 6928 (class 2606 OID 65354)
-- Name: aplicacion_anticipo aplicacion_anticipo_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_anticipo
    ADD CONSTRAINT aplicacion_anticipo_pkey PRIMARY KEY (aplicacion_anticipo_id);


--
-- TOC entry 6924 (class 2606 OID 65313)
-- Name: aplicacion_pago aplicacion_pago_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_pago
    ADD CONSTRAINT aplicacion_pago_pkey PRIMARY KEY (aplicacion_pago_id);


--
-- TOC entry 6668 (class 2606 OID 63754)
-- Name: cama cama_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.cama
    ADD CONSTRAINT cama_pkey PRIMARY KEY (cama_id);


--
-- TOC entry 6658 (class 2606 OID 63707)
-- Name: capacidad_grupo capacidad_grupo_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.capacidad_grupo
    ADD CONSTRAINT capacidad_grupo_pkey PRIMARY KEY (capacidad_habitacion_id);


--
-- TOC entry 6648 (class 2606 OID 63643)
-- Name: capacidad capacidad_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.capacidad
    ADD CONSTRAINT capacidad_pkey PRIMARY KEY (capacidad_id);


--
-- TOC entry 6717 (class 2606 OID 64035)
-- Name: carpeta carpeta_numero_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.carpeta
    ADD CONSTRAINT carpeta_numero_key UNIQUE (numero);


--
-- TOC entry 6719 (class 2606 OID 64033)
-- Name: carpeta carpeta_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.carpeta
    ADD CONSTRAINT carpeta_pkey PRIMARY KEY (carpeta_id);


--
-- TOC entry 6675 (class 2606 OID 63794)
-- Name: categoria_lenceria categoria_lenceria_nombre_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.categoria_lenceria
    ADD CONSTRAINT categoria_lenceria_nombre_key UNIQUE (nombre);


--
-- TOC entry 6677 (class 2606 OID 63792)
-- Name: categoria_lenceria categoria_lenceria_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.categoria_lenceria
    ADD CONSTRAINT categoria_lenceria_pkey PRIMARY KEY (categoria_lenceria_id);


--
-- TOC entry 6642 (class 2606 OID 63604)
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (categoria_id);


--
-- TOC entry 6901 (class 2606 OID 65115)
-- Name: comanda comanda_movimiento_inventario_id_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.comanda
    ADD CONSTRAINT comanda_movimiento_inventario_id_key UNIQUE (movimiento_inventario_id);


--
-- TOC entry 6903 (class 2606 OID 65113)
-- Name: comanda comanda_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.comanda
    ADD CONSTRAINT comanda_pkey PRIMARY KEY (comanda_id);


--
-- TOC entry 6685 (class 2606 OID 63837)
-- Name: composicion_cama composicion_cama_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.composicion_cama
    ADD CONSTRAINT composicion_cama_pkey PRIMARY KEY (composicion_cama_id);


--
-- TOC entry 6690 (class 2606 OID 63863)
-- Name: config_habitacion_lenceria config_habitacion_lenceria_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.config_habitacion_lenceria
    ADD CONSTRAINT config_habitacion_lenceria_pkey PRIMARY KEY (config_habitacion_lenceria_id);


--
-- TOC entry 6906 (class 2606 OID 65155)
-- Name: detalle_comanda detalle_comanda_detalle_movimiento_id_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_comanda
    ADD CONSTRAINT detalle_comanda_detalle_movimiento_id_key UNIQUE (detalle_movimiento_id);


--
-- TOC entry 6908 (class 2606 OID 65153)
-- Name: detalle_comanda detalle_comanda_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_comanda
    ADD CONSTRAINT detalle_comanda_pkey PRIMARY KEY (detalle_comanda_id);


--
-- TOC entry 6932 (class 2606 OID 65389)
-- Name: detalle_devolucion detalle_devolucion_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_devolucion
    ADD CONSTRAINT detalle_devolucion_pkey PRIMARY KEY (detalle_devolucion_id);


--
-- TOC entry 6752 (class 2606 OID 64264)
-- Name: detalle_pago detalle_pago_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_pago
    ADD CONSTRAINT detalle_pago_pkey PRIMARY KEY (detalle_pago_id);


--
-- TOC entry 6915 (class 2606 OID 65222)
-- Name: detalle_servicio detalle_servicio_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_servicio
    ADD CONSTRAINT detalle_servicio_pkey PRIMARY KEY (detalle_servicio_id);


--
-- TOC entry 6760 (class 2606 OID 64327)
-- Name: devolucion devolucion_numero_devolucion_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion
    ADD CONSTRAINT devolucion_numero_devolucion_key UNIQUE (numero_devolucion);


--
-- TOC entry 6762 (class 2606 OID 64325)
-- Name: devolucion devolucion_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion
    ADD CONSTRAINT devolucion_pkey PRIMARY KEY (devolucion_id);


--
-- TOC entry 6702 (class 2606 OID 63927)
-- Name: estancia estancia_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.estancia
    ADD CONSTRAINT estancia_pkey PRIMARY KEY (estancia_id);


--
-- TOC entry 6695 (class 2606 OID 65416)
-- Name: hospedaje ex_hospedaje_habitacion_periodo; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.hospedaje
    ADD CONSTRAINT ex_hospedaje_habitacion_periodo EXCLUDE USING gist (habitacion_id WITH =, tsrange((fecha_inicial + hora_inicial), (fecha_final + hora_final), '[)'::text) WITH &&) WHERE ((estado = ANY (ARRAY['INICIADO'::recepcion.enum_estado_hospedaje, 'BLOQUEADO'::recepcion.enum_estado_hospedaje])));


--
-- TOC entry 6656 (class 2606 OID 63688)
-- Name: grupo grupo_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.grupo
    ADD CONSTRAINT grupo_pkey PRIMARY KEY (grupo_id);


--
-- TOC entry 7204 (class 2606 OID 75708)
-- Name: grupo_reserva grupo_reserva_codigo_grupo_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.grupo_reserva
    ADD CONSTRAINT grupo_reserva_codigo_grupo_key UNIQUE (codigo_grupo);


--
-- TOC entry 7206 (class 2606 OID 75706)
-- Name: grupo_reserva grupo_reserva_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.grupo_reserva
    ADD CONSTRAINT grupo_reserva_pkey PRIMARY KEY (grupo_reserva_id);


--
-- TOC entry 7202 (class 2606 OID 75671)
-- Name: habitacion_cama_lenceria habitacion_cama_lenceria_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama_lenceria
    ADD CONSTRAINT habitacion_cama_lenceria_pkey PRIMARY KEY (habitacion_cama_lenceria_id);


--
-- TOC entry 6670 (class 2606 OID 63767)
-- Name: habitacion_cama habitacion_cama_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama
    ADD CONSTRAINT habitacion_cama_pkey PRIMARY KEY (habitacion_cama_id);


--
-- TOC entry 7190 (class 2606 OID 67441)
-- Name: habitacion_grupo habitacion_grupo_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_grupo
    ADD CONSTRAINT habitacion_grupo_pkey PRIMARY KEY (habitacion_grupo_id);


--
-- TOC entry 6650 (class 2606 OID 63667)
-- Name: habitacion habitacion_numero_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion
    ADD CONSTRAINT habitacion_numero_key UNIQUE (numero);


--
-- TOC entry 6652 (class 2606 OID 63665)
-- Name: habitacion habitacion_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion
    ADD CONSTRAINT habitacion_pkey PRIMARY KEY (habitacion_id);


--
-- TOC entry 7208 (class 2606 OID 75739)
-- Name: historial_reserva historial_reserva_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.historial_reserva
    ADD CONSTRAINT historial_reserva_pkey PRIMARY KEY (historial_reserva_id);


--
-- TOC entry 6697 (class 2606 OID 63904)
-- Name: hospedaje hospedaje_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.hospedaje
    ADD CONSTRAINT hospedaje_pkey PRIMARY KEY (hospedaje_id);


--
-- TOC entry 7197 (class 2606 OID 75646)
-- Name: imagen_habitacion imagen_habitacion_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.imagen_habitacion
    ADD CONSTRAINT imagen_habitacion_pkey PRIMARY KEY (imagen_habitacion_id);


--
-- TOC entry 6679 (class 2606 OID 63818)
-- Name: lenceria lenceria_nombre_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.lenceria
    ADD CONSTRAINT lenceria_nombre_key UNIQUE (nombre);


--
-- TOC entry 6681 (class 2606 OID 63816)
-- Name: lenceria lenceria_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.lenceria
    ADD CONSTRAINT lenceria_pkey PRIMARY KEY (lenceria_id);


--
-- TOC entry 6734 (class 2606 OID 64136)
-- Name: mensaje mensaje_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.mensaje
    ADD CONSTRAINT mensaje_pkey PRIMARY KEY (mensaje_id);


--
-- TOC entry 6738 (class 2606 OID 64206)
-- Name: metodo_pago metodo_pago_codigo_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.metodo_pago
    ADD CONSTRAINT metodo_pago_codigo_key UNIQUE (codigo);


--
-- TOC entry 6740 (class 2606 OID 64204)
-- Name: metodo_pago metodo_pago_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.metodo_pago
    ADD CONSTRAINT metodo_pago_pkey PRIMARY KEY (metodo_pago_id);


--
-- TOC entry 6920 (class 2606 OID 65251)
-- Name: movimiento_cuenta movimiento_cuenta_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_pkey PRIMARY KEY (movimiento_cuenta_id);


--
-- TOC entry 6646 (class 2606 OID 63630)
-- Name: nivel nivel_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.nivel
    ADD CONSTRAINT nivel_pkey PRIMARY KEY (nivel_id);


--
-- TOC entry 6746 (class 2606 OID 64230)
-- Name: pago pago_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.pago
    ADD CONSTRAINT pago_pkey PRIMARY KEY (pago_id);


--
-- TOC entry 6712 (class 2606 OID 63997)
-- Name: persona_reserva persona_reserva_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.persona_reserva
    ADD CONSTRAINT persona_reserva_pkey PRIMARY KEY (persona_reserva_id);


--
-- TOC entry 6725 (class 2606 OID 64104)
-- Name: registro_persona registro_persona_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro_persona
    ADD CONSTRAINT registro_persona_pkey PRIMARY KEY (registro_persona_id);


--
-- TOC entry 6723 (class 2606 OID 64064)
-- Name: registro registro_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro
    ADD CONSTRAINT registro_pkey PRIMARY KEY (registro_id);


--
-- TOC entry 6707 (class 2606 OID 63968)
-- Name: reserva reserva_codigo_reserva_key; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.reserva
    ADD CONSTRAINT reserva_codigo_reserva_key UNIQUE (codigo_reserva);


--
-- TOC entry 6709 (class 2606 OID 63966)
-- Name: reserva reserva_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.reserva
    ADD CONSTRAINT reserva_pkey PRIMARY KEY (reserva_id);


--
-- TOC entry 6736 (class 2606 OID 64172)
-- Name: seguimiento_mensaje seguimiento_mensaje_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.seguimiento_mensaje
    ADD CONSTRAINT seguimiento_mensaje_pkey PRIMARY KEY (seguimiento_mensaje_id);


--
-- TOC entry 6913 (class 2606 OID 65189)
-- Name: servicio servicio_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.servicio
    ADD CONSTRAINT servicio_pkey PRIMARY KEY (servicio_id);


--
-- TOC entry 6664 (class 2606 OID 63729)
-- Name: tipo_servicio_habitacion tipo_servicio_habitacion_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.tipo_servicio_habitacion
    ADD CONSTRAINT tipo_servicio_habitacion_pkey PRIMARY KEY (tipo_servicio_habitacion_id);


--
-- TOC entry 6644 (class 2606 OID 63617)
-- Name: tipo_servicio tipo_servicio_pkey; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.tipo_servicio
    ADD CONSTRAINT tipo_servicio_pkey PRIMARY KEY (tipo_servicio_id);


--
-- TOC entry 6661 (class 2606 OID 63709)
-- Name: capacidad_grupo uq_capacidad_habitacion; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.capacidad_grupo
    ADD CONSTRAINT uq_capacidad_habitacion UNIQUE (capacidad_id, grupo_id);


--
-- TOC entry 6688 (class 2606 OID 63839)
-- Name: composicion_cama uq_composicion_cama; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.composicion_cama
    ADD CONSTRAINT uq_composicion_cama UNIQUE (cama_id, lenceria_id);


--
-- TOC entry 6693 (class 2606 OID 63865)
-- Name: config_habitacion_lenceria uq_config_habitacion_lenceria; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.config_habitacion_lenceria
    ADD CONSTRAINT uq_config_habitacion_lenceria UNIQUE (habitacion_id, lenceria_id);


--
-- TOC entry 6673 (class 2606 OID 75683)
-- Name: habitacion_cama uq_habitacion_cama; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama
    ADD CONSTRAINT uq_habitacion_cama UNIQUE (habitacion_id, cama_id, referencia);


--
-- TOC entry 7194 (class 2606 OID 67443)
-- Name: habitacion_grupo uq_habitacion_grupo; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_grupo
    ADD CONSTRAINT uq_habitacion_grupo UNIQUE (habitacion_id, grupo_id);


--
-- TOC entry 6700 (class 2606 OID 65418)
-- Name: hospedaje uq_hospedaje_id_habitacion; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.hospedaje
    ADD CONSTRAINT uq_hospedaje_id_habitacion UNIQUE (hospedaje_id, habitacion_id);


--
-- TOC entry 7200 (class 2606 OID 75648)
-- Name: imagen_habitacion uq_imagen_habitacion_orden; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.imagen_habitacion
    ADD CONSTRAINT uq_imagen_habitacion_orden UNIQUE (habitacion_id, orden);


--
-- TOC entry 6683 (class 2606 OID 75630)
-- Name: lenceria uq_lenceria_producto; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.lenceria
    ADD CONSTRAINT uq_lenceria_producto UNIQUE (producto_id);


--
-- TOC entry 6748 (class 2606 OID 64232)
-- Name: pago uq_pago_id_reserva; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.pago
    ADD CONSTRAINT uq_pago_id_reserva UNIQUE (pago_id, reserva_id);


--
-- TOC entry 6714 (class 2606 OID 63999)
-- Name: persona_reserva uq_persona_reserva; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.persona_reserva
    ADD CONSTRAINT uq_persona_reserva UNIQUE (reserva_id, persona_id);


--
-- TOC entry 6727 (class 2606 OID 64106)
-- Name: registro_persona uq_registro_persona; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro_persona
    ADD CONSTRAINT uq_registro_persona UNIQUE (registro_id, persona_id);


--
-- TOC entry 6666 (class 2606 OID 63731)
-- Name: tipo_servicio_habitacion uq_tipo_servicio_habitacion; Type: CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.tipo_servicio_habitacion
    ADD CONSTRAINT uq_tipo_servicio_habitacion UNIQUE (tipo_servicio_id, habitacion_id);


--
-- TOC entry 6599 (class 1259 OID 83949)
-- Name: idx_persona_apellidos_trgm; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX idx_persona_apellidos_trgm ON comun.persona USING gin (apellidos public.gin_trgm_ops) WHERE (estado = 'ACTIVO'::comun.enum_estado_persona);


--
-- TOC entry 6600 (class 1259 OID 83950)
-- Name: idx_persona_documento_trgm; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX idx_persona_documento_trgm ON comun.persona USING gin (numero_documento public.gin_trgm_ops) WHERE (estado = 'ACTIVO'::comun.enum_estado_persona);


--
-- TOC entry 6601 (class 1259 OID 83948)
-- Name: idx_persona_nombres_trgm; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX idx_persona_nombres_trgm ON comun.persona USING gin (nombres public.gin_trgm_ops) WHERE (estado = 'ACTIVO'::comun.enum_estado_persona);


--
-- TOC entry 6602 (class 1259 OID 83951)
-- Name: idx_persona_telefono_trgm; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX idx_persona_telefono_trgm ON comun.persona USING gin (telefono public.gin_trgm_ops) WHERE (estado = 'ACTIVO'::comun.enum_estado_persona);


--
-- TOC entry 7183 (class 1259 OID 67425)
-- Name: idx_recuperacion_password_expiracion; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX idx_recuperacion_password_expiracion ON comun.recuperacion_password USING btree (fecha_expiracion);


--
-- TOC entry 7184 (class 1259 OID 67424)
-- Name: idx_recuperacion_password_usuario; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX idx_recuperacion_password_usuario ON comun.recuperacion_password USING btree (usuario_id);


--
-- TOC entry 6610 (class 1259 OID 66153)
-- Name: ix_imagen_persona; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX ix_imagen_persona ON comun.imagen USING btree (persona_id);


--
-- TOC entry 6636 (class 1259 OID 66156)
-- Name: ix_rol_permiso_permiso; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX ix_rol_permiso_permiso ON comun.rol_permiso USING btree (permiso_id);


--
-- TOC entry 6617 (class 1259 OID 66154)
-- Name: ix_sesion_usuario_historial; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX ix_sesion_usuario_historial ON comun.sesion_usuario USING btree (usuario_id, created_at DESC);


--
-- TOC entry 6627 (class 1259 OID 66155)
-- Name: ix_usuario_rol_rol; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE INDEX ix_usuario_rol_rol ON comun.usuario_rol USING btree (rol_id);


--
-- TOC entry 6607 (class 1259 OID 66151)
-- Name: uq_persona_telefono; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE UNIQUE INDEX uq_persona_telefono ON comun.persona USING btree (telefono) WHERE (telefono IS NOT NULL);


--
-- TOC entry 6622 (class 1259 OID 66152)
-- Name: uq_sesion_usuario_activa; Type: INDEX; Schema: comun; Owner: postgres
--

CREATE UNIQUE INDEX uq_sesion_usuario_activa ON comun.sesion_usuario USING btree (usuario_id) WHERE (revocado_en IS NULL);


--
-- TOC entry 6993 (class 1259 OID 66257)
-- Name: ix_apertura_caja_usuario_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_apertura_caja_usuario_fecha ON contabilidad.apertura_caja USING btree (usuario_id, fecha_apertura DESC);


--
-- TOC entry 6971 (class 1259 OID 66255)
-- Name: ix_asiento_detalle_centro; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_asiento_detalle_centro ON contabilidad.asiento_detalle USING btree (centro_costo_id) WHERE (centro_costo_id IS NOT NULL);


--
-- TOC entry 6972 (class 1259 OID 66254)
-- Name: ix_asiento_detalle_cuenta; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_asiento_detalle_cuenta ON contabilidad.asiento_detalle USING btree (cuenta_id);


--
-- TOC entry 6965 (class 1259 OID 66253)
-- Name: ix_asiento_estado_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_asiento_estado_fecha ON contabilidad.asiento_contable USING btree (estado, fecha_contable);


--
-- TOC entry 6966 (class 1259 OID 66252)
-- Name: ix_asiento_periodo_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_asiento_periodo_fecha ON contabilidad.asiento_contable USING btree (periodo_id, fecha_contable);


--
-- TOC entry 7033 (class 1259 OID 66244)
-- Name: ix_auditoria_registro; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_auditoria_registro ON contabilidad.auditoria_contable USING btree (tabla_afectada, registro_id, fecha_accion DESC);


--
-- TOC entry 7034 (class 1259 OID 66245)
-- Name: ix_auditoria_usuario_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_auditoria_usuario_fecha ON contabilidad.auditoria_contable USING btree (usuario_id, fecha_accion DESC);


--
-- TOC entry 6952 (class 1259 OID 66248)
-- Name: ix_centro_costo_padre; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_centro_costo_padre ON contabilidad.centro_costo USING btree (centro_padre_id);


--
-- TOC entry 7026 (class 1259 OID 66266)
-- Name: ix_conciliacion_cuenta_periodo; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_conciliacion_cuenta_periodo ON contabilidad.conciliacion_bancaria USING btree (cuenta_bancaria_id, periodo_id);


--
-- TOC entry 7029 (class 1259 OID 66267)
-- Name: ix_conciliacion_detalle_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_conciliacion_detalle_fecha ON contabilidad.conciliacion_detalle USING btree (conciliacion_id, fecha_extracto);


--
-- TOC entry 7017 (class 1259 OID 66263)
-- Name: ix_gasto_categoria_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_gasto_categoria_fecha ON contabilidad.gasto USING btree (categoria_gasto_id, fecha_gasto DESC);


--
-- TOC entry 7018 (class 1259 OID 66264)
-- Name: ix_gasto_centro_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_gasto_centro_fecha ON contabilidad.gasto USING btree (centro_costo_id, fecha_gasto DESC) WHERE (centro_costo_id IS NOT NULL);


--
-- TOC entry 7023 (class 1259 OID 66265)
-- Name: ix_gasto_pago_gasto; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_gasto_pago_gasto ON contabilidad.gasto_pago USING btree (gasto_id);


--
-- TOC entry 6999 (class 1259 OID 66242)
-- Name: ix_movimiento_apertura; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_movimiento_apertura ON contabilidad.movimiento_tesoreria USING btree (apertura_id);


--
-- TOC entry 7000 (class 1259 OID 66260)
-- Name: ix_movimiento_cuenta_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_movimiento_cuenta_fecha ON contabilidad.movimiento_tesoreria USING btree (cuenta_tesoreria_id, fecha_movimiento DESC);


--
-- TOC entry 7001 (class 1259 OID 66261)
-- Name: ix_movimiento_estado_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_movimiento_estado_fecha ON contabilidad.movimiento_tesoreria USING btree (estado, fecha_movimiento DESC);


--
-- TOC entry 7002 (class 1259 OID 66262)
-- Name: ix_movimiento_metodo; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_movimiento_metodo ON contabilidad.movimiento_tesoreria USING btree (metodo_pago_id) WHERE (metodo_pago_id IS NOT NULL);


--
-- TOC entry 7003 (class 1259 OID 83854)
-- Name: ix_movimiento_tesoreria_fecha_cuenta; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_movimiento_tesoreria_fecha_cuenta ON contabilidad.movimiento_tesoreria USING btree (fecha_movimiento, cuenta_tesoreria_id);


--
-- TOC entry 6943 (class 1259 OID 66249)
-- Name: ix_periodo_estado; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_periodo_estado ON contabilidad.periodo_contable USING btree (estado);


--
-- TOC entry 6938 (class 1259 OID 66247)
-- Name: ix_plan_cuenta_padre; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_plan_cuenta_padre ON contabilidad.plan_cuenta USING btree (cuenta_padre_id);


--
-- TOC entry 6953 (class 1259 OID 66250)
-- Name: ix_regla_activa_tipo; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_regla_activa_tipo ON contabilidad.regla_contable USING btree (activo, tipo_operacion);


--
-- TOC entry 6958 (class 1259 OID 66251)
-- Name: ix_regla_detalle_cuenta; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_regla_detalle_cuenta ON contabilidad.regla_contable_detalle USING btree (cuenta_id);


--
-- TOC entry 6982 (class 1259 OID 66256)
-- Name: ix_tesoreria_cuenta_contable; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_tesoreria_cuenta_contable ON contabilidad.cuenta_tesoreria USING btree (cuenta_contable_id);


--
-- TOC entry 6995 (class 1259 OID 66259)
-- Name: ix_transferencia_destino_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_transferencia_destino_fecha ON contabilidad.transferencia USING btree (cuenta_destino_id, fecha_solicitud DESC);


--
-- TOC entry 6996 (class 1259 OID 66258)
-- Name: ix_transferencia_origen_fecha; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE INDEX ix_transferencia_origen_fecha ON contabilidad.transferencia USING btree (cuenta_origen_id, fecha_solicitud DESC);


--
-- TOC entry 6994 (class 1259 OID 66241)
-- Name: uq_apertura_caja_abierta; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE UNIQUE INDEX uq_apertura_caja_abierta ON contabilidad.apertura_caja USING btree (caja_id) WHERE (estado = 'ABIERTA'::contabilidad.estado_apertura_caja_enum);


--
-- TOC entry 6979 (class 1259 OID 66240)
-- Name: uq_apertura_contable_periodo; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE UNIQUE INDEX uq_apertura_contable_periodo ON contabilidad.apertura_contable USING btree (periodo_id);


--
-- TOC entry 7035 (class 1259 OID 66246)
-- Name: uq_auditoria_operacion; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE UNIQUE INDEX uq_auditoria_operacion ON contabilidad.auditoria_contable USING btree (identificador_operacion) WHERE (identificador_operacion IS NOT NULL);


--
-- TOC entry 7030 (class 1259 OID 66243)
-- Name: uq_conciliacion_movimiento; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE UNIQUE INDEX uq_conciliacion_movimiento ON contabilidad.conciliacion_detalle USING btree (movimiento_id) WHERE ((movimiento_id IS NOT NULL) AND (estado = 'CONCILIADO'::contabilidad.estado_conciliacion_detalle_enum));


--
-- TOC entry 7215 (class 1259 OID 83974)
-- Name: uq_configuracion_caja_una_activa; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE UNIQUE INDEX uq_configuracion_caja_una_activa ON contabilidad.configuracion_caja USING btree (activo) WHERE (activo = true);


--
-- TOC entry 7006 (class 1259 OID 83853)
-- Name: uq_movimiento_tesoreria_pago; Type: INDEX; Schema: contabilidad; Owner: postgres
--

CREATE UNIQUE INDEX uq_movimiento_tesoreria_pago ON contabilidad.movimiento_tesoreria USING btree (pago_id) WHERE (pago_id IS NOT NULL);


--
-- TOC entry 6820 (class 1259 OID 66219)
-- Name: ix_compra_estado_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_compra_estado_fecha ON inventario.compra USING btree (estado, fecha_compra DESC);


--
-- TOC entry 6821 (class 1259 OID 66218)
-- Name: ix_compra_proveedor_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_compra_proveedor_fecha ON inventario.compra USING btree (proveedor_id, fecha_compra DESC);


--
-- TOC entry 6893 (class 1259 OID 66237)
-- Name: ix_consumo_interno_almacen_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_consumo_interno_almacen_fecha ON inventario.consumo_interno USING btree (almacen_id, fecha_consumo DESC);


--
-- TOC entry 6894 (class 1259 OID 66238)
-- Name: ix_consumo_interno_estado; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_consumo_interno_estado ON inventario.consumo_interno USING btree (estado);


--
-- TOC entry 6824 (class 1259 OID 66220)
-- Name: ix_detalle_compra_producto; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_compra_producto ON inventario.detalle_compra USING btree (producto_id);


--
-- TOC entry 6899 (class 1259 OID 66239)
-- Name: ix_detalle_consumo_interno_producto; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_consumo_interno_producto ON inventario.detalle_consumo_interno USING btree (producto_id);


--
-- TOC entry 6848 (class 1259 OID 66226)
-- Name: ix_detalle_devolucion_recepcion; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_devolucion_recepcion ON inventario.detalle_devolucion_compra USING btree (detalle_recepcion_id);


--
-- TOC entry 6875 (class 1259 OID 66233)
-- Name: ix_detalle_inventario_producto; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_inventario_producto ON inventario.detalle_inventario USING btree (producto_id);


--
-- TOC entry 6802 (class 1259 OID 66214)
-- Name: ix_detalle_movimiento_producto; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_movimiento_producto ON inventario.detalle_movimiento USING btree (producto_id);


--
-- TOC entry 6835 (class 1259 OID 66223)
-- Name: ix_detalle_recepcion_detalle_compra; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_recepcion_detalle_compra ON inventario.detalle_recepcion_compra USING btree (detalle_compra_id);


--
-- TOC entry 6864 (class 1259 OID 66230)
-- Name: ix_detalle_transferencia_producto; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_transferencia_producto ON inventario.detalle_transferencia USING btree (producto_id);


--
-- TOC entry 6888 (class 1259 OID 66236)
-- Name: ix_detalle_venta_producto; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_detalle_venta_producto ON inventario.detalle_venta USING btree (producto_id);


--
-- TOC entry 6842 (class 1259 OID 66224)
-- Name: ix_devolucion_compra_compra_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_devolucion_compra_compra_fecha ON inventario.devolucion_compra USING btree (compra_id, fecha_devolucion DESC);


--
-- TOC entry 6843 (class 1259 OID 66225)
-- Name: ix_devolucion_compra_estado; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_devolucion_compra_estado ON inventario.devolucion_compra USING btree (estado);


--
-- TOC entry 6790 (class 1259 OID 66208)
-- Name: ix_existencia_almacen; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_existencia_almacen ON inventario.existencia USING btree (almacen_id);


--
-- TOC entry 6791 (class 1259 OID 66209)
-- Name: ix_existencia_producto; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_existencia_producto ON inventario.existencia USING btree (producto_id);


--
-- TOC entry 6871 (class 1259 OID 66231)
-- Name: ix_inventario_fisico_almacen_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_inventario_fisico_almacen_fecha ON inventario.inventario_fisico USING btree (almacen_id, fecha_inicio DESC);


--
-- TOC entry 6872 (class 1259 OID 66232)
-- Name: ix_inventario_fisico_estado; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_inventario_fisico_estado ON inventario.inventario_fisico USING btree (estado);


--
-- TOC entry 6805 (class 1259 OID 66215)
-- Name: ix_lote_producto_vencimiento; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_lote_producto_vencimiento ON inventario.lote_producto USING btree (producto_id, fecha_vencimiento);


--
-- TOC entry 6794 (class 1259 OID 66210)
-- Name: ix_movimiento_almacen_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_movimiento_almacen_fecha ON inventario.movimiento_inventario USING btree (almacen_id, fecha_movimiento DESC);


--
-- TOC entry 6795 (class 1259 OID 66211)
-- Name: ix_movimiento_estado_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_movimiento_estado_fecha ON inventario.movimiento_inventario USING btree (estado, fecha_movimiento DESC);


--
-- TOC entry 6810 (class 1259 OID 66216)
-- Name: ix_movimiento_lote_lote; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_movimiento_lote_lote ON inventario.movimiento_lote USING btree (lote_id);


--
-- TOC entry 6796 (class 1259 OID 66212)
-- Name: ix_movimiento_tipo_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_movimiento_tipo_fecha ON inventario.movimiento_inventario USING btree (tipo_movimiento, fecha_movimiento DESC);


--
-- TOC entry 6797 (class 1259 OID 66213)
-- Name: ix_movimiento_usuario; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_movimiento_usuario ON inventario.movimiento_inventario USING btree (usuario_id) WHERE (usuario_id IS NOT NULL);


--
-- TOC entry 6776 (class 1259 OID 66204)
-- Name: ix_producto_categoria; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_producto_categoria ON inventario.producto USING btree (categoria_id);


--
-- TOC entry 6777 (class 1259 OID 66207)
-- Name: ix_producto_estado; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_producto_estado ON inventario.producto USING btree (estado) WHERE (estado = true);


--
-- TOC entry 6778 (class 1259 OID 66206)
-- Name: ix_producto_nombre; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_producto_nombre ON inventario.producto USING btree (nombre);


--
-- TOC entry 6779 (class 1259 OID 66205)
-- Name: ix_producto_unidad; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_producto_unidad ON inventario.producto USING btree (unidad_id);


--
-- TOC entry 6815 (class 1259 OID 66217)
-- Name: ix_proveedor_nombre; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_proveedor_nombre ON inventario.proveedor USING btree (nombre);


--
-- TOC entry 6825 (class 1259 OID 66221)
-- Name: ix_recepcion_compra_compra_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_recepcion_compra_compra_fecha ON inventario.recepcion_compra USING btree (compra_id, fecha_recepcion DESC);


--
-- TOC entry 6826 (class 1259 OID 66222)
-- Name: ix_recepcion_compra_estado; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_recepcion_compra_estado ON inventario.recepcion_compra USING btree (estado);


--
-- TOC entry 6849 (class 1259 OID 66228)
-- Name: ix_transferencia_destino_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_transferencia_destino_fecha ON inventario.transferencia USING btree (id_almacen_destino, fecha_transferencia DESC);


--
-- TOC entry 6850 (class 1259 OID 66229)
-- Name: ix_transferencia_estado; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_transferencia_estado ON inventario.transferencia USING btree (estado);


--
-- TOC entry 6851 (class 1259 OID 66227)
-- Name: ix_transferencia_origen_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_transferencia_origen_fecha ON inventario.transferencia USING btree (id_almacen_origen, fecha_transferencia DESC);


--
-- TOC entry 6878 (class 1259 OID 66234)
-- Name: ix_venta_almacen_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_venta_almacen_fecha ON inventario.venta USING btree (almacen_id, fecha_venta DESC);


--
-- TOC entry 6879 (class 1259 OID 66235)
-- Name: ix_venta_estado_fecha; Type: INDEX; Schema: inventario; Owner: postgres
--

CREATE INDEX ix_venta_estado_fecha ON inventario.venta USING btree (estado, fecha_venta DESC);


--
-- TOC entry 7095 (class 1259 OID 66767)
-- Name: ix_aplicacion_lavado_detalle; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_aplicacion_lavado_detalle ON limpieza.aplicacion_lavado USING btree (detalle_lavado_id, inicio);


--
-- TOC entry 7043 (class 1259 OID 66752)
-- Name: ix_detalle_gobernancia_habitacion; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_detalle_gobernancia_habitacion ON limpieza.detalle_gobernancia USING btree (habitacion_id);


--
-- TOC entry 7044 (class 1259 OID 66760)
-- Name: ix_detalle_gobernancia_registro; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_detalle_gobernancia_registro ON limpieza.detalle_gobernancia USING btree (registro_id);


--
-- TOC entry 7082 (class 1259 OID 66766)
-- Name: ix_detalle_lavado_lavado; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_detalle_lavado_lavado ON limpieza.detalle_lavado USING btree (lavado_id);


--
-- TOC entry 7069 (class 1259 OID 66755)
-- Name: ix_existencias_lenceria_tipo_estado; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_existencias_lenceria_tipo_estado ON limpieza.existencias_lenceria USING btree (lenceria_id, estado);


--
-- TOC entry 7038 (class 1259 OID 66751)
-- Name: ix_gobernancia_fecha_estado; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_gobernancia_fecha_estado ON limpieza.gobernancia USING btree (fecha_reporte, estado);


--
-- TOC entry 7098 (class 1259 OID 66758)
-- Name: ix_incidencia_estado_prioridad; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_incidencia_estado_prioridad ON limpieza.incidencia_habitacion USING btree (estado, prioridad);


--
-- TOC entry 7072 (class 1259 OID 66757)
-- Name: ix_lavado_estado_fecha; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_lavado_estado_fecha ON limpieza.lavado USING btree (estado, fecha_solicitud);


--
-- TOC entry 7054 (class 1259 OID 66762)
-- Name: ix_limpieza_habitacion_estado; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_limpieza_habitacion_estado ON limpieza.limpieza_habitacion USING btree (estado, inicio);


--
-- TOC entry 7099 (class 1259 OID 66759)
-- Name: ix_mantenimiento_tecnico_estado; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_mantenimiento_tecnico_estado ON limpieza.tarea_mantenimiento USING btree (tecnico_usuario_id, estado);


--
-- TOC entry 7075 (class 1259 OID 66756)
-- Name: ix_movimiento_lenceria_fecha; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_movimiento_lenceria_fecha ON limpieza.movimiento_lenceria USING btree (fecha_movimiento);


--
-- TOC entry 7076 (class 1259 OID 66764)
-- Name: ix_movimiento_lenceria_habitacion; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_movimiento_lenceria_habitacion ON limpieza.movimiento_lenceria USING btree (habitacion_id, fecha_movimiento);


--
-- TOC entry 7077 (class 1259 OID 66765)
-- Name: ix_movimiento_lenceria_lavado; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_movimiento_lenceria_lavado ON limpieza.movimiento_lenceria USING btree (lavado_id);


--
-- TOC entry 7051 (class 1259 OID 66754)
-- Name: ix_seguimiento_tarea_fecha; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_seguimiento_tarea_fecha ON limpieza.seguimiento_tarea USING btree (tarea_personal_id, fecha_accion);


--
-- TOC entry 7100 (class 1259 OID 66768)
-- Name: ix_tarea_mantenimiento_incidencia; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_tarea_mantenimiento_incidencia ON limpieza.tarea_mantenimiento USING btree (incidencia_habitacion_id);


--
-- TOC entry 7047 (class 1259 OID 66753)
-- Name: ix_tarea_panel_movil; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_tarea_panel_movil ON limpieza.tarea_personal USING btree (estado, asignado_a_usuario_id, fecha_programada) WHERE (visible_movil = true);


--
-- TOC entry 7048 (class 1259 OID 66761)
-- Name: ix_tarea_personal_habitacion; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_tarea_personal_habitacion ON limpieza.tarea_personal USING btree (habitacion_id, estado);


--
-- TOC entry 7059 (class 1259 OID 66763)
-- Name: ix_verificacion_limpieza_fecha; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE INDEX ix_verificacion_limpieza_fecha ON limpieza.verificacion_limpieza USING btree (limpieza_habitacion_id, fecha_verificacion);


--
-- TOC entry 7066 (class 1259 OID 75623)
-- Name: uq_almacen_lenceria_almacen_id; Type: INDEX; Schema: limpieza; Owner: postgres
--

CREATE UNIQUE INDEX uq_almacen_lenceria_almacen_id ON limpieza.almacen_lenceria USING btree (almacen_id) WHERE (almacen_id IS NOT NULL);


--
-- TOC entry 7138 (class 1259 OID 67014)
-- Name: ix_asistencia_empleado_fecha; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_asistencia_empleado_fecha ON planillas.asistencia USING btree (empleado_id, fecha);


--
-- TOC entry 7139 (class 1259 OID 67390)
-- Name: ix_asistencia_turno_fecha; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_asistencia_turno_fecha ON planillas.asistencia USING btree (turno_programado_id, fecha);


--
-- TOC entry 7162 (class 1259 OID 67205)
-- Name: ix_detalle_concepto_estado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_detalle_concepto_estado ON planillas.detalle_concepto_planilla USING btree (detalle_planilla_id, estado_aprobacion, aplicado);


--
-- TOC entry 7156 (class 1259 OID 67316)
-- Name: ix_detalle_planilla_empleado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_detalle_planilla_empleado ON planillas.detalle_planilla USING btree (empleado_id);


--
-- TOC entry 7157 (class 1259 OID 67391)
-- Name: ix_detalle_planilla_periodo; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_detalle_planilla_periodo ON planillas.detalle_planilla USING btree (periodo_planilla_id);


--
-- TOC entry 7113 (class 1259 OID 67388)
-- Name: ix_empleado_codigo; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_empleado_codigo ON planillas.empleado USING btree (codigo_empleado);


--
-- TOC entry 7114 (class 1259 OID 67314)
-- Name: ix_empleado_estado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_empleado_estado ON planillas.empleado USING btree (estado);


--
-- TOC entry 7144 (class 1259 OID 67317)
-- Name: ix_feriado_fecha_activo; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_feriado_fecha_activo ON planillas.feriado USING btree (fecha) WHERE (activo = true);


--
-- TOC entry 7165 (class 1259 OID 67232)
-- Name: ix_historial_concepto_fecha; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_historial_concepto_fecha ON planillas.historial_concepto_planilla USING btree (detalle_concepto_planilla_id, fecha_accion);


--
-- TOC entry 7177 (class 1259 OID 67347)
-- Name: ix_historial_salarial_vigencia; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_historial_salarial_vigencia ON planillas.historial_salarial USING btree (empleado_id, vigente_desde, vigente_hasta);


--
-- TOC entry 7179 (class 1259 OID 67386)
-- Name: ix_novedad_empleado_fechas; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_novedad_empleado_fechas ON planillas.novedad_empleado USING btree (empleado_id, fecha_inicio, fecha_fin);


--
-- TOC entry 7180 (class 1259 OID 67387)
-- Name: ix_novedad_estado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_novedad_estado ON planillas.novedad_empleado USING btree (estado, tipo);


--
-- TOC entry 7168 (class 1259 OID 67318)
-- Name: ix_pago_planilla_detalle; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_pago_planilla_detalle ON planillas.pago_planilla USING btree (detalle_planilla_id, estado);


--
-- TOC entry 7169 (class 1259 OID 67392)
-- Name: ix_pago_planilla_detalle_estado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_pago_planilla_detalle_estado ON planillas.pago_planilla USING btree (detalle_planilla_id, estado);


--
-- TOC entry 7170 (class 1259 OID 67393)
-- Name: ix_pago_planilla_tesoreria; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_pago_planilla_tesoreria ON planillas.pago_planilla USING btree (movimiento_tesoreria_id);


--
-- TOC entry 7118 (class 1259 OID 66878)
-- Name: ix_parametro_remuneracion_busqueda; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_parametro_remuneracion_busqueda ON planillas.parametro_remuneracion USING btree (codigo, vigente_desde, vigente_hasta);


--
-- TOC entry 7149 (class 1259 OID 67315)
-- Name: ix_periodo_planilla_estado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_periodo_planilla_estado ON planillas.periodo_planilla USING btree (estado, anio, mes);


--
-- TOC entry 7125 (class 1259 OID 66938)
-- Name: ix_programacion_semanal_empleado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_programacion_semanal_empleado ON planillas.programacion_semanal USING btree (empleado_id, dia_semana, vigente_desde, vigente_hasta);


--
-- TOC entry 7115 (class 1259 OID 66851)
-- Name: ix_tarifa_empleado_vigencia; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_tarifa_empleado_vigencia ON planillas.tarifa_remuneracion USING btree (empleado_id, vigente_desde, vigente_hasta);


--
-- TOC entry 7128 (class 1259 OID 67389)
-- Name: ix_turno_empleado_fecha; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_turno_empleado_fecha ON planillas.turno_programado USING btree (empleado_id, fecha);


--
-- TOC entry 7129 (class 1259 OID 66978)
-- Name: ix_turno_fecha_empleado; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE INDEX ix_turno_fecha_empleado ON planillas.turno_programado USING btree (fecha, empleado_id);


--
-- TOC entry 7178 (class 1259 OID 67346)
-- Name: uq_historial_salarial_actual; Type: INDEX; Schema: planillas; Owner: postgres
--

CREATE UNIQUE INDEX uq_historial_salarial_actual ON planillas.historial_salarial USING btree (empleado_id) WHERE (vigente_hasta IS NULL);


--
-- TOC entry 7191 (class 1259 OID 67455)
-- Name: idx_habitacion_grupo_grupo; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX idx_habitacion_grupo_grupo ON recepcion.habitacion_grupo USING btree (grupo_id);


--
-- TOC entry 7192 (class 1259 OID 67454)
-- Name: idx_habitacion_grupo_habitacion; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX idx_habitacion_grupo_habitacion ON recepcion.habitacion_grupo USING btree (habitacion_id);


--
-- TOC entry 6758 (class 1259 OID 66181)
-- Name: ix_anticipo_reserva; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_anticipo_reserva ON recepcion.anticipo USING btree (reserva_id);


--
-- TOC entry 6929 (class 1259 OID 66194)
-- Name: ix_aplicacion_anticipo_anticipo; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_aplicacion_anticipo_anticipo ON recepcion.aplicacion_anticipo USING btree (anticipo_id);


--
-- TOC entry 6930 (class 1259 OID 66195)
-- Name: ix_aplicacion_anticipo_movimiento; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_aplicacion_anticipo_movimiento ON recepcion.aplicacion_anticipo USING btree (movimiento_cuenta_id);


--
-- TOC entry 6925 (class 1259 OID 66193)
-- Name: ix_aplicacion_pago_movimiento; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_aplicacion_pago_movimiento ON recepcion.aplicacion_pago USING btree (movimiento_cuenta_id);


--
-- TOC entry 6926 (class 1259 OID 66192)
-- Name: ix_aplicacion_pago_pago; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_aplicacion_pago_pago ON recepcion.aplicacion_pago USING btree (pago_id);


--
-- TOC entry 6659 (class 1259 OID 66159)
-- Name: ix_capacidad_grupo_grupo; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_capacidad_grupo_grupo ON recepcion.capacidad_grupo USING btree (grupo_id);


--
-- TOC entry 6904 (class 1259 OID 66185)
-- Name: ix_comanda_registro_fecha; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_comanda_registro_fecha ON recepcion.comanda USING btree (registro_id, fecha_hora DESC);


--
-- TOC entry 6686 (class 1259 OID 66162)
-- Name: ix_composicion_cama_lenceria; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_composicion_cama_lenceria ON recepcion.composicion_cama USING btree (lenceria_id);


--
-- TOC entry 6691 (class 1259 OID 66163)
-- Name: ix_config_habitacion_lenceria_lenceria; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_config_habitacion_lenceria_lenceria ON recepcion.config_habitacion_lenceria USING btree (lenceria_id);


--
-- TOC entry 6909 (class 1259 OID 66186)
-- Name: ix_detalle_comanda_comanda; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_comanda_comanda ON recepcion.detalle_comanda USING btree (comanda_id);


--
-- TOC entry 6933 (class 1259 OID 66198)
-- Name: ix_detalle_devolucion_anticipo; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_devolucion_anticipo ON recepcion.detalle_devolucion USING btree (anticipo_id) WHERE (anticipo_id IS NOT NULL);


--
-- TOC entry 6934 (class 1259 OID 66200)
-- Name: ix_detalle_devolucion_aplicacion_anticipo; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_devolucion_aplicacion_anticipo ON recepcion.detalle_devolucion USING btree (aplicacion_anticipo_id) WHERE (aplicacion_anticipo_id IS NOT NULL);


--
-- TOC entry 6935 (class 1259 OID 66199)
-- Name: ix_detalle_devolucion_aplicacion_pago; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_devolucion_aplicacion_pago ON recepcion.detalle_devolucion USING btree (aplicacion_pago_id) WHERE (aplicacion_pago_id IS NOT NULL);


--
-- TOC entry 6936 (class 1259 OID 66196)
-- Name: ix_detalle_devolucion_devolucion; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_devolucion_devolucion ON recepcion.detalle_devolucion USING btree (devolucion_id);


--
-- TOC entry 6937 (class 1259 OID 66197)
-- Name: ix_detalle_devolucion_pago; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_devolucion_pago ON recepcion.detalle_devolucion USING btree (pago_id) WHERE (pago_id IS NOT NULL);


--
-- TOC entry 6753 (class 1259 OID 66180)
-- Name: ix_detalle_pago_pago; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_pago_pago ON recepcion.detalle_pago USING btree (pago_id);


--
-- TOC entry 6916 (class 1259 OID 66189)
-- Name: ix_detalle_servicio_servicio; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_detalle_servicio_servicio ON recepcion.detalle_servicio USING btree (servicio_id);


--
-- TOC entry 6763 (class 1259 OID 66184)
-- Name: ix_devolucion_estado_fecha; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_devolucion_estado_fecha ON recepcion.devolucion USING btree (estado, fecha_solicitud DESC);


--
-- TOC entry 6764 (class 1259 OID 66182)
-- Name: ix_devolucion_registro; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_devolucion_registro ON recepcion.devolucion USING btree (registro_id) WHERE (registro_id IS NOT NULL);


--
-- TOC entry 6765 (class 1259 OID 66183)
-- Name: ix_devolucion_reserva; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_devolucion_reserva ON recepcion.devolucion USING btree (reserva_id) WHERE (reserva_id IS NOT NULL);


--
-- TOC entry 6671 (class 1259 OID 66161)
-- Name: ix_habitacion_cama_cama; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_habitacion_cama_cama ON recepcion.habitacion_cama USING btree (cama_id);


--
-- TOC entry 6653 (class 1259 OID 66157)
-- Name: ix_habitacion_categoria; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_habitacion_categoria ON recepcion.habitacion USING btree (categoria_id);


--
-- TOC entry 6654 (class 1259 OID 66158)
-- Name: ix_habitacion_nivel; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_habitacion_nivel ON recepcion.habitacion USING btree (nivel_id);


--
-- TOC entry 7209 (class 1259 OID 75750)
-- Name: ix_historial_reserva_fecha; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_historial_reserva_fecha ON recepcion.historial_reserva USING btree (reserva_id, fecha_accion DESC);


--
-- TOC entry 7210 (class 1259 OID 75751)
-- Name: ix_historial_reserva_usuario; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_historial_reserva_usuario ON recepcion.historial_reserva USING btree (usuario_id, fecha_accion DESC);


--
-- TOC entry 6698 (class 1259 OID 66164)
-- Name: ix_hospedaje_habitacion_periodo_activo; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_hospedaje_habitacion_periodo_activo ON recepcion.hospedaje USING btree (habitacion_id, fecha_inicial, fecha_final) WHERE (estado = ANY (ARRAY['INICIADO'::recepcion.enum_estado_hospedaje, 'BLOQUEADO'::recepcion.enum_estado_hospedaje]));


--
-- TOC entry 7198 (class 1259 OID 75654)
-- Name: ix_imagen_habitacion_habitacion; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_imagen_habitacion_habitacion ON recepcion.imagen_habitacion USING btree (habitacion_id);


--
-- TOC entry 6729 (class 1259 OID 66173)
-- Name: ix_mensaje_persona_origen; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_mensaje_persona_origen ON recepcion.mensaje USING btree (persona_origen_id) WHERE (persona_origen_id IS NOT NULL);


--
-- TOC entry 6730 (class 1259 OID 66170)
-- Name: ix_mensaje_registro; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_mensaje_registro ON recepcion.mensaje USING btree (registro_id) WHERE (registro_id IS NOT NULL);


--
-- TOC entry 6731 (class 1259 OID 66171)
-- Name: ix_mensaje_reserva; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_mensaje_reserva ON recepcion.mensaje USING btree (reserva_id) WHERE (reserva_id IS NOT NULL);


--
-- TOC entry 6732 (class 1259 OID 66172)
-- Name: ix_mensaje_usuario_origen; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_mensaje_usuario_origen ON recepcion.mensaje USING btree (usuario_origen_id) WHERE (usuario_origen_id IS NOT NULL);


--
-- TOC entry 6917 (class 1259 OID 66191)
-- Name: ix_movimiento_cuenta_pago; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_movimiento_cuenta_pago ON recepcion.movimiento_cuenta USING btree (pago_id) WHERE (pago_id IS NOT NULL);


--
-- TOC entry 6918 (class 1259 OID 66190)
-- Name: ix_movimiento_cuenta_registro_fecha; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_movimiento_cuenta_registro_fecha ON recepcion.movimiento_cuenta USING btree (registro_id, fecha_movimiento, movimiento_cuenta_id);


--
-- TOC entry 6741 (class 1259 OID 66177)
-- Name: ix_pago_metodo_pago; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_pago_metodo_pago ON recepcion.pago USING btree (metodo_pago_id);


--
-- TOC entry 6742 (class 1259 OID 66174)
-- Name: ix_pago_registro; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_pago_registro ON recepcion.pago USING btree (registro_id) WHERE (registro_id IS NOT NULL);


--
-- TOC entry 6743 (class 1259 OID 66175)
-- Name: ix_pago_reserva; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_pago_reserva ON recepcion.pago USING btree (reserva_id) WHERE (reserva_id IS NOT NULL);


--
-- TOC entry 6744 (class 1259 OID 66176)
-- Name: ix_pago_usuario; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_pago_usuario ON recepcion.pago USING btree (usuario_id);


--
-- TOC entry 6710 (class 1259 OID 66167)
-- Name: ix_persona_reserva_persona; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_persona_reserva_persona ON recepcion.persona_reserva USING btree (persona_id);


--
-- TOC entry 6720 (class 1259 OID 66168)
-- Name: ix_registro_hospedaje; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_registro_hospedaje ON recepcion.registro USING btree (hospedaje_id);


--
-- TOC entry 6721 (class 1259 OID 66169)
-- Name: ix_registro_reserva; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_registro_reserva ON recepcion.registro USING btree (reserva_id) WHERE (reserva_id IS NOT NULL);


--
-- TOC entry 6703 (class 1259 OID 75724)
-- Name: ix_reserva_grupo; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_reserva_grupo ON recepcion.reserva USING btree (grupo_reserva_id) WHERE (grupo_reserva_id IS NOT NULL);


--
-- TOC entry 6704 (class 1259 OID 66166)
-- Name: ix_reserva_habitacion; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_reserva_habitacion ON recepcion.reserva USING btree (habitacion_id);


--
-- TOC entry 6705 (class 1259 OID 66165)
-- Name: ix_reserva_hospedaje; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_reserva_hospedaje ON recepcion.reserva USING btree (hospedaje_id);


--
-- TOC entry 6910 (class 1259 OID 66187)
-- Name: ix_servicio_registro_fecha; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_servicio_registro_fecha ON recepcion.servicio USING btree (registro_id, fecha_servicio DESC);


--
-- TOC entry 6911 (class 1259 OID 66188)
-- Name: ix_servicio_tipo_servicio; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_servicio_tipo_servicio ON recepcion.servicio USING btree (tipo_servicio_id);


--
-- TOC entry 6662 (class 1259 OID 66160)
-- Name: ix_tipo_servicio_habitacion_habitacion; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE INDEX ix_tipo_servicio_habitacion_habitacion ON recepcion.tipo_servicio_habitacion USING btree (habitacion_id);


--
-- TOC entry 7195 (class 1259 OID 67456)
-- Name: uq_habitacion_grupo_prioridad; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE UNIQUE INDEX uq_habitacion_grupo_prioridad ON recepcion.habitacion_grupo USING btree (habitacion_id) WHERE (prioridad = true);


--
-- TOC entry 6921 (class 1259 OID 66150)
-- Name: uq_movimiento_cuenta_comanda; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE UNIQUE INDEX uq_movimiento_cuenta_comanda ON recepcion.movimiento_cuenta USING btree (comanda_id) WHERE (comanda_id IS NOT NULL);


--
-- TOC entry 6922 (class 1259 OID 66201)
-- Name: uq_movimiento_cuenta_devolucion; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE UNIQUE INDEX uq_movimiento_cuenta_devolucion ON recepcion.movimiento_cuenta USING btree (devolucion_id) WHERE (devolucion_id IS NOT NULL);


--
-- TOC entry 6749 (class 1259 OID 66178)
-- Name: uq_pago_numero_registro; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE UNIQUE INDEX uq_pago_numero_registro ON recepcion.pago USING btree (registro_id, numero_pago) WHERE (registro_id IS NOT NULL);


--
-- TOC entry 6750 (class 1259 OID 66179)
-- Name: uq_pago_numero_reserva; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE UNIQUE INDEX uq_pago_numero_reserva ON recepcion.pago USING btree (reserva_id, numero_pago) WHERE (reserva_id IS NOT NULL);


--
-- TOC entry 6715 (class 1259 OID 66202)
-- Name: uq_persona_reserva_titular; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE UNIQUE INDEX uq_persona_reserva_titular ON recepcion.persona_reserva USING btree (reserva_id) WHERE (es_titular = true);


--
-- TOC entry 6728 (class 1259 OID 66203)
-- Name: uq_registro_persona_titular; Type: INDEX; Schema: recepcion; Owner: postgres
--

CREATE UNIQUE INDEX uq_registro_persona_titular ON recepcion.registro_persona USING btree (registro_id) WHERE (es_titular = true);


--
-- TOC entry 7514 (class 2620 OID 66132)
-- Name: apertura_caja trg_apertura_caja_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_apertura_caja_updated_at BEFORE UPDATE ON contabilidad.apertura_caja FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7504 (class 2620 OID 66128)
-- Name: asiento_contable trg_asiento_contable_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_asiento_contable_updated_at BEFORE UPDATE ON contabilidad.asiento_contable FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7518 (class 2620 OID 66149)
-- Name: auditoria_contable trg_auditoria_inmutable; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_auditoria_inmutable BEFORE DELETE OR UPDATE ON contabilidad.auditoria_contable FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_auditoria_solo_insert();


--
-- TOC entry 7509 (class 2620 OID 66130)
-- Name: caja trg_caja_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_caja_updated_at BEFORE UPDATE ON contabilidad.caja FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7501 (class 2620 OID 66125)
-- Name: centro_costo trg_centro_costo_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_centro_costo_updated_at BEFORE UPDATE ON contabilidad.centro_costo FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7511 (class 2620 OID 66131)
-- Name: cuenta_bancaria trg_cuenta_bancaria_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_cuenta_bancaria_updated_at BEFORE UPDATE ON contabilidad.cuenta_bancaria FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7507 (class 2620 OID 66129)
-- Name: cuenta_tesoreria trg_cuenta_tesoreria_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_cuenta_tesoreria_updated_at BEFORE UPDATE ON contabilidad.cuenta_tesoreria FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7516 (class 2620 OID 66134)
-- Name: movimiento_tesoreria trg_movimiento_tesoreria_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_movimiento_tesoreria_updated_at BEFORE UPDATE ON contabilidad.movimiento_tesoreria FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7500 (class 2620 OID 66124)
-- Name: periodo_contable trg_periodo_contable_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_periodo_contable_updated_at BEFORE UPDATE ON contabilidad.periodo_contable FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7499 (class 2620 OID 66123)
-- Name: plan_cuenta trg_plan_cuenta_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_plan_cuenta_updated_at BEFORE UPDATE ON contabilidad.plan_cuenta FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7505 (class 2620 OID 66145)
-- Name: asiento_contable trg_proteger_asiento; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_proteger_asiento BEFORE DELETE OR UPDATE ON contabilidad.asiento_contable FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_proteger_asiento_contabilizado();


--
-- TOC entry 7506 (class 2620 OID 66147)
-- Name: asiento_detalle trg_proteger_detalle_asiento; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_proteger_detalle_asiento BEFORE INSERT OR DELETE OR UPDATE ON contabilidad.asiento_detalle FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_proteger_detalle_asiento_contabilizado();


--
-- TOC entry 7503 (class 2620 OID 66127)
-- Name: regla_contable_detalle trg_regla_contable_detalle_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_regla_contable_detalle_updated_at BEFORE UPDATE ON contabilidad.regla_contable_detalle FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7502 (class 2620 OID 66126)
-- Name: regla_contable trg_regla_contable_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_regla_contable_updated_at BEFORE UPDATE ON contabilidad.regla_contable FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7515 (class 2620 OID 66133)
-- Name: transferencia trg_transferencia_updated_at; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_transferencia_updated_at BEFORE UPDATE ON contabilidad.transferencia FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_actualizar_updated_at();


--
-- TOC entry 7512 (class 2620 OID 66139)
-- Name: cuenta_bancaria trg_validar_banco_tipo; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_validar_banco_tipo BEFORE INSERT OR UPDATE OF cuenta_tesoreria_id ON contabilidad.cuenta_bancaria FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_validar_especializacion_tesoreria();


--
-- TOC entry 7510 (class 2620 OID 66138)
-- Name: caja trg_validar_caja_tipo; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_validar_caja_tipo BEFORE INSERT OR UPDATE OF cuenta_tesoreria_id ON contabilidad.caja FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_validar_especializacion_tesoreria();


--
-- TOC entry 7508 (class 2620 OID 66136)
-- Name: cuenta_tesoreria trg_validar_cuenta_tesoreria; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_validar_cuenta_tesoreria BEFORE INSERT OR UPDATE OF cuenta_contable_id ON contabilidad.cuenta_tesoreria FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_validar_cuenta_tesoreria();


--
-- TOC entry 7513 (class 2620 OID 66141)
-- Name: cuenta_bancaria trg_validar_moneda_bancaria; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_validar_moneda_bancaria BEFORE INSERT OR UPDATE OF cuenta_tesoreria_id, moneda ON contabilidad.cuenta_bancaria FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_validar_moneda_bancaria();


--
-- TOC entry 7517 (class 2620 OID 66143)
-- Name: movimiento_tesoreria trg_validar_movimiento_tesoreria; Type: TRIGGER; Schema: contabilidad; Owner: postgres
--

CREATE TRIGGER trg_validar_movimiento_tesoreria BEFORE INSERT OR UPDATE OF cuenta_tesoreria_id, metodo_pago_id, apertura_id, estado, referencia ON contabilidad.movimiento_tesoreria FOR EACH ROW EXECUTE FUNCTION contabilidad.fn_validar_movimiento_tesoreria();


--
-- TOC entry 7216 (class 2606 OID 63453)
-- Name: imagen imagen_persona_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.imagen
    ADD CONSTRAINT imagen_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES comun.persona(persona_id) ON DELETE CASCADE;


--
-- TOC entry 7488 (class 2606 OID 67419)
-- Name: recuperacion_password recuperacion_password_usuario_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.recuperacion_password
    ADD CONSTRAINT recuperacion_password_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON DELETE CASCADE;


--
-- TOC entry 7221 (class 2606 OID 63583)
-- Name: rol_permiso rol_permiso_permiso_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol_permiso
    ADD CONSTRAINT rol_permiso_permiso_id_fkey FOREIGN KEY (permiso_id) REFERENCES comun.permiso(permiso_id);


--
-- TOC entry 7222 (class 2606 OID 63578)
-- Name: rol_permiso rol_permiso_rol_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.rol_permiso
    ADD CONSTRAINT rol_permiso_rol_id_fkey FOREIGN KEY (rol_id) REFERENCES comun.rol(rol_id) ON DELETE CASCADE;


--
-- TOC entry 7218 (class 2606 OID 63500)
-- Name: sesion_usuario sesion_usuario_usuario_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.sesion_usuario
    ADD CONSTRAINT sesion_usuario_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON DELETE CASCADE;


--
-- TOC entry 7217 (class 2606 OID 63480)
-- Name: usuario usuario_persona_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario
    ADD CONSTRAINT usuario_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES comun.persona(persona_id);


--
-- TOC entry 7219 (class 2606 OID 63540)
-- Name: usuario_rol usuario_rol_rol_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario_rol
    ADD CONSTRAINT usuario_rol_rol_id_fkey FOREIGN KEY (rol_id) REFERENCES comun.rol(rol_id);


--
-- TOC entry 7220 (class 2606 OID 63535)
-- Name: usuario_rol usuario_rol_usuario_id_fkey; Type: FK CONSTRAINT; Schema: comun; Owner: postgres
--

ALTER TABLE ONLY comun.usuario_rol
    ADD CONSTRAINT usuario_rol_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON DELETE CASCADE;


--
-- TOC entry 7378 (class 2606 OID 65820)
-- Name: apertura_caja apertura_caja_apertura_anterior_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_caja
    ADD CONSTRAINT apertura_caja_apertura_anterior_id_fkey FOREIGN KEY (apertura_anterior_id) REFERENCES contabilidad.apertura_caja(apertura_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7379 (class 2606 OID 65805)
-- Name: apertura_caja apertura_caja_caja_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_caja
    ADD CONSTRAINT apertura_caja_caja_id_fkey FOREIGN KEY (caja_id) REFERENCES contabilidad.caja(caja_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7380 (class 2606 OID 83975)
-- Name: apertura_caja apertura_caja_cuenta_bancaria_qr_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_caja
    ADD CONSTRAINT apertura_caja_cuenta_bancaria_qr_id_fkey FOREIGN KEY (cuenta_bancaria_qr_id) REFERENCES contabilidad.cuenta_bancaria(cuenta_bancaria_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7381 (class 2606 OID 65815)
-- Name: apertura_caja apertura_caja_usuario_entrega_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_caja
    ADD CONSTRAINT apertura_caja_usuario_entrega_id_fkey FOREIGN KEY (usuario_entrega_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7382 (class 2606 OID 65810)
-- Name: apertura_caja apertura_caja_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_caja
    ADD CONSTRAINT apertura_caja_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7372 (class 2606 OID 65684)
-- Name: apertura_contable apertura_contable_asiento_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_contable
    ADD CONSTRAINT apertura_contable_asiento_id_fkey FOREIGN KEY (asiento_id) REFERENCES contabilidad.asiento_contable(asiento_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7373 (class 2606 OID 65679)
-- Name: apertura_contable apertura_contable_periodo_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_contable
    ADD CONSTRAINT apertura_contable_periodo_id_fkey FOREIGN KEY (periodo_id) REFERENCES contabilidad.periodo_contable(periodo_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7374 (class 2606 OID 65689)
-- Name: apertura_contable apertura_contable_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.apertura_contable
    ADD CONSTRAINT apertura_contable_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7365 (class 2606 OID 65617)
-- Name: asiento_contable asiento_contable_asiento_referencia_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_contable
    ADD CONSTRAINT asiento_contable_asiento_referencia_id_fkey FOREIGN KEY (asiento_referencia_id) REFERENCES contabilidad.asiento_contable(asiento_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7366 (class 2606 OID 65602)
-- Name: asiento_contable asiento_contable_periodo_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_contable
    ADD CONSTRAINT asiento_contable_periodo_id_fkey FOREIGN KEY (periodo_id) REFERENCES contabilidad.periodo_contable(periodo_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7367 (class 2606 OID 65607)
-- Name: asiento_contable asiento_contable_regla_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_contable
    ADD CONSTRAINT asiento_contable_regla_id_fkey FOREIGN KEY (regla_id) REFERENCES contabilidad.regla_contable(regla_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7368 (class 2606 OID 65612)
-- Name: asiento_contable asiento_contable_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_contable
    ADD CONSTRAINT asiento_contable_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7369 (class 2606 OID 65645)
-- Name: asiento_detalle asiento_detalle_asiento_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_detalle
    ADD CONSTRAINT asiento_detalle_asiento_id_fkey FOREIGN KEY (asiento_id) REFERENCES contabilidad.asiento_contable(asiento_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7370 (class 2606 OID 65655)
-- Name: asiento_detalle asiento_detalle_centro_costo_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_detalle
    ADD CONSTRAINT asiento_detalle_centro_costo_id_fkey FOREIGN KEY (centro_costo_id) REFERENCES contabilidad.centro_costo(centro_costo_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7371 (class 2606 OID 65650)
-- Name: asiento_detalle asiento_detalle_cuenta_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.asiento_detalle
    ADD CONSTRAINT asiento_detalle_cuenta_id_fkey FOREIGN KEY (cuenta_id) REFERENCES contabilidad.plan_cuenta(cuenta_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7407 (class 2606 OID 66117)
-- Name: auditoria_contable auditoria_contable_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.auditoria_contable
    ADD CONSTRAINT auditoria_contable_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7376 (class 2606 OID 65739)
-- Name: caja caja_cuenta_tesoreria_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.caja
    ADD CONSTRAINT caja_cuenta_tesoreria_id_fkey FOREIGN KEY (cuenta_tesoreria_id) REFERENCES contabilidad.cuenta_tesoreria(cuenta_tesoreria_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7393 (class 2606 OID 65953)
-- Name: categoria_gasto categoria_gasto_cuenta_contable_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_gasto
    ADD CONSTRAINT categoria_gasto_cuenta_contable_id_fkey FOREIGN KEY (cuenta_contable_id) REFERENCES contabilidad.plan_cuenta(cuenta_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7392 (class 2606 OID 65931)
-- Name: categoria_ingreso categoria_ingreso_cuenta_contable_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.categoria_ingreso
    ADD CONSTRAINT categoria_ingreso_cuenta_contable_id_fkey FOREIGN KEY (cuenta_contable_id) REFERENCES contabilidad.plan_cuenta(cuenta_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7362 (class 2606 OID 65509)
-- Name: centro_costo centro_costo_centro_padre_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.centro_costo
    ADD CONSTRAINT centro_costo_centro_padre_id_fkey FOREIGN KEY (centro_padre_id) REFERENCES contabilidad.centro_costo(centro_costo_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7402 (class 2606 OID 66060)
-- Name: conciliacion_bancaria conciliacion_bancaria_cuenta_bancaria_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_bancaria
    ADD CONSTRAINT conciliacion_bancaria_cuenta_bancaria_id_fkey FOREIGN KEY (cuenta_bancaria_id) REFERENCES contabilidad.cuenta_bancaria(cuenta_bancaria_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7403 (class 2606 OID 66065)
-- Name: conciliacion_bancaria conciliacion_bancaria_periodo_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_bancaria
    ADD CONSTRAINT conciliacion_bancaria_periodo_id_fkey FOREIGN KEY (periodo_id) REFERENCES contabilidad.periodo_contable(periodo_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7404 (class 2606 OID 66070)
-- Name: conciliacion_bancaria conciliacion_bancaria_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_bancaria
    ADD CONSTRAINT conciliacion_bancaria_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7405 (class 2606 OID 66092)
-- Name: conciliacion_detalle conciliacion_detalle_conciliacion_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_detalle
    ADD CONSTRAINT conciliacion_detalle_conciliacion_id_fkey FOREIGN KEY (conciliacion_id) REFERENCES contabilidad.conciliacion_bancaria(conciliacion_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7406 (class 2606 OID 66097)
-- Name: conciliacion_detalle conciliacion_detalle_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.conciliacion_detalle
    ADD CONSTRAINT conciliacion_detalle_movimiento_id_fkey FOREIGN KEY (movimiento_id) REFERENCES contabilidad.movimiento_tesoreria(movimiento_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7377 (class 2606 OID 65767)
-- Name: cuenta_bancaria cuenta_bancaria_cuenta_tesoreria_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.cuenta_bancaria
    ADD CONSTRAINT cuenta_bancaria_cuenta_tesoreria_id_fkey FOREIGN KEY (cuenta_tesoreria_id) REFERENCES contabilidad.cuenta_tesoreria(cuenta_tesoreria_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7375 (class 2606 OID 65713)
-- Name: cuenta_tesoreria cuenta_tesoreria_cuenta_contable_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.cuenta_tesoreria
    ADD CONSTRAINT cuenta_tesoreria_cuenta_contable_id_fkey FOREIGN KEY (cuenta_contable_id) REFERENCES contabilidad.plan_cuenta(cuenta_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7498 (class 2606 OID 83969)
-- Name: configuracion_caja fk_configuracion_caja_cuenta_bancaria; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.configuracion_caja
    ADD CONSTRAINT fk_configuracion_caja_cuenta_bancaria FOREIGN KEY (cuenta_bancaria_qr_id) REFERENCES contabilidad.cuenta_bancaria(cuenta_bancaria_id);


--
-- TOC entry 7394 (class 2606 OID 65993)
-- Name: gasto gasto_asiento_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto
    ADD CONSTRAINT gasto_asiento_id_fkey FOREIGN KEY (asiento_id) REFERENCES contabilidad.asiento_contable(asiento_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7395 (class 2606 OID 65983)
-- Name: gasto gasto_categoria_gasto_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto
    ADD CONSTRAINT gasto_categoria_gasto_id_fkey FOREIGN KEY (categoria_gasto_id) REFERENCES contabilidad.categoria_gasto(categoria_gasto_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7396 (class 2606 OID 65988)
-- Name: gasto gasto_centro_costo_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto
    ADD CONSTRAINT gasto_centro_costo_id_fkey FOREIGN KEY (centro_costo_id) REFERENCES contabilidad.centro_costo(centro_costo_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7399 (class 2606 OID 66022)
-- Name: gasto_pago gasto_pago_gasto_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto_pago
    ADD CONSTRAINT gasto_pago_gasto_id_fkey FOREIGN KEY (gasto_id) REFERENCES contabilidad.gasto(gasto_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7400 (class 2606 OID 66027)
-- Name: gasto_pago gasto_pago_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto_pago
    ADD CONSTRAINT gasto_pago_movimiento_id_fkey FOREIGN KEY (movimiento_id) REFERENCES contabilidad.movimiento_tesoreria(movimiento_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7401 (class 2606 OID 66032)
-- Name: gasto_pago gasto_pago_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto_pago
    ADD CONSTRAINT gasto_pago_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7397 (class 2606 OID 65978)
-- Name: gasto gasto_proveedor_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto
    ADD CONSTRAINT gasto_proveedor_id_fkey FOREIGN KEY (proveedor_id) REFERENCES inventario.proveedor(proveedor_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7398 (class 2606 OID 65998)
-- Name: gasto gasto_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.gasto
    ADD CONSTRAINT gasto_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7386 (class 2606 OID 65899)
-- Name: movimiento_tesoreria movimiento_tesoreria_apertura_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria
    ADD CONSTRAINT movimiento_tesoreria_apertura_id_fkey FOREIGN KEY (apertura_id) REFERENCES contabilidad.apertura_caja(apertura_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7387 (class 2606 OID 65889)
-- Name: movimiento_tesoreria movimiento_tesoreria_cuenta_tesoreria_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria
    ADD CONSTRAINT movimiento_tesoreria_cuenta_tesoreria_id_fkey FOREIGN KEY (cuenta_tesoreria_id) REFERENCES contabilidad.cuenta_tesoreria(cuenta_tesoreria_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7388 (class 2606 OID 65894)
-- Name: movimiento_tesoreria movimiento_tesoreria_metodo_pago_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria
    ADD CONSTRAINT movimiento_tesoreria_metodo_pago_id_fkey FOREIGN KEY (metodo_pago_id) REFERENCES recepcion.metodo_pago(metodo_pago_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7389 (class 2606 OID 83848)
-- Name: movimiento_tesoreria movimiento_tesoreria_pago_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria
    ADD CONSTRAINT movimiento_tesoreria_pago_id_fkey FOREIGN KEY (pago_id) REFERENCES recepcion.pago(pago_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7390 (class 2606 OID 65904)
-- Name: movimiento_tesoreria movimiento_tesoreria_transferencia_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria
    ADD CONSTRAINT movimiento_tesoreria_transferencia_id_fkey FOREIGN KEY (transferencia_id) REFERENCES contabilidad.transferencia(transferencia_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7391 (class 2606 OID 65909)
-- Name: movimiento_tesoreria movimiento_tesoreria_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.movimiento_tesoreria
    ADD CONSTRAINT movimiento_tesoreria_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7361 (class 2606 OID 65483)
-- Name: periodo_contable periodo_contable_usuario_cierre_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.periodo_contable
    ADD CONSTRAINT periodo_contable_usuario_cierre_id_fkey FOREIGN KEY (usuario_cierre_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7360 (class 2606 OID 65453)
-- Name: plan_cuenta plan_cuenta_cuenta_padre_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.plan_cuenta
    ADD CONSTRAINT plan_cuenta_cuenta_padre_id_fkey FOREIGN KEY (cuenta_padre_id) REFERENCES contabilidad.plan_cuenta(cuenta_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7363 (class 2606 OID 65569)
-- Name: regla_contable_detalle regla_contable_detalle_cuenta_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable_detalle
    ADD CONSTRAINT regla_contable_detalle_cuenta_id_fkey FOREIGN KEY (cuenta_id) REFERENCES contabilidad.plan_cuenta(cuenta_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7364 (class 2606 OID 65564)
-- Name: regla_contable_detalle regla_contable_detalle_regla_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.regla_contable_detalle
    ADD CONSTRAINT regla_contable_detalle_regla_id_fkey FOREIGN KEY (regla_id) REFERENCES contabilidad.regla_contable(regla_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7383 (class 2606 OID 65856)
-- Name: transferencia transferencia_cuenta_destino_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.transferencia
    ADD CONSTRAINT transferencia_cuenta_destino_id_fkey FOREIGN KEY (cuenta_destino_id) REFERENCES contabilidad.cuenta_tesoreria(cuenta_tesoreria_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7384 (class 2606 OID 65851)
-- Name: transferencia transferencia_cuenta_origen_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.transferencia
    ADD CONSTRAINT transferencia_cuenta_origen_id_fkey FOREIGN KEY (cuenta_origen_id) REFERENCES contabilidad.cuenta_tesoreria(cuenta_tesoreria_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7385 (class 2606 OID 65861)
-- Name: transferencia transferencia_usuario_id_fkey; Type: FK CONSTRAINT; Schema: contabilidad; Owner: postgres
--

ALTER TABLE ONLY contabilidad.transferencia
    ADD CONSTRAINT transferencia_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7283 (class 2606 OID 64617)
-- Name: compra compra_proveedor_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.compra
    ADD CONSTRAINT compra_proveedor_id_fkey FOREIGN KEY (proveedor_id) REFERENCES inventario.proveedor(proveedor_id);


--
-- TOC entry 7284 (class 2606 OID 64622)
-- Name: compra compra_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.compra
    ADD CONSTRAINT compra_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7322 (class 2606 OID 65047)
-- Name: consumo_interno consumo_interno_almacen_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.consumo_interno
    ADD CONSTRAINT consumo_interno_almacen_id_fkey FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7323 (class 2606 OID 65052)
-- Name: consumo_interno consumo_interno_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.consumo_interno
    ADD CONSTRAINT consumo_interno_movimiento_id_fkey FOREIGN KEY (movimiento_id) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7324 (class 2606 OID 65057)
-- Name: consumo_interno consumo_interno_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.consumo_interno
    ADD CONSTRAINT consumo_interno_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7285 (class 2606 OID 64645)
-- Name: detalle_compra detalle_compra_compra_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_compra
    ADD CONSTRAINT detalle_compra_compra_id_fkey FOREIGN KEY (compra_id) REFERENCES inventario.compra(compra_id);


--
-- TOC entry 7286 (class 2606 OID 64650)
-- Name: detalle_compra detalle_compra_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_compra
    ADD CONSTRAINT detalle_compra_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7325 (class 2606 OID 65079)
-- Name: detalle_consumo_interno detalle_consumo_interno_consumo_interno_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_consumo_interno
    ADD CONSTRAINT detalle_consumo_interno_consumo_interno_id_fkey FOREIGN KEY (consumo_interno_id) REFERENCES inventario.consumo_interno(consumo_interno_id);


--
-- TOC entry 7326 (class 2606 OID 65089)
-- Name: detalle_consumo_interno detalle_consumo_interno_detalle_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_consumo_interno
    ADD CONSTRAINT detalle_consumo_interno_detalle_movimiento_id_fkey FOREIGN KEY (detalle_movimiento_id) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7327 (class 2606 OID 65084)
-- Name: detalle_consumo_interno detalle_consumo_interno_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_consumo_interno
    ADD CONSTRAINT detalle_consumo_interno_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7297 (class 2606 OID 64789)
-- Name: detalle_devolucion_compra detalle_devolucion_compra_detalle_compra_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra
    ADD CONSTRAINT detalle_devolucion_compra_detalle_compra_id_fkey FOREIGN KEY (detalle_compra_id) REFERENCES inventario.detalle_compra(detalle_compra_id);


--
-- TOC entry 7298 (class 2606 OID 64804)
-- Name: detalle_devolucion_compra detalle_devolucion_compra_detalle_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra
    ADD CONSTRAINT detalle_devolucion_compra_detalle_movimiento_id_fkey FOREIGN KEY (detalle_movimiento_id) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7299 (class 2606 OID 64794)
-- Name: detalle_devolucion_compra detalle_devolucion_compra_detalle_recepcion_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra
    ADD CONSTRAINT detalle_devolucion_compra_detalle_recepcion_id_fkey FOREIGN KEY (detalle_recepcion_id) REFERENCES inventario.detalle_recepcion_compra(detalle_recepcion_id);


--
-- TOC entry 7300 (class 2606 OID 64784)
-- Name: detalle_devolucion_compra detalle_devolucion_compra_devolucion_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra
    ADD CONSTRAINT detalle_devolucion_compra_devolucion_id_fkey FOREIGN KEY (devolucion_id) REFERENCES inventario.devolucion_compra(devolucion_id);


--
-- TOC entry 7301 (class 2606 OID 64799)
-- Name: detalle_devolucion_compra detalle_devolucion_compra_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_devolucion_compra
    ADD CONSTRAINT detalle_devolucion_compra_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7314 (class 2606 OID 64950)
-- Name: detalle_inventario detalle_inventario_inventario_fisico_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_inventario
    ADD CONSTRAINT detalle_inventario_inventario_fisico_id_fkey FOREIGN KEY (inventario_fisico_id) REFERENCES inventario.inventario_fisico(inventario_fisico_id);


--
-- TOC entry 7315 (class 2606 OID 64955)
-- Name: detalle_inventario detalle_inventario_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_inventario
    ADD CONSTRAINT detalle_inventario_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7278 (class 2606 OID 64523)
-- Name: detalle_movimiento detalle_movimiento_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_movimiento
    ADD CONSTRAINT detalle_movimiento_movimiento_id_fkey FOREIGN KEY (movimiento_id) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7279 (class 2606 OID 64528)
-- Name: detalle_movimiento detalle_movimiento_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_movimiento
    ADD CONSTRAINT detalle_movimiento_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7291 (class 2606 OID 64719)
-- Name: detalle_recepcion_compra detalle_recepcion_compra_detalle_compra_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_recepcion_compra
    ADD CONSTRAINT detalle_recepcion_compra_detalle_compra_id_fkey FOREIGN KEY (detalle_compra_id) REFERENCES inventario.detalle_compra(detalle_compra_id);


--
-- TOC entry 7292 (class 2606 OID 64724)
-- Name: detalle_recepcion_compra detalle_recepcion_compra_detalle_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_recepcion_compra
    ADD CONSTRAINT detalle_recepcion_compra_detalle_movimiento_id_fkey FOREIGN KEY (detalle_movimiento_id) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7293 (class 2606 OID 64714)
-- Name: detalle_recepcion_compra detalle_recepcion_compra_recepcion_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_recepcion_compra
    ADD CONSTRAINT detalle_recepcion_compra_recepcion_id_fkey FOREIGN KEY (recepcion_id) REFERENCES inventario.recepcion_compra(recepcion_id);


--
-- TOC entry 7307 (class 2606 OID 64892)
-- Name: detalle_transferencia detalle_transferencia_id_detalle_movimiento_entrada_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT detalle_transferencia_id_detalle_movimiento_entrada_fkey FOREIGN KEY (id_detalle_movimiento_entrada) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7308 (class 2606 OID 64887)
-- Name: detalle_transferencia detalle_transferencia_id_detalle_movimiento_salida_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT detalle_transferencia_id_detalle_movimiento_salida_fkey FOREIGN KEY (id_detalle_movimiento_salida) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7309 (class 2606 OID 64882)
-- Name: detalle_transferencia detalle_transferencia_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT detalle_transferencia_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7310 (class 2606 OID 64877)
-- Name: detalle_transferencia detalle_transferencia_transferencia_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_transferencia
    ADD CONSTRAINT detalle_transferencia_transferencia_id_fkey FOREIGN KEY (transferencia_id) REFERENCES inventario.transferencia(transferencia_id);


--
-- TOC entry 7319 (class 2606 OID 65022)
-- Name: detalle_venta detalle_venta_detalle_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_venta
    ADD CONSTRAINT detalle_venta_detalle_movimiento_id_fkey FOREIGN KEY (detalle_movimiento_id) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7320 (class 2606 OID 65017)
-- Name: detalle_venta detalle_venta_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_venta
    ADD CONSTRAINT detalle_venta_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7321 (class 2606 OID 65012)
-- Name: detalle_venta detalle_venta_venta_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.detalle_venta
    ADD CONSTRAINT detalle_venta_venta_id_fkey FOREIGN KEY (venta_id) REFERENCES inventario.venta(venta_id);


--
-- TOC entry 7294 (class 2606 OID 64749)
-- Name: devolucion_compra devolucion_compra_compra_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.devolucion_compra
    ADD CONSTRAINT devolucion_compra_compra_id_fkey FOREIGN KEY (compra_id) REFERENCES inventario.compra(compra_id);


--
-- TOC entry 7295 (class 2606 OID 64754)
-- Name: devolucion_compra devolucion_compra_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.devolucion_compra
    ADD CONSTRAINT devolucion_compra_movimiento_id_fkey FOREIGN KEY (movimiento_id) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7296 (class 2606 OID 64759)
-- Name: devolucion_compra devolucion_compra_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.devolucion_compra
    ADD CONSTRAINT devolucion_compra_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7274 (class 2606 OID 64472)
-- Name: existencia existencia_almacen_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.existencia
    ADD CONSTRAINT existencia_almacen_id_fkey FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7275 (class 2606 OID 64467)
-- Name: existencia existencia_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.existencia
    ADD CONSTRAINT existencia_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7311 (class 2606 OID 64916)
-- Name: inventario_fisico inventario_fisico_almacen_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.inventario_fisico
    ADD CONSTRAINT inventario_fisico_almacen_id_fkey FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7312 (class 2606 OID 64926)
-- Name: inventario_fisico inventario_fisico_id_movimiento_ajuste_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.inventario_fisico
    ADD CONSTRAINT inventario_fisico_id_movimiento_ajuste_fkey FOREIGN KEY (id_movimiento_ajuste) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7313 (class 2606 OID 64921)
-- Name: inventario_fisico inventario_fisico_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.inventario_fisico
    ADD CONSTRAINT inventario_fisico_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7280 (class 2606 OID 64549)
-- Name: lote_producto lote_producto_producto_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.lote_producto
    ADD CONSTRAINT lote_producto_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7276 (class 2606 OID 64494)
-- Name: movimiento_inventario movimiento_inventario_almacen_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_inventario
    ADD CONSTRAINT movimiento_inventario_almacen_id_fkey FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7277 (class 2606 OID 64499)
-- Name: movimiento_inventario movimiento_inventario_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_inventario
    ADD CONSTRAINT movimiento_inventario_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7281 (class 2606 OID 64571)
-- Name: movimiento_lote movimiento_lote_detalle_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_lote
    ADD CONSTRAINT movimiento_lote_detalle_movimiento_id_fkey FOREIGN KEY (detalle_movimiento_id) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7282 (class 2606 OID 64576)
-- Name: movimiento_lote movimiento_lote_lote_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.movimiento_lote
    ADD CONSTRAINT movimiento_lote_lote_id_fkey FOREIGN KEY (lote_id) REFERENCES inventario.lote_producto(lote_id);


--
-- TOC entry 7272 (class 2606 OID 64417)
-- Name: producto producto_categoria_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.producto
    ADD CONSTRAINT producto_categoria_id_fkey FOREIGN KEY (categoria_id) REFERENCES inventario.categoria_producto(categoria_id);


--
-- TOC entry 7273 (class 2606 OID 64422)
-- Name: producto producto_unidad_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.producto
    ADD CONSTRAINT producto_unidad_id_fkey FOREIGN KEY (unidad_id) REFERENCES inventario.unidad_medida(unidad_id);


--
-- TOC entry 7287 (class 2606 OID 64679)
-- Name: recepcion_compra recepcion_compra_almacen_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.recepcion_compra
    ADD CONSTRAINT recepcion_compra_almacen_id_fkey FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7288 (class 2606 OID 64674)
-- Name: recepcion_compra recepcion_compra_compra_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.recepcion_compra
    ADD CONSTRAINT recepcion_compra_compra_id_fkey FOREIGN KEY (compra_id) REFERENCES inventario.compra(compra_id);


--
-- TOC entry 7289 (class 2606 OID 64684)
-- Name: recepcion_compra recepcion_compra_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.recepcion_compra
    ADD CONSTRAINT recepcion_compra_movimiento_id_fkey FOREIGN KEY (movimiento_id) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7290 (class 2606 OID 64689)
-- Name: recepcion_compra recepcion_compra_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.recepcion_compra
    ADD CONSTRAINT recepcion_compra_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7302 (class 2606 OID 64836)
-- Name: transferencia transferencia_id_almacen_destino_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_id_almacen_destino_fkey FOREIGN KEY (id_almacen_destino) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7303 (class 2606 OID 64831)
-- Name: transferencia transferencia_id_almacen_origen_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_id_almacen_origen_fkey FOREIGN KEY (id_almacen_origen) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7304 (class 2606 OID 64846)
-- Name: transferencia transferencia_id_movimiento_entrada_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_id_movimiento_entrada_fkey FOREIGN KEY (id_movimiento_entrada) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7305 (class 2606 OID 64841)
-- Name: transferencia transferencia_id_movimiento_salida_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_id_movimiento_salida_fkey FOREIGN KEY (id_movimiento_salida) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7306 (class 2606 OID 64851)
-- Name: transferencia transferencia_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.transferencia
    ADD CONSTRAINT transferencia_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7316 (class 2606 OID 64979)
-- Name: venta venta_almacen_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.venta
    ADD CONSTRAINT venta_almacen_id_fkey FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7317 (class 2606 OID 64984)
-- Name: venta venta_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.venta
    ADD CONSTRAINT venta_movimiento_id_fkey FOREIGN KEY (movimiento_id) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7318 (class 2606 OID 64989)
-- Name: venta venta_usuario_id_fkey; Type: FK CONSTRAINT; Schema: inventario; Owner: postgres
--

ALTER TABLE ONLY inventario.venta
    ADD CONSTRAINT venta_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7439 (class 2606 OID 66647)
-- Name: aplicacion_lavado aplicacion_lavado_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.aplicacion_lavado
    ADD CONSTRAINT aplicacion_lavado_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7410 (class 2606 OID 66312)
-- Name: detalle_gobernancia detalle_gobernancia_gobernancia_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_gobernancia
    ADD CONSTRAINT detalle_gobernancia_gobernancia_id_fkey FOREIGN KEY (gobernancia_id) REFERENCES limpieza.gobernancia(gobernancia_id) ON DELETE RESTRICT;


--
-- TOC entry 7411 (class 2606 OID 66317)
-- Name: detalle_gobernancia detalle_gobernancia_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_gobernancia
    ADD CONSTRAINT detalle_gobernancia_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7412 (class 2606 OID 66322)
-- Name: detalle_gobernancia detalle_gobernancia_registro_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_gobernancia
    ADD CONSTRAINT detalle_gobernancia_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id);


--
-- TOC entry 7436 (class 2606 OID 66593)
-- Name: detalle_lavado detalle_lavado_lavado_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_lavado
    ADD CONSTRAINT detalle_lavado_lavado_id_fkey FOREIGN KEY (lavado_id) REFERENCES limpieza.lavado(lavado_id) ON DELETE RESTRICT;


--
-- TOC entry 7437 (class 2606 OID 66598)
-- Name: detalle_lavado detalle_lavado_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.detalle_lavado
    ADD CONSTRAINT detalle_lavado_lenceria_id_fkey FOREIGN KEY (lenceria_id) REFERENCES recepcion.lenceria(lenceria_id);


--
-- TOC entry 7438 (class 2606 OID 66623)
-- Name: etapa_lavado etapa_lavado_lavado_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.etapa_lavado
    ADD CONSTRAINT etapa_lavado_lavado_id_fkey FOREIGN KEY (lavado_id) REFERENCES limpieza.lavado(lavado_id) ON DELETE RESTRICT;


--
-- TOC entry 7424 (class 2606 OID 66479)
-- Name: existencias_lenceria existencias_lenceria_almacen_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.existencias_lenceria
    ADD CONSTRAINT existencias_lenceria_almacen_lenceria_id_fkey FOREIGN KEY (almacen_lenceria_id) REFERENCES limpieza.almacen_lenceria(almacen_lenceria_id);


--
-- TOC entry 7425 (class 2606 OID 66484)
-- Name: existencias_lenceria existencias_lenceria_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.existencias_lenceria
    ADD CONSTRAINT existencias_lenceria_lenceria_id_fkey FOREIGN KEY (lenceria_id) REFERENCES recepcion.lenceria(lenceria_id);


--
-- TOC entry 7423 (class 2606 OID 75618)
-- Name: almacen_lenceria fk_almacen_lenceria_almacen; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.almacen_lenceria
    ADD CONSTRAINT fk_almacen_lenceria_almacen FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7440 (class 2606 OID 66657)
-- Name: aplicacion_lavado fk_aplicacion_lavado_detalle; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.aplicacion_lavado
    ADD CONSTRAINT fk_aplicacion_lavado_detalle FOREIGN KEY (lavado_id, detalle_lavado_id) REFERENCES limpieza.detalle_lavado(lavado_id, detalle_lavado_id);


--
-- TOC entry 7441 (class 2606 OID 66652)
-- Name: aplicacion_lavado fk_aplicacion_lavado_etapa; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.aplicacion_lavado
    ADD CONSTRAINT fk_aplicacion_lavado_etapa FOREIGN KEY (lavado_id, etapa_lavado_id) REFERENCES limpieza.etapa_lavado(lavado_id, etapa_lavado_id);


--
-- TOC entry 7408 (class 2606 OID 66285)
-- Name: gobernancia gobernancia_usuario_generador_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.gobernancia
    ADD CONSTRAINT gobernancia_usuario_generador_id_fkey FOREIGN KEY (usuario_generador_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7409 (class 2606 OID 66290)
-- Name: gobernancia gobernancia_usuario_supervisora_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.gobernancia
    ADD CONSTRAINT gobernancia_usuario_supervisora_id_fkey FOREIGN KEY (usuario_supervisora_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7442 (class 2606 OID 66682)
-- Name: incidencia_habitacion incidencia_habitacion_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.incidencia_habitacion
    ADD CONSTRAINT incidencia_habitacion_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7443 (class 2606 OID 66687)
-- Name: incidencia_habitacion incidencia_habitacion_limpieza_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.incidencia_habitacion
    ADD CONSTRAINT incidencia_habitacion_limpieza_habitacion_id_fkey FOREIGN KEY (limpieza_habitacion_id) REFERENCES limpieza.limpieza_habitacion(limpieza_habitacion_id);


--
-- TOC entry 7444 (class 2606 OID 66692)
-- Name: incidencia_habitacion incidencia_habitacion_usuario_reporta_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.incidencia_habitacion
    ADD CONSTRAINT incidencia_habitacion_usuario_reporta_id_fkey FOREIGN KEY (usuario_reporta_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7426 (class 2606 OID 66508)
-- Name: lavado lavado_almacen_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.lavado
    ADD CONSTRAINT lavado_almacen_lenceria_id_fkey FOREIGN KEY (almacen_lenceria_id) REFERENCES limpieza.almacen_lenceria(almacen_lenceria_id);


--
-- TOC entry 7427 (class 2606 OID 66503)
-- Name: lavado lavado_gobernancia_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.lavado
    ADD CONSTRAINT lavado_gobernancia_id_fkey FOREIGN KEY (gobernancia_id) REFERENCES limpieza.gobernancia(gobernancia_id);


--
-- TOC entry 7428 (class 2606 OID 66513)
-- Name: lavado lavado_usuario_responsable_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.lavado
    ADD CONSTRAINT lavado_usuario_responsable_id_fkey FOREIGN KEY (usuario_responsable_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7419 (class 2606 OID 66412)
-- Name: limpieza_habitacion limpieza_habitacion_detalle_gobernancia_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.limpieza_habitacion
    ADD CONSTRAINT limpieza_habitacion_detalle_gobernancia_id_fkey FOREIGN KEY (detalle_gobernancia_id) REFERENCES limpieza.detalle_gobernancia(detalle_gobernancia_id);


--
-- TOC entry 7420 (class 2606 OID 66417)
-- Name: limpieza_habitacion limpieza_habitacion_usuario_ejecutor_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.limpieza_habitacion
    ADD CONSTRAINT limpieza_habitacion_usuario_ejecutor_id_fkey FOREIGN KEY (usuario_ejecutor_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7429 (class 2606 OID 66540)
-- Name: movimiento_lenceria movimiento_lenceria_almacen_destino_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_almacen_destino_id_fkey FOREIGN KEY (almacen_destino_id) REFERENCES limpieza.almacen_lenceria(almacen_lenceria_id);


--
-- TOC entry 7430 (class 2606 OID 66535)
-- Name: movimiento_lenceria movimiento_lenceria_almacen_origen_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_almacen_origen_id_fkey FOREIGN KEY (almacen_origen_id) REFERENCES limpieza.almacen_lenceria(almacen_lenceria_id);


--
-- TOC entry 7431 (class 2606 OID 66560)
-- Name: movimiento_lenceria movimiento_lenceria_detalle_recepcion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_detalle_recepcion_id_fkey FOREIGN KEY (detalle_recepcion_id) REFERENCES inventario.detalle_recepcion_compra(detalle_recepcion_id);


--
-- TOC entry 7432 (class 2606 OID 66545)
-- Name: movimiento_lenceria movimiento_lenceria_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7433 (class 2606 OID 66565)
-- Name: movimiento_lenceria movimiento_lenceria_lavado_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_lavado_id_fkey FOREIGN KEY (lavado_id) REFERENCES limpieza.lavado(lavado_id);


--
-- TOC entry 7434 (class 2606 OID 66550)
-- Name: movimiento_lenceria movimiento_lenceria_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_lenceria_id_fkey FOREIGN KEY (lenceria_id) REFERENCES recepcion.lenceria(lenceria_id);


--
-- TOC entry 7435 (class 2606 OID 66555)
-- Name: movimiento_lenceria movimiento_lenceria_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.movimiento_lenceria
    ADD CONSTRAINT movimiento_lenceria_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7448 (class 2606 OID 66741)
-- Name: seguimiento_mantenimiento seguimiento_mantenimiento_tarea_mantenimiento_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_mantenimiento
    ADD CONSTRAINT seguimiento_mantenimiento_tarea_mantenimiento_id_fkey FOREIGN KEY (tarea_mantenimiento_id) REFERENCES limpieza.tarea_mantenimiento(tarea_mantenimiento_id) ON DELETE RESTRICT;


--
-- TOC entry 7449 (class 2606 OID 66746)
-- Name: seguimiento_mantenimiento seguimiento_mantenimiento_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_mantenimiento
    ADD CONSTRAINT seguimiento_mantenimiento_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7417 (class 2606 OID 66385)
-- Name: seguimiento_tarea seguimiento_tarea_tarea_personal_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_tarea
    ADD CONSTRAINT seguimiento_tarea_tarea_personal_id_fkey FOREIGN KEY (tarea_personal_id) REFERENCES limpieza.tarea_personal(tarea_personal_id) ON DELETE RESTRICT;


--
-- TOC entry 7418 (class 2606 OID 66390)
-- Name: seguimiento_tarea seguimiento_tarea_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.seguimiento_tarea
    ADD CONSTRAINT seguimiento_tarea_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7445 (class 2606 OID 66721)
-- Name: tarea_mantenimiento tarea_mantenimiento_asignado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_mantenimiento
    ADD CONSTRAINT tarea_mantenimiento_asignado_por_usuario_id_fkey FOREIGN KEY (asignado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7446 (class 2606 OID 66711)
-- Name: tarea_mantenimiento tarea_mantenimiento_incidencia_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_mantenimiento
    ADD CONSTRAINT tarea_mantenimiento_incidencia_habitacion_id_fkey FOREIGN KEY (incidencia_habitacion_id) REFERENCES limpieza.incidencia_habitacion(incidencia_habitacion_id);


--
-- TOC entry 7447 (class 2606 OID 66716)
-- Name: tarea_mantenimiento tarea_mantenimiento_tecnico_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_mantenimiento
    ADD CONSTRAINT tarea_mantenimiento_tecnico_usuario_id_fkey FOREIGN KEY (tecnico_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7413 (class 2606 OID 66360)
-- Name: tarea_personal tarea_personal_asignado_a_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_personal
    ADD CONSTRAINT tarea_personal_asignado_a_usuario_id_fkey FOREIGN KEY (asignado_a_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7414 (class 2606 OID 66365)
-- Name: tarea_personal tarea_personal_asignado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_personal
    ADD CONSTRAINT tarea_personal_asignado_por_usuario_id_fkey FOREIGN KEY (asignado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7415 (class 2606 OID 66350)
-- Name: tarea_personal tarea_personal_detalle_gobernancia_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_personal
    ADD CONSTRAINT tarea_personal_detalle_gobernancia_id_fkey FOREIGN KEY (detalle_gobernancia_id) REFERENCES limpieza.detalle_gobernancia(detalle_gobernancia_id);


--
-- TOC entry 7416 (class 2606 OID 66355)
-- Name: tarea_personal tarea_personal_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.tarea_personal
    ADD CONSTRAINT tarea_personal_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7421 (class 2606 OID 66437)
-- Name: verificacion_limpieza verificacion_limpieza_limpieza_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.verificacion_limpieza
    ADD CONSTRAINT verificacion_limpieza_limpieza_habitacion_id_fkey FOREIGN KEY (limpieza_habitacion_id) REFERENCES limpieza.limpieza_habitacion(limpieza_habitacion_id) ON DELETE RESTRICT;


--
-- TOC entry 7422 (class 2606 OID 66442)
-- Name: verificacion_limpieza verificacion_limpieza_usuario_verificador_id_fkey; Type: FK CONSTRAINT; Schema: limpieza; Owner: postgres
--

ALTER TABLE ONLY limpieza.verificacion_limpieza
    ADD CONSTRAINT verificacion_limpieza_usuario_verificador_id_fkey FOREIGN KEY (usuario_verificador_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7462 (class 2606 OID 67004)
-- Name: asistencia asistencia_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.asistencia
    ADD CONSTRAINT asistencia_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id);


--
-- TOC entry 7463 (class 2606 OID 67009)
-- Name: asistencia asistencia_registrado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.asistencia
    ADD CONSTRAINT asistencia_registrado_por_usuario_id_fkey FOREIGN KEY (registrado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7464 (class 2606 OID 66999)
-- Name: asistencia asistencia_turno_programado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.asistencia
    ADD CONSTRAINT asistencia_turno_programado_id_fkey FOREIGN KEY (turno_programado_id) REFERENCES planillas.turno_programado(turno_programado_id);


--
-- TOC entry 7476 (class 2606 OID 67270)
-- Name: beneficio_rendimiento beneficio_rendimiento_aprobado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.beneficio_rendimiento
    ADD CONSTRAINT beneficio_rendimiento_aprobado_por_usuario_id_fkey FOREIGN KEY (aprobado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7477 (class 2606 OID 67260)
-- Name: beneficio_rendimiento beneficio_rendimiento_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.beneficio_rendimiento
    ADD CONSTRAINT beneficio_rendimiento_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id);


--
-- TOC entry 7478 (class 2606 OID 67265)
-- Name: beneficio_rendimiento beneficio_rendimiento_periodo_planilla_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.beneficio_rendimiento
    ADD CONSTRAINT beneficio_rendimiento_periodo_planilla_id_fkey FOREIGN KEY (periodo_planilla_id) REFERENCES planillas.periodo_planilla(periodo_planilla_id);


--
-- TOC entry 7471 (class 2606 OID 67200)
-- Name: detalle_concepto_planilla detalle_concepto_planilla_aprobado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_concepto_planilla
    ADD CONSTRAINT detalle_concepto_planilla_aprobado_por_usuario_id_fkey FOREIGN KEY (aprobado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7472 (class 2606 OID 67195)
-- Name: detalle_concepto_planilla detalle_concepto_planilla_concepto_planilla_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_concepto_planilla
    ADD CONSTRAINT detalle_concepto_planilla_concepto_planilla_id_fkey FOREIGN KEY (concepto_planilla_id) REFERENCES planillas.concepto_planilla(concepto_planilla_id);


--
-- TOC entry 7473 (class 2606 OID 67190)
-- Name: detalle_concepto_planilla detalle_concepto_planilla_detalle_planilla_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_concepto_planilla
    ADD CONSTRAINT detalle_concepto_planilla_detalle_planilla_id_fkey FOREIGN KEY (detalle_planilla_id) REFERENCES planillas.detalle_planilla(detalle_planilla_id);


--
-- TOC entry 7468 (class 2606 OID 67156)
-- Name: detalle_planilla detalle_planilla_cerrado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_planilla
    ADD CONSTRAINT detalle_planilla_cerrado_por_usuario_id_fkey FOREIGN KEY (cerrado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7469 (class 2606 OID 67151)
-- Name: detalle_planilla detalle_planilla_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_planilla
    ADD CONSTRAINT detalle_planilla_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id);


--
-- TOC entry 7470 (class 2606 OID 67146)
-- Name: detalle_planilla detalle_planilla_periodo_planilla_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.detalle_planilla
    ADD CONSTRAINT detalle_planilla_periodo_planilla_id_fkey FOREIGN KEY (periodo_planilla_id) REFERENCES planillas.periodo_planilla(periodo_planilla_id);


--
-- TOC entry 7450 (class 2606 OID 66807)
-- Name: empleado empleado_persona_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.empleado
    ADD CONSTRAINT empleado_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES comun.persona(persona_id);


--
-- TOC entry 7451 (class 2606 OID 66812)
-- Name: empleado empleado_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.empleado
    ADD CONSTRAINT empleado_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7465 (class 2606 OID 67033)
-- Name: feriado feriado_registrado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.feriado
    ADD CONSTRAINT feriado_registrado_por_usuario_id_fkey FOREIGN KEY (registrado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7474 (class 2606 OID 67222)
-- Name: historial_concepto_planilla historial_concepto_planilla_detalle_concepto_planilla_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_concepto_planilla
    ADD CONSTRAINT historial_concepto_planilla_detalle_concepto_planilla_id_fkey FOREIGN KEY (detalle_concepto_planilla_id) REFERENCES planillas.detalle_concepto_planilla(detalle_concepto_planilla_id);


--
-- TOC entry 7475 (class 2606 OID 67227)
-- Name: historial_concepto_planilla historial_concepto_planilla_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_concepto_planilla
    ADD CONSTRAINT historial_concepto_planilla_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7483 (class 2606 OID 67336)
-- Name: historial_salarial historial_salarial_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_salarial
    ADD CONSTRAINT historial_salarial_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id) ON DELETE RESTRICT;


--
-- TOC entry 7484 (class 2606 OID 67341)
-- Name: historial_salarial historial_salarial_registrado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.historial_salarial
    ADD CONSTRAINT historial_salarial_registrado_por_usuario_id_fkey FOREIGN KEY (registrado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7485 (class 2606 OID 67371)
-- Name: novedad_empleado novedad_empleado_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.novedad_empleado
    ADD CONSTRAINT novedad_empleado_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id) ON DELETE RESTRICT;


--
-- TOC entry 7486 (class 2606 OID 67381)
-- Name: novedad_empleado novedad_empleado_usuario_aprueba_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.novedad_empleado
    ADD CONSTRAINT novedad_empleado_usuario_aprueba_id_fkey FOREIGN KEY (usuario_aprueba_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7487 (class 2606 OID 67376)
-- Name: novedad_empleado novedad_empleado_usuario_solicita_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.novedad_empleado
    ADD CONSTRAINT novedad_empleado_usuario_solicita_id_fkey FOREIGN KEY (usuario_solicita_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7479 (class 2606 OID 67294)
-- Name: pago_planilla pago_planilla_detalle_planilla_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.pago_planilla
    ADD CONSTRAINT pago_planilla_detalle_planilla_id_fkey FOREIGN KEY (detalle_planilla_id) REFERENCES planillas.detalle_planilla(detalle_planilla_id);


--
-- TOC entry 7480 (class 2606 OID 67299)
-- Name: pago_planilla pago_planilla_metodo_pago_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.pago_planilla
    ADD CONSTRAINT pago_planilla_metodo_pago_id_fkey FOREIGN KEY (metodo_pago_id) REFERENCES recepcion.metodo_pago(metodo_pago_id);


--
-- TOC entry 7481 (class 2606 OID 67304)
-- Name: pago_planilla pago_planilla_movimiento_tesoreria_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.pago_planilla
    ADD CONSTRAINT pago_planilla_movimiento_tesoreria_id_fkey FOREIGN KEY (movimiento_tesoreria_id) REFERENCES contabilidad.movimiento_tesoreria(movimiento_id);


--
-- TOC entry 7482 (class 2606 OID 67309)
-- Name: pago_planilla pago_planilla_usuario_registra_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.pago_planilla
    ADD CONSTRAINT pago_planilla_usuario_registra_id_fkey FOREIGN KEY (usuario_registra_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7454 (class 2606 OID 66873)
-- Name: parametro_remuneracion parametro_remuneracion_registrado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.parametro_remuneracion
    ADD CONSTRAINT parametro_remuneracion_registrado_por_usuario_id_fkey FOREIGN KEY (registrado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7466 (class 2606 OID 67092)
-- Name: periodo_planilla periodo_planilla_aprobado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.periodo_planilla
    ADD CONSTRAINT periodo_planilla_aprobado_por_usuario_id_fkey FOREIGN KEY (aprobado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7467 (class 2606 OID 67087)
-- Name: periodo_planilla periodo_planilla_creado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.periodo_planilla
    ADD CONSTRAINT periodo_planilla_creado_por_usuario_id_fkey FOREIGN KEY (creado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7455 (class 2606 OID 66933)
-- Name: programacion_semanal programacion_semanal_asignado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.programacion_semanal
    ADD CONSTRAINT programacion_semanal_asignado_por_usuario_id_fkey FOREIGN KEY (asignado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7456 (class 2606 OID 66923)
-- Name: programacion_semanal programacion_semanal_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.programacion_semanal
    ADD CONSTRAINT programacion_semanal_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id);


--
-- TOC entry 7457 (class 2606 OID 66928)
-- Name: programacion_semanal programacion_semanal_tipo_turno_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.programacion_semanal
    ADD CONSTRAINT programacion_semanal_tipo_turno_id_fkey FOREIGN KEY (tipo_turno_id) REFERENCES planillas.tipo_turno(tipo_turno_id);


--
-- TOC entry 7452 (class 2606 OID 66841)
-- Name: tarifa_remuneracion tarifa_remuneracion_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.tarifa_remuneracion
    ADD CONSTRAINT tarifa_remuneracion_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id);


--
-- TOC entry 7453 (class 2606 OID 66846)
-- Name: tarifa_remuneracion tarifa_remuneracion_registrado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.tarifa_remuneracion
    ADD CONSTRAINT tarifa_remuneracion_registrado_por_usuario_id_fkey FOREIGN KEY (registrado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7458 (class 2606 OID 66968)
-- Name: turno_programado turno_programado_asignado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.turno_programado
    ADD CONSTRAINT turno_programado_asignado_por_usuario_id_fkey FOREIGN KEY (asignado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7459 (class 2606 OID 66958)
-- Name: turno_programado turno_programado_empleado_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.turno_programado
    ADD CONSTRAINT turno_programado_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES planillas.empleado(empleado_id);


--
-- TOC entry 7460 (class 2606 OID 66973)
-- Name: turno_programado turno_programado_programacion_semanal_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.turno_programado
    ADD CONSTRAINT turno_programado_programacion_semanal_id_fkey FOREIGN KEY (programacion_semanal_id) REFERENCES planillas.programacion_semanal(programacion_semanal_id);


--
-- TOC entry 7461 (class 2606 OID 66963)
-- Name: turno_programado turno_programado_tipo_turno_id_fkey; Type: FK CONSTRAINT; Schema: planillas; Owner: postgres
--

ALTER TABLE ONLY planillas.turno_programado
    ADD CONSTRAINT turno_programado_tipo_turno_id_fkey FOREIGN KEY (tipo_turno_id) REFERENCES planillas.tipo_turno(tipo_turno_id);


--
-- TOC entry 7264 (class 2606 OID 64288)
-- Name: anticipo anticipo_pago_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.anticipo
    ADD CONSTRAINT anticipo_pago_id_fkey FOREIGN KEY (pago_id) REFERENCES recepcion.pago(pago_id);


--
-- TOC entry 7265 (class 2606 OID 64293)
-- Name: anticipo anticipo_reserva_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.anticipo
    ADD CONSTRAINT anticipo_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES recepcion.reserva(reserva_id);


--
-- TOC entry 7351 (class 2606 OID 65355)
-- Name: aplicacion_anticipo aplicacion_anticipo_anticipo_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_anticipo
    ADD CONSTRAINT aplicacion_anticipo_anticipo_id_fkey FOREIGN KEY (anticipo_id) REFERENCES recepcion.anticipo(anticipo_id);


--
-- TOC entry 7352 (class 2606 OID 65360)
-- Name: aplicacion_anticipo aplicacion_anticipo_movimiento_cuenta_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_anticipo
    ADD CONSTRAINT aplicacion_anticipo_movimiento_cuenta_id_fkey FOREIGN KEY (movimiento_cuenta_id) REFERENCES recepcion.movimiento_cuenta(movimiento_cuenta_id);


--
-- TOC entry 7353 (class 2606 OID 65370)
-- Name: aplicacion_anticipo aplicacion_anticipo_usuario_anulacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_anticipo
    ADD CONSTRAINT aplicacion_anticipo_usuario_anulacion_id_fkey FOREIGN KEY (usuario_anulacion_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7354 (class 2606 OID 65365)
-- Name: aplicacion_anticipo aplicacion_anticipo_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_anticipo
    ADD CONSTRAINT aplicacion_anticipo_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7347 (class 2606 OID 65319)
-- Name: aplicacion_pago aplicacion_pago_movimiento_cuenta_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_pago
    ADD CONSTRAINT aplicacion_pago_movimiento_cuenta_id_fkey FOREIGN KEY (movimiento_cuenta_id) REFERENCES recepcion.movimiento_cuenta(movimiento_cuenta_id);


--
-- TOC entry 7348 (class 2606 OID 65314)
-- Name: aplicacion_pago aplicacion_pago_pago_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_pago
    ADD CONSTRAINT aplicacion_pago_pago_id_fkey FOREIGN KEY (pago_id) REFERENCES recepcion.pago(pago_id);


--
-- TOC entry 7349 (class 2606 OID 65329)
-- Name: aplicacion_pago aplicacion_pago_usuario_anulacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_pago
    ADD CONSTRAINT aplicacion_pago_usuario_anulacion_id_fkey FOREIGN KEY (usuario_anulacion_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7350 (class 2606 OID 65324)
-- Name: aplicacion_pago aplicacion_pago_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.aplicacion_pago
    ADD CONSTRAINT aplicacion_pago_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7225 (class 2606 OID 63710)
-- Name: capacidad_grupo capacidad_grupo_capacidad_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.capacidad_grupo
    ADD CONSTRAINT capacidad_grupo_capacidad_id_fkey FOREIGN KEY (capacidad_id) REFERENCES recepcion.capacidad(capacidad_id);


--
-- TOC entry 7226 (class 2606 OID 63715)
-- Name: capacidad_grupo capacidad_grupo_grupo_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.capacidad_grupo
    ADD CONSTRAINT capacidad_grupo_grupo_id_fkey FOREIGN KEY (grupo_id) REFERENCES recepcion.grupo(grupo_id);


--
-- TOC entry 7328 (class 2606 OID 65126)
-- Name: comanda comanda_almacen_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.comanda
    ADD CONSTRAINT comanda_almacen_id_fkey FOREIGN KEY (almacen_id) REFERENCES inventario.almacen(almacen_id);


--
-- TOC entry 7329 (class 2606 OID 65131)
-- Name: comanda comanda_movimiento_inventario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.comanda
    ADD CONSTRAINT comanda_movimiento_inventario_id_fkey FOREIGN KEY (movimiento_inventario_id) REFERENCES inventario.movimiento_inventario(movimiento_id);


--
-- TOC entry 7330 (class 2606 OID 65116)
-- Name: comanda comanda_registro_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.comanda
    ADD CONSTRAINT comanda_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id);


--
-- TOC entry 7331 (class 2606 OID 65121)
-- Name: comanda comanda_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.comanda
    ADD CONSTRAINT comanda_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7233 (class 2606 OID 63840)
-- Name: composicion_cama composicion_cama_cama_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.composicion_cama
    ADD CONSTRAINT composicion_cama_cama_id_fkey FOREIGN KEY (cama_id) REFERENCES recepcion.cama(cama_id);


--
-- TOC entry 7234 (class 2606 OID 63845)
-- Name: composicion_cama composicion_cama_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.composicion_cama
    ADD CONSTRAINT composicion_cama_lenceria_id_fkey FOREIGN KEY (lenceria_id) REFERENCES recepcion.lenceria(lenceria_id);


--
-- TOC entry 7235 (class 2606 OID 63866)
-- Name: config_habitacion_lenceria config_habitacion_lenceria_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.config_habitacion_lenceria
    ADD CONSTRAINT config_habitacion_lenceria_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7236 (class 2606 OID 63871)
-- Name: config_habitacion_lenceria config_habitacion_lenceria_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.config_habitacion_lenceria
    ADD CONSTRAINT config_habitacion_lenceria_lenceria_id_fkey FOREIGN KEY (lenceria_id) REFERENCES recepcion.lenceria(lenceria_id);


--
-- TOC entry 7332 (class 2606 OID 65156)
-- Name: detalle_comanda detalle_comanda_comanda_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_comanda
    ADD CONSTRAINT detalle_comanda_comanda_id_fkey FOREIGN KEY (comanda_id) REFERENCES recepcion.comanda(comanda_id) ON DELETE CASCADE;


--
-- TOC entry 7333 (class 2606 OID 65166)
-- Name: detalle_comanda detalle_comanda_detalle_movimiento_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_comanda
    ADD CONSTRAINT detalle_comanda_detalle_movimiento_id_fkey FOREIGN KEY (detalle_movimiento_id) REFERENCES inventario.detalle_movimiento(detalle_movimiento_id);


--
-- TOC entry 7334 (class 2606 OID 65161)
-- Name: detalle_comanda detalle_comanda_producto_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_comanda
    ADD CONSTRAINT detalle_comanda_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7355 (class 2606 OID 65400)
-- Name: detalle_devolucion detalle_devolucion_anticipo_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_devolucion
    ADD CONSTRAINT detalle_devolucion_anticipo_id_fkey FOREIGN KEY (anticipo_id) REFERENCES recepcion.anticipo(anticipo_id);


--
-- TOC entry 7356 (class 2606 OID 65410)
-- Name: detalle_devolucion detalle_devolucion_aplicacion_anticipo_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_devolucion
    ADD CONSTRAINT detalle_devolucion_aplicacion_anticipo_id_fkey FOREIGN KEY (aplicacion_anticipo_id) REFERENCES recepcion.aplicacion_anticipo(aplicacion_anticipo_id);


--
-- TOC entry 7357 (class 2606 OID 65405)
-- Name: detalle_devolucion detalle_devolucion_aplicacion_pago_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_devolucion
    ADD CONSTRAINT detalle_devolucion_aplicacion_pago_id_fkey FOREIGN KEY (aplicacion_pago_id) REFERENCES recepcion.aplicacion_pago(aplicacion_pago_id);


--
-- TOC entry 7358 (class 2606 OID 65390)
-- Name: detalle_devolucion detalle_devolucion_devolucion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_devolucion
    ADD CONSTRAINT detalle_devolucion_devolucion_id_fkey FOREIGN KEY (devolucion_id) REFERENCES recepcion.devolucion(devolucion_id) ON DELETE RESTRICT;


--
-- TOC entry 7359 (class 2606 OID 65395)
-- Name: detalle_devolucion detalle_devolucion_pago_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_devolucion
    ADD CONSTRAINT detalle_devolucion_pago_id_fkey FOREIGN KEY (pago_id) REFERENCES recepcion.pago(pago_id);


--
-- TOC entry 7263 (class 2606 OID 64265)
-- Name: detalle_pago detalle_pago_pago_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_pago
    ADD CONSTRAINT detalle_pago_pago_id_fkey FOREIGN KEY (pago_id) REFERENCES recepcion.pago(pago_id) ON DELETE CASCADE;


--
-- TOC entry 7338 (class 2606 OID 65223)
-- Name: detalle_servicio detalle_servicio_servicio_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.detalle_servicio
    ADD CONSTRAINT detalle_servicio_servicio_id_fkey FOREIGN KEY (servicio_id) REFERENCES recepcion.servicio(servicio_id);


--
-- TOC entry 7267 (class 2606 OID 64328)
-- Name: devolucion devolucion_registro_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion
    ADD CONSTRAINT devolucion_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id);


--
-- TOC entry 7268 (class 2606 OID 64333)
-- Name: devolucion devolucion_reserva_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion
    ADD CONSTRAINT devolucion_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES recepcion.reserva(reserva_id);


--
-- TOC entry 7269 (class 2606 OID 64343)
-- Name: devolucion devolucion_usuario_aprueba_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion
    ADD CONSTRAINT devolucion_usuario_aprueba_id_fkey FOREIGN KEY (usuario_aprueba_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7270 (class 2606 OID 64348)
-- Name: devolucion devolucion_usuario_realiza_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion
    ADD CONSTRAINT devolucion_usuario_realiza_id_fkey FOREIGN KEY (usuario_realiza_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7271 (class 2606 OID 64338)
-- Name: devolucion devolucion_usuario_solicita_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.devolucion
    ADD CONSTRAINT devolucion_usuario_solicita_id_fkey FOREIGN KEY (usuario_solicita_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7238 (class 2606 OID 63928)
-- Name: estancia estancia_hospedaje_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.estancia
    ADD CONSTRAINT estancia_hospedaje_id_fkey FOREIGN KEY (hospedaje_id) REFERENCES recepcion.hospedaje(hospedaje_id);


--
-- TOC entry 7266 (class 2606 OID 64298)
-- Name: anticipo fk_anticipo_pago_reserva; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.anticipo
    ADD CONSTRAINT fk_anticipo_pago_reserva FOREIGN KEY (pago_id, reserva_id) REFERENCES recepcion.pago(pago_id, reserva_id);


--
-- TOC entry 7231 (class 2606 OID 75624)
-- Name: lenceria fk_lenceria_producto; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.lenceria
    ADD CONSTRAINT fk_lenceria_producto FOREIGN KEY (producto_id) REFERENCES inventario.producto(producto_id);


--
-- TOC entry 7239 (class 2606 OID 75719)
-- Name: reserva fk_reserva_grupo; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.reserva
    ADD CONSTRAINT fk_reserva_grupo FOREIGN KEY (grupo_reserva_id) REFERENCES recepcion.grupo_reserva(grupo_reserva_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7240 (class 2606 OID 65419)
-- Name: reserva fk_reserva_hospedaje_habitacion; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE recepcion.reserva 
		ADD CONSTRAINT fk_reserva_hospedaje_habitacion FOREIGN KEY (hospedaje_id, habitacion_id) REFERENCES recepcion.hospedaje (hospedaje_id, habitacion_id)
    DEFERRABLE INITIALLY DEFERRED;

--
-- TOC entry 7494 (class 2606 OID 75709)
-- Name: grupo_reserva grupo_reserva_persona_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.grupo_reserva
    ADD CONSTRAINT grupo_reserva_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES comun.persona(persona_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7495 (class 2606 OID 75714)
-- Name: grupo_reserva grupo_reserva_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.grupo_reserva
    ADD CONSTRAINT grupo_reserva_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7229 (class 2606 OID 63775)
-- Name: habitacion_cama habitacion_cama_cama_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama
    ADD CONSTRAINT habitacion_cama_cama_id_fkey FOREIGN KEY (cama_id) REFERENCES recepcion.cama(cama_id);


--
-- TOC entry 7230 (class 2606 OID 63770)
-- Name: habitacion_cama habitacion_cama_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama
    ADD CONSTRAINT habitacion_cama_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7492 (class 2606 OID 75672)
-- Name: habitacion_cama_lenceria habitacion_cama_lenceria_habitacion_cama_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama_lenceria
    ADD CONSTRAINT habitacion_cama_lenceria_habitacion_cama_id_fkey FOREIGN KEY (habitacion_cama_id) REFERENCES recepcion.habitacion_cama(habitacion_cama_id);


--
-- TOC entry 7493 (class 2606 OID 75677)
-- Name: habitacion_cama_lenceria habitacion_cama_lenceria_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_cama_lenceria
    ADD CONSTRAINT habitacion_cama_lenceria_lenceria_id_fkey FOREIGN KEY (lenceria_id) REFERENCES recepcion.lenceria(lenceria_id);


--
-- TOC entry 7223 (class 2606 OID 63668)
-- Name: habitacion habitacion_categoria_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion
    ADD CONSTRAINT habitacion_categoria_id_fkey FOREIGN KEY (categoria_id) REFERENCES recepcion.categoria(categoria_id);


--
-- TOC entry 7489 (class 2606 OID 67449)
-- Name: habitacion_grupo habitacion_grupo_grupo_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_grupo
    ADD CONSTRAINT habitacion_grupo_grupo_id_fkey FOREIGN KEY (grupo_id) REFERENCES recepcion.grupo(grupo_id);


--
-- TOC entry 7490 (class 2606 OID 67444)
-- Name: habitacion_grupo habitacion_grupo_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion_grupo
    ADD CONSTRAINT habitacion_grupo_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7224 (class 2606 OID 63673)
-- Name: habitacion habitacion_nivel_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.habitacion
    ADD CONSTRAINT habitacion_nivel_id_fkey FOREIGN KEY (nivel_id) REFERENCES recepcion.nivel(nivel_id);


--
-- TOC entry 7496 (class 2606 OID 75740)
-- Name: historial_reserva historial_reserva_reserva_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.historial_reserva
    ADD CONSTRAINT historial_reserva_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES recepcion.reserva(reserva_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7497 (class 2606 OID 75745)
-- Name: historial_reserva historial_reserva_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.historial_reserva
    ADD CONSTRAINT historial_reserva_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7237 (class 2606 OID 63905)
-- Name: hospedaje hospedaje_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.hospedaje
    ADD CONSTRAINT hospedaje_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7491 (class 2606 OID 75649)
-- Name: imagen_habitacion imagen_habitacion_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.imagen_habitacion
    ADD CONSTRAINT imagen_habitacion_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id) ON DELETE CASCADE;


--
-- TOC entry 7232 (class 2606 OID 63819)
-- Name: lenceria lenceria_categoria_lenceria_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.lenceria
    ADD CONSTRAINT lenceria_categoria_lenceria_id_fkey FOREIGN KEY (categoria_lenceria_id) REFERENCES recepcion.categoria_lenceria(categoria_lenceria_id);


--
-- TOC entry 7253 (class 2606 OID 64152)
-- Name: mensaje mensaje_persona_origen_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.mensaje
    ADD CONSTRAINT mensaje_persona_origen_id_fkey FOREIGN KEY (persona_origen_id) REFERENCES comun.persona(persona_id);


--
-- TOC entry 7254 (class 2606 OID 64137)
-- Name: mensaje mensaje_registro_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.mensaje
    ADD CONSTRAINT mensaje_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id);


--
-- TOC entry 7255 (class 2606 OID 64142)
-- Name: mensaje mensaje_reserva_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.mensaje
    ADD CONSTRAINT mensaje_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES recepcion.reserva(reserva_id);


--
-- TOC entry 7256 (class 2606 OID 64147)
-- Name: mensaje mensaje_usuario_origen_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.mensaje
    ADD CONSTRAINT mensaje_usuario_origen_id_fkey FOREIGN KEY (usuario_origen_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7339 (class 2606 OID 65277)
-- Name: movimiento_cuenta movimiento_cuenta_anticipo_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_anticipo_id_fkey FOREIGN KEY (anticipo_id) REFERENCES recepcion.anticipo(anticipo_id);


--
-- TOC entry 7340 (class 2606 OID 65262)
-- Name: movimiento_cuenta movimiento_cuenta_comanda_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_comanda_id_fkey FOREIGN KEY (comanda_id) REFERENCES recepcion.comanda(comanda_id);


--
-- TOC entry 7341 (class 2606 OID 65282)
-- Name: movimiento_cuenta movimiento_cuenta_devolucion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_devolucion_id_fkey FOREIGN KEY (devolucion_id) REFERENCES recepcion.devolucion(devolucion_id);


--
-- TOC entry 7342 (class 2606 OID 65257)
-- Name: movimiento_cuenta movimiento_cuenta_estancia_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_estancia_id_fkey FOREIGN KEY (estancia_id) REFERENCES recepcion.estancia(estancia_id);


--
-- TOC entry 7343 (class 2606 OID 65272)
-- Name: movimiento_cuenta movimiento_cuenta_pago_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_pago_id_fkey FOREIGN KEY (pago_id) REFERENCES recepcion.pago(pago_id);


--
-- TOC entry 7344 (class 2606 OID 65287)
-- Name: movimiento_cuenta movimiento_cuenta_registrado_por_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_registrado_por_usuario_id_fkey FOREIGN KEY (registrado_por_usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7345 (class 2606 OID 65252)
-- Name: movimiento_cuenta movimiento_cuenta_registro_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id);


--
-- TOC entry 7346 (class 2606 OID 65267)
-- Name: movimiento_cuenta movimiento_cuenta_servicio_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.movimiento_cuenta
    ADD CONSTRAINT movimiento_cuenta_servicio_id_fkey FOREIGN KEY (servicio_id) REFERENCES recepcion.servicio(servicio_id);


--
-- TOC entry 7259 (class 2606 OID 64248)
-- Name: pago pago_metodo_pago_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.pago
    ADD CONSTRAINT pago_metodo_pago_id_fkey FOREIGN KEY (metodo_pago_id) REFERENCES recepcion.metodo_pago(metodo_pago_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7260 (class 2606 OID 64233)
-- Name: pago pago_registro_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.pago
    ADD CONSTRAINT pago_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id);


--
-- TOC entry 7261 (class 2606 OID 64238)
-- Name: pago pago_reserva_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.pago
    ADD CONSTRAINT pago_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES recepcion.reserva(reserva_id);


--
-- TOC entry 7262 (class 2606 OID 64243)
-- Name: pago pago_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.pago
    ADD CONSTRAINT pago_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7244 (class 2606 OID 64005)
-- Name: persona_reserva persona_reserva_persona_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.persona_reserva
    ADD CONSTRAINT persona_reserva_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES comun.persona(persona_id);


--
-- TOC entry 7245 (class 2606 OID 64000)
-- Name: persona_reserva persona_reserva_reserva_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.persona_reserva
    ADD CONSTRAINT persona_reserva_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES recepcion.reserva(reserva_id) ON DELETE CASCADE;


--
-- TOC entry 7246 (class 2606 OID 64065)
-- Name: registro registro_carpeta_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro
    ADD CONSTRAINT registro_carpeta_id_fkey FOREIGN KEY (carpeta_id) REFERENCES recepcion.carpeta(carpeta_id);


--
-- TOC entry 7247 (class 2606 OID 64070)
-- Name: registro registro_hospedaje_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro
    ADD CONSTRAINT registro_hospedaje_id_fkey FOREIGN KEY (hospedaje_id) REFERENCES recepcion.hospedaje(hospedaje_id);


--
-- TOC entry 7251 (class 2606 OID 64112)
-- Name: registro_persona registro_persona_persona_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro_persona
    ADD CONSTRAINT registro_persona_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES comun.persona(persona_id);


--
-- TOC entry 7252 (class 2606 OID 64107)
-- Name: registro_persona registro_persona_registro_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro_persona
    ADD CONSTRAINT registro_persona_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id) ON DELETE CASCADE;


--
-- TOC entry 7248 (class 2606 OID 64075)
-- Name: registro registro_reserva_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro
    ADD CONSTRAINT registro_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES recepcion.reserva(reserva_id);


--
-- TOC entry 7249 (class 2606 OID 64080)
-- Name: registro registro_usuario_check_in_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro
    ADD CONSTRAINT registro_usuario_check_in_id_fkey FOREIGN KEY (usuario_check_in_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7250 (class 2606 OID 64085)
-- Name: registro registro_usuario_check_out_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.registro
    ADD CONSTRAINT registro_usuario_check_out_id_fkey FOREIGN KEY (usuario_check_out_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7241 (class 2606 OID 63974)
-- Name: reserva reserva_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.reserva
    ADD CONSTRAINT reserva_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7242 (class 2606 OID 63969)
-- Name: reserva reserva_hospedaje_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.reserva
    ADD CONSTRAINT reserva_hospedaje_id_fkey FOREIGN KEY (hospedaje_id) REFERENCES recepcion.hospedaje(hospedaje_id);


--
-- TOC entry 7243 (class 2606 OID 63979)
-- Name: reserva reserva_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.reserva
    ADD CONSTRAINT reserva_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7257 (class 2606 OID 64173)
-- Name: seguimiento_mensaje seguimiento_mensaje_mensaje_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.seguimiento_mensaje
    ADD CONSTRAINT seguimiento_mensaje_mensaje_id_fkey FOREIGN KEY (mensaje_id) REFERENCES recepcion.mensaje(mensaje_id) ON DELETE CASCADE;


--
-- TOC entry 7258 (class 2606 OID 64178)
-- Name: seguimiento_mensaje seguimiento_mensaje_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.seguimiento_mensaje
    ADD CONSTRAINT seguimiento_mensaje_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7335 (class 2606 OID 65190)
-- Name: servicio servicio_registro_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.servicio
    ADD CONSTRAINT servicio_registro_id_fkey FOREIGN KEY (registro_id) REFERENCES recepcion.registro(registro_id);


--
-- TOC entry 7336 (class 2606 OID 65200)
-- Name: servicio servicio_tipo_servicio_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.servicio
    ADD CONSTRAINT servicio_tipo_servicio_id_fkey FOREIGN KEY (tipo_servicio_id) REFERENCES recepcion.tipo_servicio(tipo_servicio_id) ON UPDATE RESTRICT ON DELETE RESTRICT;


--
-- TOC entry 7337 (class 2606 OID 65195)
-- Name: servicio servicio_usuario_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.servicio
    ADD CONSTRAINT servicio_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES comun.usuario(usuario_id);


--
-- TOC entry 7227 (class 2606 OID 63737)
-- Name: tipo_servicio_habitacion tipo_servicio_habitacion_habitacion_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.tipo_servicio_habitacion
    ADD CONSTRAINT tipo_servicio_habitacion_habitacion_id_fkey FOREIGN KEY (habitacion_id) REFERENCES recepcion.habitacion(habitacion_id);


--
-- TOC entry 7228 (class 2606 OID 63732)
-- Name: tipo_servicio_habitacion tipo_servicio_habitacion_tipo_servicio_id_fkey; Type: FK CONSTRAINT; Schema: recepcion; Owner: postgres
--

ALTER TABLE ONLY recepcion.tipo_servicio_habitacion
    ADD CONSTRAINT tipo_servicio_habitacion_tipo_servicio_id_fkey FOREIGN KEY (tipo_servicio_id) REFERENCES recepcion.tipo_servicio(tipo_servicio_id);


-- Completed on 2026-12-30 11:46:22

--
-- PostgreSQL database dump complete
--


-- ============================================================================
-- INTEGRACION CHI -> GHI (adaptacion compatible)
-- ============================================================================
-- Este bloque integra los campos de trazabilidad/idempotencia del motor de
-- asientos CHI sobre la tabla contabilidad.asiento_contable ya existente en GHI.
-- No se vuelven a crear tablas contables ni operativas que ya tienen su
-- equivalente en GHI. Las tablas CHI cargo_hospedaje, pago, pago_detalle,
-- anticipo, devolucion, devolucion_detalle, compra_detalle, proveedor, etc.
-- se corresponden con modelos existentes en recepcion/inventario/contabilidad.
-- La logica de negocio debe adaptarse en backend; no duplicar esos modelos.
--
-- IMPORTANTE: archivo para BASE NUEVA Y VACIA. No ejecutar sobre una BD GHI
-- productiva existente. Para esa BD se debe preparar y probar una migracion
-- incremental independiente, con respaldo y plan de rollback.
-- ============================================================================

-- Las columnas de trazabilidad/idempotencia ya forman parte del CREATE TABLE
-- contabilidad.asiento_contable. Se crean indices parciales para mantener
-- unicidad solo cuando se informa una clave/origen.
COMMENT ON COLUMN contabilidad.asiento_contable.fecha_origen IS
    'Fecha del evento operativo que origina el asiento; puede diferir de la fecha contable.';
COMMENT ON COLUMN contabilidad.asiento_contable.origen_tipo IS
    'Tipo de modulo/evento de origen del asiento (reservas, ingreso, gasto, compra, tesoreria, etc.).';
COMMENT ON COLUMN contabilidad.asiento_contable.origen_id IS
    'Identificador externo del registro operativo que origina el asiento.';
COMMENT ON COLUMN contabilidad.asiento_contable.idempotency_key IS
    'Clave idempotente para impedir la generacion duplicada de un asiento desde el backend.';

CREATE UNIQUE INDEX uq_asiento_idempotency
    ON contabilidad.asiento_contable (idempotency_key)
    WHERE idempotency_key IS NOT NULL;

CREATE UNIQUE INDEX uq_asiento_origen
    ON contabilidad.asiento_contable (origen_tipo, origen_id)
    WHERE origen_tipo IS NOT NULL AND origen_id IS NOT NULL;

-- ============================================================================
-- MATRIZ DE ADAPTACION DE TABLAS CHI
-- ============================================================================
-- Las siguientes tablas CHI NO se crean nuevamente porque GHI ya posee los
-- modelos equivalentes indicados. Los repositorios CHI se adaptaran a estos
-- nombres y columnas en la fase de backend:
--   CHI metodo_pago          -> recepcion.metodo_pago
--   CHI pago                 -> recepcion.pago
--   CHI pago_detalle         -> recepcion.detalle_pago
--   CHI anticipo             -> recepcion.anticipo
--   CHI aplicacion_anticipo  -> recepcion.aplicacion_anticipo
--   CHI aplicacion_pago      -> recepcion.aplicacion_pago
--   CHI devolucion           -> recepcion.devolucion
--   CHI devolucion_detalle   -> recepcion.detalle_devolucion
--   CHI proveedor            -> inventario.proveedor
--   CHI compra               -> inventario.compra
--   CHI compra_detalle       -> inventario.detalle_compra
--   CHI gasto                -> contabilidad.gasto
--   CHI gasto_pago           -> contabilidad.gasto_pago
--   CHI cargo_hospedaje      -> modelo de cargos/hospedajes de recepcion
--   CHI ingreso              -> flujo de ingresos de recepcion/contabilidad
--   CHI anulacion_cargo      -> flujo de anulacion de cargos de recepcion
--   CHI compra_pago          -> revisar como aplicacion/pago de compra en backend;
--                             no crear tabla duplicada sin definir su ciclo de vida.
--
-- Las 21 tablas contables coincidentes conservan la definicion de GHI, que
-- contiene las claves foraneas y particularidades de integracion hotelera.
-- En especial, se conserva contabilidad.apertura_caja.cuenta_bancaria_qr_id
-- y el modelo tipado de referencias de contabilidad.movimiento_tesoreria.
-- ============================================================================

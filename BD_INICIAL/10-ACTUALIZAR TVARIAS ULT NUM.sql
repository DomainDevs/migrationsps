

-- actualizar tult_nro_op_suc
UPDATE dbo.tult_nro_op_suc
SET nro_op = (SELECT MAX(nro_op) FROM mop)


-- actualizar tvarias_ult_nro_stro_op_header
UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_stro_op) FROM tmp_stro_op_header)
WHERE txt_nom_tabla = 'tmp_stro_op_header'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_stro_op)  FROM tmp_stro_op_pagos)
WHERE txt_nom_tabla = 'tmp_stro_op_pagos'
GO


UPDATE tramo_suc
SET ult_nro_aut_tec = (SELECT max(nro_aut_tec) FROM stro_op_header)
GO

UPDATE tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_recepcion)+1 FROM stro_recepcion_gm)
WHERE txt_nom_tabla ='id_recepcion'
go


UPDATE tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_recepcion)+1 FROM stro_recepcion_gm)
WHERE txt_nom_tabla ='stro_recepcion_gm'
go

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_stro) FROM tmp_estim_header_datos_adic)
WHERE txt_nom_tabla = 'tmp_reclamo'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id) FROM tmp_calcula_imp)
WHERE txt_nom_tabla = 'tmp_calcula_imp'
go




---Actualiza ultimo numero de cotización
DECLARE @ult_nro_cotizacion INT;
SELECT @ult_nro_cotizacion = isnull(max(id_pv),0) FROM cot_pv_header

UPDATE dbo.tult_id_pv_wkf_suc
SET nro_ultimo = @ult_nro_cotizacion
WHERE cod_suc = 1
GO

--Actualiza ultimo numero de wkf 
DECLARE @ult_nro_wkf INT;
SELECT @ult_nro_wkf = isnull(max(id_pv),0) FROM pv_header

UPDATE dbo.tult_id_pv_suc
SET nro_ultimo = @ult_nro_wkf
WHERE cod_suc = 1
GO

--Actualiza ultimo numero de polizas
UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 32)
WHERE cod_ramo = 32 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 34)
WHERE cod_ramo = 34 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 35)
WHERE cod_ramo = 35 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 36)
WHERE cod_ramo = 36 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 37)
WHERE cod_ramo = 37 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 38)
WHERE cod_ramo = 38 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 39)
WHERE cod_ramo = 39 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 40)
WHERE cod_ramo = 40 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT isnull(max(nro_pol),0) FROM pv_header WHERE cod_ramo = 41)
WHERE cod_ramo = 41 AND cod_suc = 1
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_agente) FROM magente)
WHERE txt_nom_tabla = 'magente'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_aseg) FROM maseg_header)
WHERE txt_nom_tabla = 'maseg_header'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_empleado) FROM mempleado)
WHERE txt_nom_tabla = 'mempleado'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_persona) FROM mpersona)
WHERE txt_nom_tabla = 'mpersona'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_pres) FROM mpres)
WHERE txt_nom_tabla = 'mpres'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_tercero) FROM mtercero)
WHERE txt_nom_tabla = 'mtercero'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_pv) FROM pv_header)
WHERE txt_nom_tabla = 'pv_header'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_producto) FROM tvprod_header)
WHERE txt_nom_tabla = 'tvprod_header'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_tabla) FROM tv_stoploss_header_gm)
WHERE txt_nom_tabla = 'tv_stoploss_header_gm'
GO


-- Ultimos numeros enviados el 11/03/2021
---Actualiza ultimo numero de cotización
DECLARE @ult_nro_cotizacion INT;
SELECT @ult_nro_cotizacion = isnull(max(id_pv),0) FROM cot_pv_header

UPDATE dbo.tult_id_pv_wkf_suc
SET nro_ultimo = @ult_nro_cotizacion
WHERE cod_suc = 1
GO

--Actualiza ultimo numero de wkf 
DECLARE @ult_nro_wkf INT;
SELECT @ult_nro_wkf = isnull(max(id_pv),0) FROM pv_header

UPDATE dbo.tult_id_pv_suc
SET nro_ultimo = @ult_nro_wkf
WHERE cod_suc = 1
GO

--Actualiza ultimo numero de polizas
UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 32)
WHERE cod_ramo = 32 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 34)
WHERE cod_ramo = 34 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 35)
WHERE cod_ramo = 35 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 36)
WHERE cod_ramo = 36 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 37)
WHERE cod_ramo = 37 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 38)
WHERE cod_ramo = 38 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 39)
WHERE cod_ramo = 39 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT max(nro_pol) FROM pv_header WHERE cod_ramo = 40)
WHERE cod_ramo = 40 AND cod_suc = 1
GO

UPDATE dbo.tramo_suc
SET ult_nro_poliza = (SELECT isnull(max(nro_pol),0) FROM pv_header WHERE cod_ramo = 41)
WHERE cod_ramo = 41 AND cod_suc = 1
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_agente) FROM magente)
WHERE txt_nom_tabla = 'magente'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_aseg) FROM maseg_header)
WHERE txt_nom_tabla = 'maseg_header'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_empleado) FROM mempleado)
WHERE txt_nom_tabla = 'mempleado'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_persona) FROM mpersona)
WHERE txt_nom_tabla = 'mpersona'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_pres) FROM mpres)
WHERE txt_nom_tabla = 'mpres'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_tercero) FROM mtercero)
WHERE txt_nom_tabla = 'mtercero'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_pv) FROM pv_header)
WHERE txt_nom_tabla = 'pv_header'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(id_producto) FROM tvprod_header)
WHERE txt_nom_tabla = 'tvprod_header'
GO

UPDATE dbo.tvarias_ult_nro
SET nro_ultimo = (SELECT max(cod_tabla) FROM tv_stoploss_header_gm)
WHERE txt_nom_tabla = 'tv_stoploss_header_gm'
GO


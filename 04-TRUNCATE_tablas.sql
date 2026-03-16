 USE sise_atlantida_hn_parametros
 
TRUNCATE TABLE magente
TRUNCATE TABLE magente_comision
TRUNCATE TABLE magente_ramo
TRUNCATE TABLE maseg_deporte

DELETE FROM maseg_header
Where id_persona >= 0

delete from mcias_reas


DELETE FROM mpersona
where id_persona >=0

TRUNCATE TABLE mpersona_bitacora
TRUNCATE TABLE mpersona_conducto


DELETE FROM mpersona_dir
where id_persona >= 0

DELETE FROM mpersona_cuentas_bancarias
where id_persona >= 0


--TRUNCATE TABLE mpersona_impuesto

TRUNCATE TABLE mpersona_det
TRUNCATE TABLE mpersona_doc


DELETE FROM mpersona_telef
where id_persona >= 0

TRUNCATE TABLE mpres
TRUNCATE TABLE mpres_cpto
TRUNCATE TABLE mtercero
TRUNCATE TABLE tmenu_sistema
TRUNCATE TABLE magente_bitacora
TRUNCATE TABLE magente_comision_ramo_tec
TRUNCATE TABLE magente_dei_historial
TRUNCATE TABLE magente_saldo
TRUNCATE TABLE magente_varios
TRUNCATE TABLE maseg_header_bitacora
TRUNCATE TABLE mautoriz_pres
TRUNCATE TABLE mlineas_contrato
TRUNCATE TABLE mlineas_contrato_orden
TRUNCATE TABLE mreas_header
TRUNCATE TABLE mreas_imp
TRUNCATE TABLE mtramos_cias_reas
TRUNCATE TABLE magente_telef
TRUNCATE TABLE magente_facturacion
TRUNCATE TABLE mpersona_rep_legal 



TRUNCATE TABLE pv_header
TRUNCATE TABLE pv_pagador
TRUNCATE TABLE pv_pagador_coas
TRUNCATE TABLE pv_pagador_cuota
TRUNCATE TABLE pv_importe
TRUNCATE TABLE pv_pagador_eli
TRUNCATE TABLE pv_agente
TRUNCATE TABLE pv_porcentaje
TRUNCATE TABLE pv_agente_comis
TRUNCATE TABLE pv_texto
TRUNCATE TABLE pv_varios
TRUNCATE TABLE pv_pagador_rsr_cuota
TRUNCATE TABLE pv_pagador_cuota_eli
TRUNCATE TABLE pv_pagador_rsr_cuota_eli
TRUNCATE TABLE pv_obs
TRUNCATE TABLE pv_obs_sie
TRUNCATE TABLE di_cober_imp
TRUNCATE TABLE di_header
TRUNCATE TABLE di_pagador
TRUNCATE TABLE pv_agente_coas
TRUNCATE TABLE di_cober
TRUNCATE TABLE di_cober_deduc
TRUNCATE TABLE di_cober_imp_coas
TRUNCATE TABLE di_cober_MARS
TRUNCATE TABLE di_cober_recdesc
TRUNCATE TABLE di_cober_recdesc_coas
TRUNCATE TABLE di_cober_tarif
TRUNCATE TABLE di_cober_texto
TRUNCATE TABLE di_datos_au
TRUNCATE TABLE di_header_coas
TRUNCATE TABLE di_ISO_respuesta
TRUNCATE TABLE di_ISO_respuesta_concepto
TRUNCATE TABLE di_pagador_coas
TRUNCATE TABLE di_reas
TRUNCATE TABLE di_recdesc
TRUNCATE TABLE di_tarif
TRUNCATE TABLE di_texto
TRUNCATE TABLE pv_act
TRUNCATE TABLE pv_agente_comis_coas
TRUNCATE TABLE pv_anexo
TRUNCATE TABLE pv_anexo_texto
TRUNCATE TABLE pv_coas_cia
TRUNCATE TABLE pv_importe_coas
TRUNCATE TABLE pv_importe_concepto
TRUNCATE TABLE pv_obs_cobranzas
TRUNCATE TABLE pv_pagador_cuota_coas
TRUNCATE TABLE pv_pagador_rsr_cuota_coas
TRUNCATE TABLE rep_ope_operador
TRUNCATE TABLE reserva_retenida_personas
TRUNCATE TABLE pv_pagador_conducto

-- nueva
TRUNCATE TABLE pv_cargos_tarjetas
TRUNCATE TABLE cargos_tarjeta
TRUNCATE TABLE pv_adicional


TRUNCATE TABLE cob_header
TRUNCATE TABLE cob_importe
TRUNCATE TABLE cob_ramo
TRUNCATE TABLE cob_importe_coas
TRUNCATE TABLE cob_tipo_comprobante


TRUNCATE TABLE estim_header
TRUNCATE TABLE estim_importe
TRUNCATE TABLE stro_header
TRUNCATE TABLE stro_op_header
TRUNCATE TABLE stro_op_pagos
TRUNCATE TABLE stro_op_pagos_cpto
TRUNCATE TABLE estim_arp
TRUNCATE TABLE estim_cond
TRUNCATE TABLE estim_header_datos_adic
TRUNCATE TABLE estim_header_dir
TRUNCATE TABLE estim_reas_header
TRUNCATE TABLE estim_reas_imp
TRUNCATE TABLE estim_reas_relacion



TRUNCATE TABLE analisis
TRUNCATE TABLE asientos
TRUNCATE TABLE asientos_txt
TRUNCATE TABLE ch_asientos
TRUNCATE TABLE ch_mcb
TRUNCATE TABLE cheques_anulados
TRUNCATE TABLE mcb
TRUNCATE TABLE mcb_op
TRUNCATE TABLE mop
TRUNCATE TABLE mop_texto
TRUNCATE TABLE mp
TRUNCATE TABLE mp_impuesto_grupo_res
TRUNCATE TABLE recibo_header
TRUNCATE TABLE varios_op
TRUNCATE TABLE varios_op_docs
TRUNCATE TABLE varios_op_cpto
TRUNCATE TABLE varios_op_impuesto_grupo
TRUNCATE TABLE bol_dep_interna
TRUNCATE TABLE cartera_ch
TRUNCATE TABLE cartera_tarjeta
TRUNCATE TABLE cartera_usuarios
TRUNCATE TABLE cierre_conciliacion
TRUNCATE TABLE cob_ramo_contable
TRUNCATE TABLE di_au_puntaje
TRUNCATE TABLE hist_ch_mcb
TRUNCATE TABLE asientos_tipificados_cierres

TRUNCATE TABLE tproceso_sise_x_usuario

--Tablas que se solicitaron borrar
TRUNCATE TABLE solicitud
TRUNCATE TABLE tsolicitud_seguimiento


delete  from acrm_carac_esp
delete from acrm_clien_prod
delete from acrm_cliente   ---
delete from acrm_pais
delete from acrm_producto  ---
delete from acrm_transac
truncate table di_col_cober_ret 
delete from mcontrato
delete from masoc_lineas
delete from tvalores_asoc
delete from ttipo_asoc_lineas
delete from di_col_cober
delete from di_col
delete from di_col_fact
delete from di_col_persona_texto
delete from di_datos
delete from pv_col
delete from pv_col_categ
delete from pv_col_empresa
delete from pv_col_fact_categ
delete from pv_col_tasa
delete from pv_nro_endo
delete from pv_pagador
delete from stro_op_pagos_impuesto_grupo
delete from pvind_benef
delete from pvind_requisitos
delete from pvind_aseg 
delete from trubro_vue
delete from pvind_extraprimas
delete from solicitud_header
delete from stro_texto
delete from mpersona_impuesto
delete from varios_op_impuesto
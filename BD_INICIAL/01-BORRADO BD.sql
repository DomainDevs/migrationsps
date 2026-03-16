
---MODULO COMERCIAL

TRUNCATE TABLE mpersona 
TRUNCATE TABLE magente  
TRUNCATE TABLE magente_comision  
TRUNCATE TABLE magente_nivel 
TRUNCATE TABLE magente_ramo  
TRUNCATE TABLE magente_saldo  
TRUNCATE TABLE maseg_header 
--TRUNCATE TABLE maseg_deporte  
TRUNCATE TABLE maseg_prod  
TRUNCATE TABLE mpersona_conducto  
TRUNCATE TABLE mpersona_cuentas_bancarias  
TRUNCATE TABLE mpersona_dir  
--TRUNCATE TABLE mpersona_dir_electronica  
TRUNCATE TABLE mpersona_telef  
TRUNCATE TABLE mpersona_det  
TRUNCATE TABLE mpres  
TRUNCATE TABLE mpres_cpto  
TRUNCATE TABLE mtercero  
TRUNCATE TABLE mpersona_doc  
--TRUNCATE TABLE reserva_pol  
--TRUNCATE TABLE magente_telef  
--TRUNCATE TABLE magente_facturacion


---MODULO PRODUCCION

TRUNCATE TABLE pv_header  
TRUNCATE TABLE di_header  
TRUNCATE TABLE di_cober  
TRUNCATE TABLE di_cober_imp  
TRUNCATE TABLE di_col  
TRUNCATE TABLE di_col_benef  
TRUNCATE TABLE di_col_cober  
TRUNCATE TABLE di_col_fact  
TRUNCATE TABLE di_col_persona_texto  
TRUNCATE TABLE di_texto  
TRUNCATE TABLE pv_varios  
TRUNCATE TABLE pv_agente  
TRUNCATE TABLE pv_agente_comis  
TRUNCATE TABLE pv_col  
TRUNCATE TABLE pv_col_categ  
TRUNCATE TABLE pv_col_empresa  
TRUNCATE TABLE pv_col_fact  
TRUNCATE TABLE pv_col_fact_categ  
TRUNCATE TABLE pv_col_tasa  
TRUNCATE TABLE pv_eliminada  
TRUNCATE TABLE pv_importe  
TRUNCATE TABLE pv_nro_endo  
TRUNCATE TABLE pv_obs  
TRUNCATE TABLE pv_obs_sie  
TRUNCATE TABLE pv_pagador 
TRUNCATE TABLE pv_pagador_coas 
TRUNCATE TABLE pv_pagador_cuota  
TRUNCATE TABLE pv_pagador_cuota_coas  
TRUNCATE TABLE pv_pagador_eli  
TRUNCATE TABLE pv_pagador_cuota_eli  
TRUNCATE TABLE pv_pagador_rsr_cuota  
TRUNCATE TABLE pv_pagador_rsr_cuota_eli  
TRUNCATE TABLE pv_porcentaje  
TRUNCATE TABLE pv_texto  
TRUNCATE TABLE pvind_aseg  
TRUNCATE TABLE pvind_aseg_deporte  
TRUNCATE TABLE pvind_aseg_ocupacion  
TRUNCATE TABLE pvind_base_cobros  
TRUNCATE TABLE pvind_base_limites_comis  
TRUNCATE TABLE pvind_benef  
TRUNCATE TABLE pvind_calculo_comis  
TRUNCATE TABLE pvind_cobert  
TRUNCATE TABLE pvind_cobert_inc_cap  
TRUNCATE TABLE pvind_cobert_primas 
TRUNCATE TABLE pvind_comisiones_basicas  
TRUNCATE TABLE pvind_extraprimas  
TRUNCATE TABLE pvind_gral  
TRUNCATE TABLE pvind_ids_vida  
TRUNCATE TABLE pvind_requisitos  
TRUNCATE TABLE pvind_varios_vida  
TRUNCATE TABLE recibo_header  
TRUNCATE TABLE solicitud_header  
TRUNCATE TABLE pv_col_vigencias  
TRUNCATE TABLE pv_col_capitales  
TRUNCATE TABLE di_col_adicional  
TRUNCATE TABLE di_col_pagador  
TRUNCATE TABLE pv_pagador_conducto  
TRUNCATE TABLE pv_col_fact_cobert  

--MODULO COBRANZAS 
TRUNCATE TABLE cob_header  
TRUNCATE TABLE cob_importe  
TRUNCATE TABLE cob_ramo  
TRUNCATE TABLE cob_tipo_comprobante  
TRUNCATE TABLE cob_ramo_contable  

--MODULO CONTABILIDAD 
TRUNCATE TABLE mop  
TRUNCATE TABLE mcb  
TRUNCATE TABLE analisis 
TRUNCATE TABLE asientos  
TRUNCATE TABLE asientos_txt  
TRUNCATE TABLE bol_dep_interna  
TRUNCATE TABLE cartera_ch  
TRUNCATE TABLE cartera_tarjeta  
TRUNCATE TABLE cartera_usuarios 
TRUNCATE TABLE ch_asientos  
TRUNCATE TABLE ch_mcb  
TRUNCATE TABLE cheques_anulados  
TRUNCATE TABLE mcb_op  
TRUNCATE TABLE mop_texto  
TRUNCATE TABLE mp  
TRUNCATE TABLE mp_impuesto_grupo  
TRUNCATE TABLE mp_impuesto_grupo_res  
TRUNCATE TABLE polizas_diferidas  
TRUNCATE TABLE asientos_tipificados_cierres  


--MODULO RECLAMOS
TRUNCATE TABLE estim_acumulados_formulario_gm  
delete from  estim_header  
TRUNCATE TABLE estim_header_gm  
TRUNCATE TABLE estim_importe  
TRUNCATE TABLE estim_importe_gm  
TRUNCATE TABLE estim_mnc_gm  
TRUNCATE TABLE estim_texto  
TRUNCATE TABLE stro_header  
TRUNCATE TABLE stro_op_header  
TRUNCATE TABLE stro_op_pagos 
TRUNCATE TABLE stro_op_pagos_cpto  
TRUNCATE TABLE stro_op_pagos_impuesto_grupo  
TRUNCATE TABLE stro_recepcion_gm  
TRUNCATE TABLE stro_recepcion_obs_gm  
TRUNCATE TABLE stro_recepcion_seg_gm  
TRUNCATE TABLE stro_texto  

--MODULO REASEGURO 

TRUNCATE TABLE mreas_header
TRUNCATE TABLE mreas_imp
TRUNCATE TABLE estim_reas_relacion
TRUNCATE TABLE estim_reas_header
TRUNCATE TABLE estim_reas_imp
TRUNCATE TABLE stro_op_reas_relacion
TRUNCATE TABLE stro_op_reas_header
TRUNCATE TABLE stro_op_reas_imp




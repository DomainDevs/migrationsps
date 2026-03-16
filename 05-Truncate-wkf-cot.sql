USE sise_atlantida_hn_parametros
 
--primeras 55 tablas
delete from cot_di_au_conductores
GO

delete from  cot_di_cober
GO

delete from cot_di_cober_anexo
GO

delete from cot_di_cober_au_eq_esp
GO

delete from cot_di_cober_deduc
GO

delete from cot_di_cober_imp 
GO

delete from cot_di_cober_recdesc 
GO

delete from cot_di_cober_texto
GO

delete from cot_di_col
GO

delete from cot_di_col_cober
GO

delete from cot_di_col_cober_ext_des
go

delete from cot_di_col_cober_mov_suma_aseg
GO

delete from cot_di_col_cober_ret
GO

delete from cot_di_col_fact
GO


delete from cot_di_col_pagador
GO

delete from cot_di_datos_au
GO

delete from cot_di_datos_varios
GO

delete from cot_di_garantia_imagen
go

delete from cot_di_header
go

delete from cot_di_iso_respuesta
GO

delete from cot_di_iso_respuesta_concepto
go

delete from cot_di_pagador
go

delete from cot_di_preguntas_iso_plan
GO



-- ultimas 55 tablas

delete from cot_di_reas
GO

delete from cot_di_tarif
GO

delete from cot_di_texto
GO

delete from cot_pv_act
GO

delete from cot_pv_adicional
GO

delete from cot_pv_agente
GO 

delete from cot_pv_agente_comis
GO

delete from cot_pv_anexo
GO

delete from cot_pv_col
GO 

delete from cot_pv_col_capitales
GO

delete from cot_pv_col_categ
GO

delete from cot_pv_col_empresa
GO

delete from cot_pv_col_plan_pago
GO

delete from cot_pv_col_tasa
GO

delete from cot_pv_col_vigencias
GO

delete from cot_pv_header
GO

delete from cot_pv_importe
GO

delete from cot_pv_importe_concepto
GO

delete from cot_pv_obj_texto
GO

delete from cot_pv_pagador
GO

delete from cot_pv_pagador_cuota
GO

delete from cot_pv_pagador_rsr_cuota
GO

delete from cot_pv_porcentaje
GO

delete from cot_pv_texto
go

delete from cot_pv_varios
GO

-- Truncate wkf
TRUNCATE TABLE [dbo].[cat_cober_anexo_texto_wkf];
GO
TRUNCATE TABLE [dbo].[cat_cober_anexo_wkf];
GO
TRUNCATE TABLE [dbo].[cat_cober_deduc_wkf];
GO
TRUNCATE TABLE [dbo].[cat_cober_imp_wkf];
GO
TRUNCATE TABLE [dbo].[cat_cober_recdesc_wkf];
GO
DELETE FROM [dbo].[cat_cober_wkf];
GO
DELETE FROM [dbo].[cat_header_wkf];
GO
TRUNCATE TABLE [dbo].[cat_preguntas_iso_plan_wkf];
GO
TRUNCATE TABLE [dbo].[cgarantia_poliza_wkf];
GO
TRUNCATE TABLE [dbo].[comisiones_anticipo_wkf];
GO
TRUNCATE TABLE [dbo].[di_au_conductores_wkf];
GO
TRUNCATE TABLE [dbo].[di_au_puntaje_wkf];
GO
TRUNCATE TABLE [dbo].[di_benef_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_anexo_texto_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_anexo_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_au_anexo_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_au_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_au_eq_esp_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_au_eq_esp_ded_co_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_au_eq_esp_deduc_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_au_eq_esp_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_au_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_deduc_causa_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_deduc_causa_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_deduc_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_deduc_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_det_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_det_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_doble_int_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_imp_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_imp_reas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_imp_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_mars_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_min_casualty_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_recdesc_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_recdesc_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_tarif_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_texto_wkf];
GO
TRUNCATE TABLE [dbo].[di_cober_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_adicional_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_analisis_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_benef_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_cober_ext_des_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_cober_mov_suma_aseg_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_cober_reas_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_cober_ret_reas_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_cober_ret_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_cober_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_contributorio_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_exclus_diag_gm_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_fact_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_pagador_ramo_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_pagador_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_persona_texto_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_polizas_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_preexistencia_wkf];
GO
TRUNCATE TABLE [dbo].[di_col_requisito_wkf];
GO
DELETE FROM [dbo].[di_col_wkf];
GO
TRUNCATE TABLE [dbo].[di_datos_ag_wkf];
GO
TRUNCATE TABLE [dbo].[di_datos_au_wkf];
GO
TRUNCATE TABLE [dbo].[di_datos_tarif_wkf];
GO
TRUNCATE TABLE [dbo].[di_datos_varios_wkf];
GO
TRUNCATE TABLE [dbo].[di_datos_wkf];
GO
TRUNCATE TABLE [dbo].[di_header_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_header_wkf];
GO
TRUNCATE TABLE [dbo].[di_iso_respuesta_concepto_wkf];
GO
TRUNCATE TABLE [dbo].[di_iso_respuesta_wkf];
GO
TRUNCATE TABLE [dbo].[di_pagador_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_pagador_wkf];
GO
TRUNCATE TABLE [dbo].[di_ppreview_sisemi_wkf];
GO
TRUNCATE TABLE [dbo].[di_preguntas_iso_plan_wkf];
GO
TRUNCATE TABLE [dbo].[di_reas_deduc_coas_wkf];
GO
TRUNCATE TABLE [dbo].[di_reas_deduc_wkf];
GO
TRUNCATE TABLE [dbo].[di_reas_wkf];
GO
TRUNCATE TABLE [dbo].[di_recdesc_wkf];
GO
TRUNCATE TABLE [dbo].[di_sn_datos_au_wkf];
GO
TRUNCATE TABLE [dbo].[di_tarif_wkf];
GO
TRUNCATE TABLE [dbo].[di_texto_wkf];
GO
TRUNCATE TABLE [dbo].[estim_acumulados_frm_gm_wkf];
GO
TRUNCATE TABLE [dbo].[estim_cond_wkf];
GO
TRUNCATE TABLE [dbo].[estim_cpt_adic_wkf];
GO
TRUNCATE TABLE [dbo].[estim_deduc_wkf];
GO
TRUNCATE TABLE [dbo].[estim_dx_adic_wkf];
GO
TRUNCATE TABLE [dbo].[estim_header_gm_wkf];
GO
TRUNCATE TABLE [dbo].[estim_header_wkf];
GO
TRUNCATE TABLE [dbo].[estim_importe_coas_wkf];
GO
TRUNCATE TABLE [dbo].[estim_importe_gm_wkf];
GO
TRUNCATE TABLE [dbo].[estim_importe_wkf];
GO
TRUNCATE TABLE [dbo].[estim_mnc_gm_wkf];
GO
TRUNCATE TABLE [dbo].[estim_obs_calc_wkf];
GO
TRUNCATE TABLE [dbo].[estim_placa_terc_wkf];
GO
TRUNCATE TABLE [dbo].[estim_polizas_gm_wkf];
GO
TRUNCATE TABLE [dbo].[estim_texto_gm_wkf];
GO
TRUNCATE TABLE [dbo].[estim_texto_wkf];
GO
TRUNCATE TABLE [dbo].[ma_wkf];
GO
TRUNCATE TABLE [dbo].[maseg_header_wkf];
GO
TRUNCATE TABLE [dbo].[mpersona_conducto_wkf];
GO
TRUNCATE TABLE [dbo].[mpersona_wkf];
GO
TRUNCATE TABLE [dbo].[pv_acreedor_wkf];
GO
TRUNCATE TABLE [dbo].[pv_act_wkf];
GO
TRUNCATE TABLE [dbo].[pv_adicional_wkf];
GO
TRUNCATE TABLE [dbo].[pv_agente_coas_wkf];
GO
TRUNCATE TABLE [dbo].[pv_agente_comis_coas_wkf];
GO
TRUNCATE TABLE [dbo].[pv_agente_comis_wkf];
GO
TRUNCATE TABLE [dbo].[pv_agente_wkf];
GO
TRUNCATE TABLE [dbo].[pv_anexo_texto_wkf];
GO
TRUNCATE TABLE [dbo].[pv_anexo_wkf];
GO
TRUNCATE TABLE [dbo].[pv_benef_wkf];
GO
TRUNCATE TABLE [dbo].[pv_cambio_comis_coas_wkf];
GO
TRUNCATE TABLE [dbo].[pv_cambio_comis_wkf];
GO
TRUNCATE TABLE [dbo].[pv_cia_excess_wkf];
GO
TRUNCATE TABLE [dbo].[pv_cia_lider_wkf];
GO
TRUNCATE TABLE [dbo].[pv_cia_lider_wkf2];
GO
TRUNCATE TABLE [dbo].[pv_coas_cia_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_asegurados_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_capitales_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_categ_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_empresa_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_fact_categ_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_fact_cobert_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_fact_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_tasa_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_vigencias_wkf];
GO
TRUNCATE TABLE [dbo].[pv_col_wkf];
GO
DELETE FROM [dbo].[pv_cupon_header_wkf];
GO
TRUNCATE TABLE [dbo].[pv_cupon_wkf];
GO
DELETE FROM [dbo].[pv_header_wkf]; 
--select * from pv_header_wkf
GO
TRUNCATE TABLE [dbo].[pv_importe_coas_wkf];
GO
TRUNCATE TABLE [dbo].[pv_importe_concepto_wkf];
GO
TRUNCATE TABLE [dbo].[pv_importe_wkf];
GO
TRUNCATE TABLE [dbo].[pv_mars_wkf];
GO
TRUNCATE TABLE [dbo].[pv_nro_endo_wkf];
GO
TRUNCATE TABLE [dbo].[pv_obs_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_coas_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_concepto_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_cuota_asoc_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_cuota_coas_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_cuota_concepto_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_cuota_rec_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_cuota_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_rsr_cuota_coas_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_rsr_cuota_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_varios_wkf];
GO
TRUNCATE TABLE [dbo].[pv_pagador_wkf];
GO
TRUNCATE TABLE [dbo].[pv_porcentaje_ramo_wkf];
GO
TRUNCATE TABLE [dbo].[pv_porcentaje_wkf];
GO
TRUNCATE TABLE [dbo].[pv_recdesc_wkf];
GO
TRUNCATE TABLE [dbo].[pv_texto_adic_wkf];
GO
TRUNCATE TABLE [dbo].[pv_texto_wkf];
GO
TRUNCATE TABLE [dbo].[pv_varios_wkf];
GO
TRUNCATE TABLE [dbo].[recibo_header_gm_wkf];
GO
TRUNCATE TABLE [dbo].[resfondo_transaccion_wkf];
GO
TRUNCATE TABLE [dbo].[resfondo_wkf];
GO
TRUNCATE TABLE [dbo].[resproteccion_extra_wkf];
GO
TRUNCATE TABLE [dbo].[resproteccion_wkf];
GO
TRUNCATE TABLE [dbo].[stro_batch_det_wkf];
GO
TRUNCATE TABLE [dbo].[stro_batch_head_wkf];
GO
TRUNCATE TABLE [dbo].[stro_bitacora_batch_head_wkf];
GO
TRUNCATE TABLE [dbo].[stro_comis_tpa_wkf];
GO
TRUNCATE TABLE [dbo].[stro_header_gm_wkf];
GO
TRUNCATE TABLE [dbo].[stro_header_wkf];
GO
TRUNCATE TABLE [dbo].[stro_op_header_wkf];
GO
TRUNCATE TABLE [dbo].[stro_op_pagos_cpto_wkf];
GO
TRUNCATE TABLE [dbo].[stro_op_pagos_impu_grupo_wkf];
GO
TRUNCATE TABLE [dbo].[stro_op_pagos_impuesto_grupo_wkf];
GO
TRUNCATE TABLE [dbo].[stro_op_pagos_wkf];
GO
TRUNCATE TABLE [dbo].[stro_police_report_wkf];
GO
TRUNCATE TABLE [dbo].[stro_texto_wkf];
GO
TRUNCATE TABLE [dbo].[tdfpago_preview_wkf];
GO
TRUNCATE TABLE [dbo].[tdgenerales_wkf];
GO
TRUNCATE TABLE [dbo].[tdinc_preview_wkf];
GO




TRUNCATE TABLE [dbo].[vsol_agente_comis_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_agente_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_anexo_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_aseg_deporte_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_aseg_ocupacion_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_aseg_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_base_cobros_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_base_limites_comis_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_benef_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_calculo_comis_proy_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_calculo_comis_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_cob_header_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_cober_imp_reas_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_cober_imp_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_cobert_inc_cap_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_cobert_primas_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_cobert_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_cuotas_vu_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_det_cuotas_vu_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_di_cober_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_extraprimas_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_gral_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_header_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_importe_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_intermediario_comis_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_intermediario_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_obs_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_pagador_cuota_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_pagador_rsr_cuota_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_pagador_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_porcentaje_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_proceso_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_proyeccion_vu_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_proyeccion_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_reemplazos_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_requisitos_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_texto_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_varios_vida_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_varios_wkf];
GO
TRUNCATE TABLE [dbo].[vsol_vida_seguimiento_wkf];
GO

-- Limpiar tablas 03/01/2021
DELETE  FROM tmp_fac_vc_asegurados			
DELETE  FROM tmp_fac_vc_coberturas	
DELETE  FROM tmp_fac_vc_datos_poliza	
DELETE  FROM tmp_fac_vc_empresas	
DELETE  FROM tmp_fac_vc_categorias	
DELETE  FROM tmp_fac_vc_ext_des	
DELETE  FROM tmp_fac_vc_coberturas_categ	
DELETE  FROM tmp_fac_vc_prima_ramote_subramote	
DELETE  FROM tmp_fac_vc_coberturas_ret	
DELETE  FROM tmp_fac_vc_prima_coas	
DELETE  FROM tmp_fac_vc_idpvwkf_x_idtmp	
DELETE  FROM tmp_fac_vc_partic_total_coas	
DELETE FROM tmp_fac_vc_ext_des_ret 
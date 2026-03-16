
USE DBD_INICIAL_ATLANTIDAHN

EXEC SP_WFmpersona 
EXEC SP_WFmagente  
EXEC SP_WFmagente_comision  
EXEC SP_WFmagente_nivel 
EXEC SP_WFmagente_ramo  
EXEC SP_WFmagente_saldo 
EXEC SP_WFmaseg_header 
--EXEC SP_WFmaseg_deporte
EXEC SP_WFmaseg_prod 
EXEC SP_WFmpersona_conducto  
EXEC SP_WFmpersona_cuentas_bancarias  
EXEC SP_WFmpersona_dir  
--EXEC SP_WFmpersona_dir_electronica  
EXEC SP_WFmpersona_telef  
EXEC SP_WFmpersona_det  
EXEC SP_WFmpres  
EXEC SP_WFmpres_cpto  
EXEC SP_WFmtercero  
EXEC SP_WFmpersona_doc  
--EXEC SP_WFreserva_pol  
--EXEC SP_WFmagente_telef  
--EXEC SP_WFmagente_facturacion


--Produccion

EXEC SP_WFpv_header  
EXEC SP_WFdi_header  
EXEC SP_WFdi_cober  
EXEC SP_WFdi_cober_imp  
EXEC SP_WFdi_col  
EXEC SP_WFdi_col_benef  
EXEC SP_WFdi_col_cober  
EXEC SP_WFdi_col_fact  
EXEC SP_WFdi_col_persona_texto  
EXEC SP_WFdi_texto  
EXEC SP_WFpv_varios  
EXEC SP_WFpv_agente  
EXEC SP_WFpv_agente_comis  
EXEC SP_WFpv_col  
EXEC SP_WFpv_col_categ  
EXEC SP_WFpv_col_empresa  
EXEC SP_WFpv_col_fact  
EXEC SP_WFpv_col_fact_categ  
EXEC SP_WFpv_col_tasa  
EXEC SP_WFpv_eliminada  
EXEC SP_WFpv_importe  
EXEC SP_WFpv_nro_endo  
EXEC SP_WFpv_obs  
EXEC sp_wfpv_obs_sie  
EXEC SP_WFpv_pagador 
EXEC SP_WFpv_pagador_coas 
EXEC SP_WFpv_pagador_cuota  
EXEC SP_WFpv_pagador_cuota_coas  
EXEC SP_WFpv_pagador_eli 
EXEC SP_WFpv_pagador_cuota_eli  
EXEC SP_WFpv_pagador_rsr_cuota  
EXEC SP_WFpv_pagador_rsr_cuota_eli  
EXEC SP_WFpv_porcentaje  
EXEC SP_WFpv_texto  
EXEC SP_WFpvind_aseg  
EXEC SP_WFpvind_aseg_deporte  
EXEC SP_WFpvind_aseg_ocupacion  
EXEC SP_WFpvind_base_cobros  
EXEC SP_WFpvind_base_limites_comis  
EXEC SP_WFpvind_benef  
EXEC SP_WFpvind_calculo_comis  
EXEC SP_WFpvind_cobert  
EXEC SP_WFpvind_cobert_inc_cap  
EXEC SP_WFpvind_cobert_primas 
EXEC SP_WFpvind_comisiones_basicas  
EXEC SP_WFpvind_extraprimas  
EXEC SP_WFpvind_gral  
EXEC SP_WFpvind_ids_vida  
EXEC SP_WFpvind_requisitos  
EXEC SP_WFpvind_varios_vida  
EXEC SP_WFrecibo_header  
EXEC SP_WFsolicitud_header  
EXEC SP_WFpv_col_vigencias  
EXEC SP_WFpv_col_capitales  
EXEC SP_WFdi_col_adicional  
EXEC SP_WFdi_col_pagador  
EXEC SP_WFpv_pagador_conducto  
EXEC SP_WFpv_col_fact_cobert  

--Cobranzas

EXEC SP_WFcob_header  
EXEC SP_WFcob_importe  
EXEC SP_WFcob_ramo  
--EXEC SP_WFcob_tipo_comprobante  
EXEC SP_WFcob_ramo_contable 

--CONTA
EXEC SP_WFmop   
EXEC SP_WFmcb  
EXEC SP_WFanalisis 
EXEC SP_WFasientos  
EXEC SP_WFasientos_txt  
EXEC SP_WFbol_dep_interna  
EXEC SP_WFcartera_ch  
EXEC SP_WFcartera_tarjeta  
--EXEC SP_WFcartera_usuarios   --ejecutar aparte
EXEC SP_WFch_asientos  
EXEC SP_WFch_mcb  
EXEC SP_WFcheques_anulados  
EXEC SP_WFmcb_op  
EXEC SP_WFmop_texto  
EXEC SP_WFmp  
EXEC SP_WFmp_impuesto_grupo  
EXEC SP_WFmp_impuesto_grupo_res  
EXEC SP_WFpolizas_diferidas  
EXEC SP_WFasientos_tipificados_cierres  

--RECLAMOS
EXEC SP_WFestim_acumulados_formulario_gm  
EXEC SP_WFestim_header  
EXEC SP_WFestim_header_gm  
EXEC SP_WFestim_importe  
EXEC SP_WFestim_importe_gm  
EXEC SP_WFestim_mnc_gm  
EXEC SP_WFestim_texto  
EXEC SP_WFstro_header  
EXEC SP_WFstro_op_header  
EXEC SP_WFstro_op_pagos 
EXEC SP_WFstro_op_pagos_cpto  
EXEC SP_WFstro_op_pagos_impuesto_grupo  
EXEC SP_WFstro_recepcion_gm  
EXEC SP_WFstro_recepcion_obs_gm  
EXEC SP_WFstro_recepcion_seg_gm  
EXEC SP_WFstro_texto  

--Reaseguro
EXEC SP_WFmreas_header
EXEC SP_WFmreas_imp
EXEC SP_WFestim_reas_relacion
EXEC SP_WFestim_reas_header
EXEC SP_WFestim_reas_imp
EXEC SP_WFstro_op_reas_relacion
EXEC SP_WFstro_op_reas_header
EXEC SP_WFstro_op_reas_imp

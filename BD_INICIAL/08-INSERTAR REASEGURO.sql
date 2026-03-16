

INSERT INTO sise_atlantida_sv_parametros..mreas_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mreas_header --l

set identity_insert sise_atlantida_sv_parametros..mreas_imp on
INSERT INTO sise_atlantida_sv_parametros..mreas_imp (id_pv,cod_item,cod_ind_cob,nro_reas,nro_layer,id_contrato,cod_cia_reas_brok,cod_cia_reas_cia,nro_tramo,
cod_moneda,pje_participacion,pje_comision,suma_retenida,prima_retenida,suma_cedida,prima_cedida,comisiones,
id_mreas_imp,nro_orden_ingreso)
SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mreas_imp 
set identity_insert sise_atlantida_sv_parametros..mreas_imp off

INSERT INTO sise_atlantida_sv_parametros..estim_reas_relacion     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_reas_relacion 
INSERT INTO sise_atlantida_sv_parametros..estim_reas_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_reas_header
INSERT INTO sise_atlantida_sv_parametros..estim_reas_imp     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_reas_imp 
INSERT INTO sise_atlantida_sv_parametros..stro_op_reas_relacion     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_op_reas_relacion 
INSERT INTO sise_atlantida_sv_parametros..stro_op_reas_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_op_reas_header

set identity_insert sise_atlantida_sv_parametros..stro_op_reas_imp on
INSERT INTO sise_atlantida_sv_parametros..stro_op_reas_imp (id_reas,cod_moneda,nro_layer,id_contrato,nro_tramo,cod_cia_reas_brok,cod_cia_reas_cia,pje_participacion,imp_cargo_cia,
imp_cargo_reas,imp_prima_restab,cod_moneda_restab,id_stro_op_reas_imp)
SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_op_reas_imp 
set identity_insert sise_atlantida_sv_parametros..stro_op_reas_imp off

INSERT INTO sise_atlantida_sv_desa_vi..mcia     SELECT * FROM SISEATLTEST_ES..mcia --l









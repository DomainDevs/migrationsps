

--alter table pv_header drop constraint fk_pv_header_id_pv_modifica

INSERT INTO sise_atlantida_sv_parametros..pv_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_header 

INSERT INTO sise_atlantida_sv_parametros..di_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_header   --l


INSERT INTO sise_atlantida_sv_parametros..di_cober     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_cober   --l


INSERT INTO sise_atlantida_sv_parametros..di_cober_imp     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_cober_imp  mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. di_cober mg where mc.id_pv = mg.id_pv and mc.cod_item=mg.cod_item
	and mc.cod_ind_cob=mg.cod_ind_cob 
); --l

INSERT INTO sise_atlantida_sv_parametros..di_col     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_col   --l


INSERT INTO sise_atlantida_sv_parametros..di_col_benef     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_col_benef   --l


INSERT INTO sise_atlantida_sv_parametros..di_col_cober     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_col_cober mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. di_col mg where mc.id_pv_cero = mg.id_pv_cero and mc.nro_aseg = mg.nro_aseg and mc.nro_pariente = mg.nro_pariente
);  --l


INSERT INTO sise_atlantida_sv_parametros..di_col_fact     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_col_fact  mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. di_col mg where mc.id_pv_cero = mg.id_pv_cero and mc.nro_aseg = mg.nro_aseg and mc.nro_pariente = mg.nro_pariente
);  --l

INSERT INTO sise_atlantida_sv_parametros..di_col_persona_texto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_col_persona_texto  --l

--INSERT INTO sise_atlantida_sv_parametros..di_pagador     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_pagador --l

INSERT INTO sise_atlantida_sv_parametros..di_texto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_texto  --l


INSERT INTO sise_atlantida_sv_parametros..pv_varios     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_varios mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv
); --l


INSERT INTO sise_atlantida_sv_parametros..pv_agente     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_agente mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv
);   --l

INSERT INTO sise_atlantida_sv_parametros..pv_agente_comis     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_agente_comis mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_agente mg where mc.id_pv = mg.id_pv and mc.ind_agente = mg.ind_agente
); --l


--Se agrego nuevo campo @imp_gastos_emision
INSERT INTO sise_atlantida_sv_parametros..pv_col     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv 
);  --l


INSERT INTO sise_atlantida_sv_parametros..pv_col_categ     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_categ mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv 
);  --l


INSERT INTO sise_atlantida_sv_parametros..pv_col_empresa     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_empresa mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv 
);  --l

INSERT INTO sise_atlantida_sv_parametros..pv_col_fact     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_fact  --l

INSERT INTO sise_atlantida_sv_parametros..pv_col_fact_categ     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_fact_categ --l

INSERT INTO sise_atlantida_sv_parametros..pv_col_tasa     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_tasa mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_col_categ mg where mc.id_pv = mg.id_pv and mc.cod_ind_categ = mg.cod_ind_categ 
);   --l

INSERT INTO sise_atlantida_sv_parametros..pv_eliminada     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_eliminada  --l

INSERT INTO sise_atlantida_sv_parametros..pv_importe     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_importe mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv
); --l

INSERT INTO sise_atlantida_sv_parametros..pv_nro_endo    SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_nro_endo mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv_cero = mg.id_pv
)  --l

INSERT INTO sise_atlantida_sv_parametros..pv_obs     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_obs --l

INSERT INTO sise_atlantida_sv_parametros..pv_obs_sie     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_obs_sie --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv
);  --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador_coas     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_coas mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_pagador mg where mc.id_pv = mg.id_pv and mc.cod_ind_pagador = mg.cod_ind_pagador
);  --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador_cuota     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_cuota mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_pagador mg where mc.id_pv = mg.id_pv and mc.cod_ind_pagador = mg.cod_ind_pagador
);  --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador_cuota_coas     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_cuota_coas  --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador_eli     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_eli mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_pagador mg where mc.id_pv = mg.id_pv and mc.cod_ind_pagador = mg.cod_ind_pagador
);  --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador_cuota_eli     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_cuota_eli mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_pagador_eli mg where mc.id_pv = mg.id_pv and mc.nro_eliminacion = mg.nro_eliminacion and mc.cod_ind_pagador = mg.cod_ind_pagador
);  --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador_rsr_cuota     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_rsr_cuota  --l

INSERT INTO sise_atlantida_sv_parametros..pv_pagador_rsr_cuota_eli     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_rsr_cuota_eli  --l

INSERT INTO sise_atlantida_sv_parametros..pv_porcentaje     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_porcentaje mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv 
);  --l


INSERT INTO sise_atlantida_sv_parametros..pv_texto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_texto   --l

INSERT INTO sise_atlantida_sv_parametros..pvind_aseg     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_aseg  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_aseg_deporte     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_aseg_deporte  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_aseg_ocupacion     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_aseg_ocupacion  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_base_cobros     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_base_cobros mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv 
);   --l

INSERT INTO sise_atlantida_sv_parametros..pvind_base_limites_comis     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_base_limites_comis mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv_cero = mg.id_pv 
);  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_benef     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_benef  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_calculo_comis     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_calculo_comis mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv 
);  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_cobert     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_cobert  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_cobert_inc_cap     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_cobert_inc_cap  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_cobert_primas     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_cobert_primas  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_comisiones_basicas     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_comisiones_basicas mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv_cero = mg.id_pv 
);  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_extraprimas     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_extraprimas  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_gral     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_gral  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_ids_vida     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_ids_vida mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_header mg where mc.id_pv = mg.id_pv 
);  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_requisitos     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_requisitos  --l

INSERT INTO sise_atlantida_sv_parametros..pvind_varios_vida     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pvind_varios_vida  --l

INSERT INTO sise_atlantida_sv_parametros..recibo_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..recibo_header  --l

INSERT INTO sise_atlantida_sv_parametros..solicitud_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..solicitud_header  --l

--se crea
INSERT INTO sise_atlantida_sv_parametros..pv_col_vigencias SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_vigencias -- l

--se crea
INSERT INTO sise_atlantida_sv_parametros..pv_col_capitales SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_capitales mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_col_categ mg where mc.id_pv = mg.id_pv and mc.cod_ind_categ = mg.cod_ind_categ 
); --l

INSERT INTO sise_atlantida_sv_parametros..di_col_adicional SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_col_adicional --l
INSERT INTO sise_atlantida_sv_parametros..di_col_pagador SELECT * FROM DBD_INICIAL_ATLANTIDAHN..di_col_pagador  --l
INSERT INTO sise_atlantida_sv_parametros..pv_pagador_conducto SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_pagador_conducto  --l

-- se crea
INSERT INTO sise_atlantida_sv_parametros..pv_col_fact_cobert SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_col_fact_cobert  --l

/*
INSERT INTO sise_atlantida_sv_parametros..pv_cargos_tarjetas SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_cargos_tarjetas  --l

set identity_insert sise_atlantida_sv_parametros..cargos_tarjeta on 
INSERT INTO sise_atlantida_sv_parametros..cargos_tarjeta(
id_carga,id,fec_carga,fec_banco,referencia,id_pv,cod_ramo,nro_pol,nro_endoso,cod_aseg,txt_nro_tarj,nro_cuota,imp_cuota,
nro_voucher,txt_obs_bco,nro_recibo,nro_asiento,cod_usuario,cod_usuario_contab,fec_contab,cod_colector,txt_colector,txt_sucursal,txt_agencia,txt_barNPE,
cod_banco,nro_cuota_apli,imp_cuota_apli,bln_cuota,nro_imputacion,nro_documento
) 
SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cargos_tarjeta
set identity_insert sise_atlantida_sv_parametros..cargos_tarjeta off   --l



INSERT INTO sise_atlantida_sv_parametros..pv_adicional SELECT * FROM DBD_INICIAL_ATLANTIDAHN..pv_adicional  --l

*/
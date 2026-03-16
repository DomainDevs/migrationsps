

INSERT INTO sise_atlantida_sv_parametros..estim_acumulados_formulario_gm     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_acumulados_formulario_gm  --l

INSERT INTO sise_atlantida_sv_parametros..estim_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_header  --l

-- revisar el id_substro
INSERT INTO sise_atlantida_sv_parametros..estim_header_gm     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_header_gm  --l

INSERT INTO sise_atlantida_sv_parametros..estim_importe     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_importe  --l

--se aumento el campo txt_factura
--alter table estim_importe_gm alter column txt_factura varchar(100)
INSERT INTO sise_atlantida_sv_parametros..estim_importe_gm     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_importe_gm  --l


INSERT INTO sise_atlantida_sv_parametros..estim_mnc_gm     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_mnc_gm --l

INSERT INTO sise_atlantida_sv_parametros..estim_texto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..estim_texto --l

INSERT INTO sise_atlantida_sv_parametros..stro_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_header mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. tcausa_stro mg where mc.cod_causa = mg.cod_causa -- and mg.cod_causa=mc.cod_causa
)  --l

INSERT INTO sise_atlantida_sv_parametros..stro_op_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_op_header --l

INSERT INTO sise_atlantida_sv_parametros..stro_op_pagos     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_op_pagos --l

INSERT INTO sise_atlantida_sv_parametros..stro_op_pagos_cpto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_op_pagos_cpto --l

INSERT INTO sise_atlantida_sv_parametros..stro_op_pagos_impuesto_grupo     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_op_pagos_impuesto_grupo  mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. timpuesto_grupo mg where mc.cod_impuesto = mg.cod_impuesto and mc.cod_grupo=mg.cod_grupo
)  --l

INSERT INTO sise_atlantida_sv_parametros..stro_recepcion_gm     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_recepcion_gm --l

INSERT INTO sise_atlantida_sv_parametros..stro_recepcion_obs_gm     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_recepcion_obs_gm --l

INSERT INTO sise_atlantida_sv_parametros..stro_recepcion_seg_gm     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_recepcion_seg_gm --l

INSERT INTO sise_atlantida_sv_parametros..stro_texto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..stro_texto --l
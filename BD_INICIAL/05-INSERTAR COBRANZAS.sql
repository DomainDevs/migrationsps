

INSERT INTO sise_atlantida_sv_parametros..cob_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cob_header mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. pv_pagador mg where mc.id_pv = mg.id_pv and mc.cod_ind_pagador=mg.cod_ind_pagador
) --l


INSERT INTO sise_atlantida_sv_parametros..cob_importe     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cob_importe mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. cob_header mg where mc.id_cob = mg.id_cob
)  --l


INSERT INTO sise_atlantida_sv_parametros..cob_ramo     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cob_ramo mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. cob_header mg where mc.id_cob = mg.id_cob
)  --l


----INSERT INTO sise_atlantida_sv_parametros..cob_tipo_comprobante     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cob_tipo_comprobante  --l

-- revisar
INSERT INTO sise_atlantida_sv_parametros..cob_ramo_contable     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cob_ramo_contable  --l
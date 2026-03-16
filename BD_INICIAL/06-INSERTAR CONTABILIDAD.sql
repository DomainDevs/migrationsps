

INSERT INTO sise_atlantida_sv_parametros..mop     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mop--l

drop table tmp_mcb
GO 
 SELECT *
 into tmp_mcb
 FROM DBD_INICIAL_ATLANTIDAHN..mcb mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. recibo_header mg where mc.nro_recibo = mg.nro_recibo
)  --l

INSERT INTO sise_atlantida_sv_parametros..mcb     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..tmp_mcb mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. tcta_cb mg where mc.cod_cta_cb = mg.cod_cta_cb
)  --l

INSERT INTO sise_atlantida_sv_parametros..analisis     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..analisis mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. mcb mg where mc.id_mcb = mg.id_mcb
)  --l


INSERT INTO sise_atlantida_sv_parametros..asientos     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..asientos  --l


INSERT INTO sise_atlantida_sv_parametros..asientos_txt     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..asientos_txt --l

INSERT INTO sise_atlantida_sv_parametros..bol_dep_interna     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..bol_dep_interna  --l

INSERT INTO sise_atlantida_sv_parametros..cartera_ch     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cartera_ch  --l

INSERT INTO sise_atlantida_sv_parametros..cartera_tarjeta     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cartera_tarjeta  --l

set identity_insert sise_atlantida_sv_parametros..cartera_usuarios on 
INSERT INTO sise_atlantida_sv_parametros..cartera_usuarios(id_cartera_usuarios,cod_usuario,fecha,movimiento_mn,saldo_mn,
cod_valor,cod_sucursal,movimiento_usd,saldo_usd,status_caja)     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cartera_usuarios
set identity_insert sise_atlantida_sv_parametros..cartera_usuarios off   --l

INSERT INTO sise_atlantida_sv_parametros..ch_asientos     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..ch_asientos  --l


INSERT INTO sise_atlantida_sv_parametros..ch_mcb     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..ch_mcb mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. mcb mg where mc.id_mcb = mg.id_mcb
)  --l

INSERT INTO sise_atlantida_sv_parametros..cheques_anulados     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..cheques_anulados  --l

INSERT INTO sise_atlantida_sv_parametros..mcb_op     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mcb_op  --l

INSERT INTO sise_atlantida_sv_parametros..mop_texto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mop_texto  --l

INSERT INTO sise_atlantida_sv_parametros..mp     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mp  --l

INSERT INTO sise_atlantida_sv_parametros..mp_impuesto_grupo     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mp_impuesto_grupo mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. mp mg where mc.id_mp = mg.id_mp
) --l


INSERT INTO sise_atlantida_sv_parametros..mp_impuesto_grupo_res     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mp_impuesto_grupo_res mc
where exists (
	select distinct * from sise_atlantida_sv_parametros.. mp mg where mc.id_mp = mg.id_mp
)  --l


INSERT INTO sise_atlantida_sv_parametros..polizas_diferidas     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..polizas_diferidas  --l



-- se debe migrar y borrar cada vez
set identity_insert sise_atlantida_sv_parametros..asientos_tipificados_cierres on 
insert into sise_atlantida_sv_parametros..asientos_tipificados_cierres (id_at,cod_modulo,nro_asiento,cod_cta_nivel_anterior,cod_deb_cred,
cod_tipo_mov, cod_concepto,sn_apertura_ramo)
select * from SISEATLTEST_ES.. asientos_tipificados_cierres
set identity_insert sise_atlantida_sv_parametros..asientos_tipificados_cierres off --l
go  --l	



DISABLE TRIGGER mpersona_In_Tg on mpersona
INSERT INTO sise_atlantida_sv_parametros..mpersona SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona;  --l
ENABLE TRIGGER mpersona_In_Tg ON mpersona
GO

	--Actualizar ultimo numero mpersona
	UPDATE sise_atlantida_sv_parametros..tvarias_ult_nro 
	SET nro_ultimo = (SELECT max(id_persona) FROM mpersona)
	WHERE txt_nom_tabla = 'MPERSONA'
	GO


INSERT INTO sise_atlantida_sv_parametros..magente     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..magente GO   --l

	--Actualizar ultimo numero de magente
	UPDATE sise_atlantida_sv_parametros.. tvarias_ult_nro
	SET nro_ultimo = (SELECT max(cod_agente) FROM magente)
	WHERE txt_nom_tabla = 'magente'
	GO
	


INSERT INTO sise_atlantida_sv_parametros..magente_comision  SELECT * FROM DBD_INICIAL_ATLANTIDAHN..magente_comision mc
where exists (
select distinct cod_agente, cod_tipo_agente from sise_atlantida_sv_parametros.. magente mg where mc.cod_agente = mg.cod_agente and mc.cod_tipo_agente = mg.cod_tipo_agente
)
GO   --l

INSERT INTO sise_atlantida_sv_parametros..magente_nivel     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..magente_nivel   --l

INSERT INTO sise_atlantida_sv_parametros..magente_ramo     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..magente_ramo mc
where exists (
	select distinct cod_agente, cod_tipo_agente from sise_atlantida_sv_parametros.. magente mg where mc.cod_agente = mg.cod_agente and mc.cod_tipo_agente = mg.cod_tipo_agente
)
GO   --l

INSERT INTO sise_atlantida_sv_parametros..magente_saldo     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..magente_saldo mc
where exists (
	select distinct cod_agente, cod_tipo_agente from sise_atlantida_sv_parametros.. magente mg where mc.cod_agente = mg.cod_agente and mc.cod_tipo_agente = mg.cod_tipo_agente
) 
GO  --l

--Aumentaron un campo s_extranjera

INSERT INTO sise_atlantida_sv_parametros..maseg_header     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..maseg_header mc
where exists (
	select distinct id_persona from sise_atlantida_sv_parametros.. mpersona mg where mc.id_persona = mg.id_persona 
) 
GO  --l




INSERT INTO sise_atlantida_sv_parametros..maseg_deporte     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..maseg_deporte   --l

INSERT INTO sise_atlantida_sv_parametros..maseg_prod     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..maseg_prod   --l

INSERT INTO sise_atlantida_sv_parametros..mcia     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mcia   --l

INSERT INTO sise_atlantida_sv_parametros..mcias_reas     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mcias_reas  --l


INSERT INTO sise_atlantida_sv_parametros..mpersona_conducto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona_conducto --l

INSERT INTO sise_atlantida_sv_parametros..mpersona_cuentas_bancarias     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona_cuentas_bancarias --l

INSERT INTO sise_atlantida_sv_parametros..mpersona_dir     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona_dir mc
where exists (
	select distinct cod_pais, cod_dpto, cod_municipio, cod_ciudad, cod_colonia from sise_atlantida_sv_parametros.. mpersona mg where 
	mc.id_persona = mg.id_persona 
	--and mc.cod_dpto = mg.cod_dpto and mc.cod_municipio = mg.cod_municipio and mc.cod_ciudad = mg.cod_ciudad and  mc.cod_colonia = mg.cod_colonia
)   --l



INSERT INTO sise_atlantida_sv_parametros..mpersona_dir_electronica     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona_dir_electronica   --l

-- No se migra
--INSERT INTO sise_atlantida_sv_parametros..mpersona_impuesto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona_impuesto --l

INSERT INTO sise_atlantida_sv_parametros..mpersona_telef     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona_telef  mc
where exists (
	select distinct id_persona from sise_atlantida_sv_parametros.. mpersona mg where 
	mc.id_persona = mg.id_persona 
)   --l





INSERT INTO sise_atlantida_sv_parametros..mpersona_det     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpersona_det;   --l



DISABLE TRIGGER mpres_In_Tg ON mpres
INSERT INTO sise_atlantida_sv_parametros..mpres     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpres; --l
ENABLE TRIGGER mpres_In_Tg ON mpres 

INSERT INTO sise_atlantida_sv_parametros..mpres_cpto     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mpres_cpto   --l

INSERT INTO sise_atlantida_sv_parametros..mtercero     SELECT * FROM DBD_INICIAL_ATLANTIDAHN..mtercero  --l


-- SE DEBE DE CREAR LA INFORMACION PARA mpersona_doc
insert into sise_atlantida_sv_parametros..mpersona_doc select * from DBD_INICIAL_ATLANTIDAHN..mpersona_doc; --l

--se crea sp_wfreserva_po
INSERT INTO sise_atlantida_sv_parametros..reserva_pol SELECT * FROM DBD_INICIAL_ATLANTIDAHN..reserva_pol  --l

-- se crea la informacion sp_wfmagente_telef
INSERT INTO sise_atlantida_sv_parametros..magente_telef select * from DBD_INICIAL_ATLANTIDAHN..magente_telef  --l

-- se crea la informacion sp_wfmagente_facturacion
INSERT INTO sise_atlantida_sv_parametros..magente_facturacion select * from DBD_INICIAL_ATLANTIDAHN..magente_facturacion  --l


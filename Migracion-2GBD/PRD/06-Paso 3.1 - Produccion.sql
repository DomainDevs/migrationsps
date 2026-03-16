set nocount on
GO
--Produccion

--declare @FechaInicial date = '20190101'

--if OBJECT_ID('migra_pv_header_1','U') is not null
--	drop table migra_pv_header_1

----select distinct cod_ramo, nro_pol 
----	into migra_pv_header_1
----	from pv_header p
----	where p.fec_vig_hasta between @FechaInicial and getdate()


if OBJECT_ID('wfpv_header','U') is not null
	drop table wfpv_header 
select pv.*
	into wfpv_header 
	from pv_header pv
		inner join polizas_migracion mp1 on pv.cod_ramo=mp1.cod_ramo and pv.nro_pol=mp1.nro_pol and mp1.cod_suc=pv.cod_suc
		and pv.id_pv=mp1.id_pv 

	/*	Se omitió debido a que cod_ramo y nro_pol no existen en pv_nro_endo	
if OBJECT_ID('wfpv_nro_endo','U') is not null
	drop table wfpv_nro_endo


select pv.*
	into wfpv_nro_endo 
	from pv_nro_endo pv
		inner join polizas_migracion mp1 on pv.cod_ramo=mp1.cod_ramo and pv.nro_pol=mp1.nro_pol
*/

if OBJECT_ID('wfpv_pagador','U') is not null
	drop table wfpv_pagador
select pv.* 
	into wfpv_pagador 
	from pv_pagador pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv


if OBJECT_ID('wfpv_col_categ','U') is not null
	drop table wfpv_col_categ
select pv.* 
	into wfpv_col_categ 
	from pv_col_categ pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv

if OBJECT_ID('wfpv_pagador_coas','U') is not null
	drop table wfpv_pagador_coas
select pv.* 
	into wfpv_pagador_coas 
	from pv_pagador_coas pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv

	/*
if OBJECT_ID('wfpv_pagador_cuota_aseg','U') is not null
	drop table wfpv_pagador_cuota_aseg
select pv.* 
	into wfpv_pagador_cuota_aseg 
	from pv_pagador_cuota_aseg pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv
*/

	/* Se omitó debido a que pv_gm_fact no existe
if OBJECT_ID('wfpv_gm_fact','U') is not null
	drop table wfpv_gm_fact
select pv.* 
	into wfpv_gm_fact from pv_gm_fact pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv
*/
if OBJECT_ID('wfpv_pagador_cuota','U') is not null
	drop table wfpv_pagador_cuota
select pv.* 
	into wfpv_pagador_cuota 
	from pv_pagador_cuota pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv

if OBJECT_ID('wfpv_importe','U') is not null
	drop table wfpv_importe
select pv.* 
	into wfpv_importe 
	from pv_importe pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv

if OBJECT_ID('wfpv_pagador_eli','U') is not null
	drop table wfpv_pagador_eli
select pv.* 
	into wfpv_pagador_eli 
	from pv_pagador_eli pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_importe_coas','U') is not null
	drop table wfpv_importe_coas
select pv.* 
	into wfpv_importe_coas 
	from pv_importe_coas pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv   

if OBJECT_ID('wfpv_agente','U') is not null
	drop table wfpv_agente
select pv.* 
	into wfpv_agente 
	from pv_agente pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv

if OBJECT_ID('wfpv_porcentaje','U') is not null
	drop table wfpv_porcentaje
select pv.* 
	into wfpv_porcentaje 
	from pv_porcentaje pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_agente_coas','U') is not null
	drop table wfpv_agente_coas
select pv.* 
	into wfpv_agente_coas 
	from pv_agente_coas pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv

if OBJECT_ID('wfpv_agente_comis','U') is not null
	drop table wfpv_agente_comis
select pv.* 
	into wfpv_agente_comis 
	from pv_agente_comis pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

		/* Se omitió debido a que pv_recuotificada no existe
if OBJECT_ID('wfpv_recuotificada','U') is not null
	drop table wfpv_recuotificada
select pv.* 
	into wfpv_recuotificada 
	from pv_recuotificada pv
		inner join polizas_migracion mp1 on pv.cod_ramo=mp1.cod_ramo and pv.nro_pol=mp1.nro_pol
*/	

if OBJECT_ID('wfpv_texto','U') is not null
	drop table wfpv_texto
select pv.* 
	into wfpv_texto 
	from pv_texto pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_col_tasa','U') is not null
	drop table wfpv_col_tasa
select pv.* 
	into wfpv_col_tasa 
	from pv_col_tasa pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_varios','U') is not null
	drop table wfpv_varios
select pv.* 
	into wfpv_varios 
	from pv_varios pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_pagador_rsr_cuota','U') is not null
	drop table wfpv_pagador_rsr_cuota
select pv.* 
	into wfpv_pagador_rsr_cuota 
	from pv_pagador_rsr_cuota pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

		/* Se omitió debido a que pv_texto_col_categ no existe
if OBJECT_ID('wfpv_texto_col_categ','U') is not null
	drop table wfpv_texto_col_categ
select pv.* 
	into wfpv_texto_col_categ 
	from pv_texto_col_categ pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv
*/
if OBJECT_ID('wfpv_pagador_cuota_eli','U') is not null
	drop table wfpv_pagador_cuota_eli
select pv.* 
	into wfpv_pagador_cuota_eli 
	from pv_pagador_cuota_eli pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv  and pv.cod_suc=wpv.cod_suc

if OBJECT_ID('wfpv_col','U') is not null
	drop table wfpv_col
select pv.* 
	into wfpv_col 
	from pv_col pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_col_fact_riesgo','U') is not null
	drop table wfpv_col_fact_riesgo
select pv.* 
	into wfpv_col_fact_riesgo 
	from pv_col_fact_riesgo pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_pagador_rsr_cuota_eli','U') is not null
	drop table wfpv_pagador_rsr_cuota_eli
select pv.* 
	into wfpv_pagador_rsr_cuota_eli 
	from pv_pagador_rsr_cuota_eli pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_col_fact_categ','U') is not null
	drop table wfpv_col_fact_categ
select pv.* 
	into wfpv_col_fact_categ 
	from pv_col_fact_categ pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_obs','U') is not null
	drop table wfpv_obs
select pv.* 
	into wfpv_obs 
	from pv_obs pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_obs_sie','U') is not null
	drop table wfpv_obs_sie
select pv.* 
	into wfpv_obs_sie 
	from pv_obs_sie pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 

if OBJECT_ID('wfpv_col_fact','U') is not null
	drop table wfpv_col_fact
select pv.* 
	into wfpv_col_fact 
	from pv_col_fact pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 


if OBJECT_ID('wfpv_col_empresa','U') is not null
	drop table wfpv_col_empresa
select pv.* 
	into wfpv_col_empresa 
	from pv_col_empresa pv
		join wfpv_header wpv on pv.id_pv=wpv.id_pv 


---di_col

if OBJECT_ID('wfdi_col','U') is not null
	drop table wfdi_col


select a.* 
into wfdi_col
from di_col a
join wfpv_header b on a.id_pv_cero=b.id_pv 


if OBJECT_ID('wfdi_col_cober','U') is not null
	drop table wfdi_col_cober
select a.* 
into wfdi_col_cober
from di_col a
join wfdi_col b on a.id_pv_cero=b.id_pv_cero
and a.nro_aseg=b.nro_aseg
and a.nro_pariente=b.nro_pariente 


if OBJECT_ID('wfdi_texto','U') is not null
	drop table wfdi_texto

select a.* 
into wfdi_texto
from di_texto a
join wfdi_header b on a.id_pv = b.id_pv and a.cod_item = b.cod_item


if OBJECT_ID('wfpv_eliminada','U') is not null
	drop table wfpv_eliminada
select a.* 
into wfpv_eliminada
from pv_eliminada a
join wfpv_header b on a.cod_suc=b.cod_suc and a.cod_ramo = b.cod_ramo and a.nro_pol = b.nro_pol


           
if OBJECT_ID('wfpv_nro_endo','U') is not null
	drop table wfpv_nro_endo 
select a.* 
into wfpv_nro_endo 
from pv_nro_endo a 
join wfpv_header b on a.id_pv_cero=b.id_pv_cero


if OBJECT_ID('wfpv_pagador_cuota_coas','U') is not null
	drop table wfpv_pagador_cuota_coas
select pv.* 
	into wfpv_pagador_cuota_coas 
	from pv_pagador_cuota_coas pv
		join wfpv_pagador wpv on pv.id_pv=wpv.id_pv  and pv.cod_ind_pagador = wpv.cod_ind_pagador


if OBJECT_ID('wfpvind_aseg','U') is not null
	drop table wfpvind_aseg 
select a.* 
into wfpvind_aseg 
from pvind_aseg a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_aseg_deporte','U') is not null
	drop table wfpvind_aseg_deporte 
select a.* 
into wfpvind_aseg_deporte 
from pvind_aseg_deporte a 
join pvind_aseg b on a.id_pv=b.id_pv and a.nro_aseg=b.nro_aseg


if OBJECT_ID('wfpvind_aseg_ocupacion','U') is not null
	drop table wfpvind_aseg_ocupacion
select a.* 
into wfpvind_aseg_ocupacion
from pvind_aseg_ocupacion a 
join pvind_aseg b on a.id_pv=b.id_pv and a.nro_aseg=b.nro_aseg


if OBJECT_ID('wfpvind_base_cobros','U') is not null
	drop table wfpvind_base_cobros
select a.* 
into wfpvind_base_cobros
from pvind_base_cobros a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_base_limites_comis','U') is not null
	drop table wfpvind_base_limites_comis
select a.* 
into wfpvind_base_limites_comis
from pvind_base_limites_comis a 
join pvind_header b on a.id_pv_cero=b.id_pv 


if OBJECT_ID('wfpvind_benef','U') is not null
	drop table wfpvind_benef
select a.* 
into wfpvind_benef
from pvind_benef a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_calculo_comis','U') is not null
	drop table wfpvind_calculo_comis
select a.* 
into wfpvind_calculo_comis
from pvind_calculo_comis a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_cobert','U') is not null
	drop table wfpvind_coberts
select a.* 
into wfpvind_cobert
from pvind_cobert a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_cobert_inc_cap','U') is not null
	drop table wfpvind_cobert_inc_cap
select a.* 
into wfpvind_cobert_inc_cap
from pvind_cobert_inc_cap a 
join wfpvind_cobert b on a.id_pv=b.id_pv and a.nro_aseg=b.nro_aseg and a.nro_correla_cob=b.nro_correla_cob


if OBJECT_ID('wfpvind_cobert_primas','U') is not null
	drop table wfpvind_cobert_primas
select a.* 
into wfpvind_cobert_primas
from pvind_cobert_primas a 
join wfpvind_cobert b on a.id_pv=b.id_pv and a.nro_aseg=b.nro_aseg and a.nro_correla_cob=b.nro_correla_cob


if OBJECT_ID('wfpvind_comisiones_basicas','U') is not null
	drop table wfpvind_comisiones_basicas
select a.* 
into wfpvind_comisiones_basicas
from pvind_comisiones_basicas a 
join pvind_header b on a.id_pv_cero=b.id_pv 


if OBJECT_ID('wfpvind_extraprimas','U') is not null
	drop table wfpvind_extraprimas
select a.* 
into wfpvind_extraprimas
from pvind_extraprimas a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_gral','U') is not null
	drop table wfpvind_gral
select a.* 
into wfpvind_gral
from pvind_gral a 
join pvind_header b on a.id_pv_cero=b.id_pv 


if OBJECT_ID('wfpvind_ids_vida','U') is not null
	drop table wfpvind_ids_vida
select a.* 
into wfpvind_ids_vida
from pvind_ids_vida a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_requisitos','U') is not null
	drop table wfpvind_requisitos
select a.* 
into wfpvind_requisitos
from pvind_requisitos a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpvind_varios_vida','U') is not null
	drop table wfpvind_varios_vida
select a.* 
into wfpvind_varios_vida
from pvind_varios_vida a 
join pvind_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfpv_col_vigencias','U') is not null
	drop table wfpv_col_vigencias
select a.* 
into wfpv_col_vigencias
from pv_col_vigencias a 
join wfpv_col b on a.id_pv_cero=b.id_pv 


if OBJECT_ID('wfpv_col_capitales','U') is not null
	drop table wfpv_col_capitales
select a.* 
into wfpv_col_capitales
from pv_col_capitales a 
join wfpv_col b on a.id_pv=b.id_pv 


if OBJECT_ID('wfdi_col_pagador','U') is not null
	drop table wfdi_col_pagador
select a.* 
into wfdi_col_pagador
from di_col_pagador a 
join wfdi_col b on a.id_pv_cero=b.id_pv_cero and a.nro_aseg=b.nro_aseg


if OBJECT_ID('wfpv_importe_concepto','U') is not null
	drop table wfpv_importe_concepto
select a.* 
into wfpv_importe_concepto
from pv_importe_concepto a 
join wfpv_importe b on a.id_pv=b.id_pv and a.cod_moneda=b.cod_moneda


if OBJECT_ID('wfdi_reas','U') is not null
	drop table wfdi_reas
select a.* 
into wfdi_reas
from di_reas a 
join wfdi_header b on a.id_pv=b.id_pv and a.cod_item=b.cod_item


if OBJECT_ID('wfdi_cober_deduc','U') is not null
	drop table wfdi_cober_deduc
select a.* 
into wfdi_cober_deduc
from di_cober_deduc a 
join wfdi_cober b on a.id_pv=b.id_pv and a.cod_item=b.cod_item and a.cod_ind_cob=b.cod_ind_cob


if OBJECT_ID('wfdi_col_cober_ret','U') is not null
	drop table wfdi_col_cober_ret
select a.* 
into wfdi_col_cober_ret
from di_col_cober_ret a 
join wfdi_col b on a.id_pv_cero=b.id_pv_cero and a.nro_aseg=b.nro_aseg and a.nro_pariente=b.nro_pariente 


if OBJECT_ID('wfpv_act','U') is not null
	drop table wfpv_act
select a.* 
into wfpv_act
from pv_act a 
join wfpv_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfdi_benef','U') is not null
	drop table wfdi_benef
select a.* 
into wfdi_benef
from di_benef a 
join wfdi_header b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_datos_varios','U') is not null
	drop table wfdi_datos_varios
select a.* 
into wfdi_datos_varios
from di_datos_varios a 
join di_datos b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_datos_au','U') is not null
	drop table wfdi_datos_au
select a.* 
into wfdi_datos_au
from di_datos_au a 
join di_datos b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_datos_ag','U') is not null
	drop table wfdi_datos_ag
select a.* 
into wfdi_datos_ag
from di_datos_ag a 
join di_datos b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_tarif','U') is not null
	drop table wfdi_tarif
select a.* 
into wfdi_tarif
from di_tarif a 
join wfdi_header b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_cober_anexo','U') is not null
	drop table wfdi_cober_anexo
select a.* 
into wfdi_cober_anexo
from di_cober_anexo a 
join wfdi_cober b on a.id_pv=b.id_pv and a.cod_item=b.cod_item and a.cod_ind_cob=b.cod_ind_cob 


if OBJECT_ID('wfdi_cober_tarif','U') is not null
	drop table wfdi_cober_tarif
select a.* 
into wfdi_cober_tarif
from di_cober_tarif a 
join wfdi_cober b on a.id_pv=b.id_pv and a.cod_item=b.cod_item and a.cod_ind_cob=b.cod_ind_cob 


if OBJECT_ID('wfdi_cober_au_eq_esp','U') is not null
	drop table wfdi_cober_au_eq_esp
select a.* 
into wfdi_cober_au_eq_esp
from di_cober_au_eq_esp a 
join wfdi_cober b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_au_conductores','U') is not null
	drop table wfdi_au_conductores
select a.* 
into wfdi_au_conductores
from di_au_conductores a 
join wfdi_header b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_au_puntaje','U') is not null
	drop table wfdi_au_puntaje
select a.* 
into wfdi_au_puntaje
from di_au_puntaje a 
join wfdi_header b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_ISO_respuesta','U') is not null
	drop table wfdi_ISO_respuesta
select a.* 
into wfdi_ISO_respuesta
from di_ISO_respuesta a 
join wfdi_header b on a.id_pv=b.id_pv and a.cod_item=b.cod_item 


if OBJECT_ID('wfdi_ISO_respuesta_concepto','U') is not null
	drop table wfdi_ISO_respuesta_concepto
select a.* 
into wfdi_ISO_respuesta_concepto
from di_ISO_respuesta_concepto a 
join wfdi_ISO_respuesta b on a.id_pv=b.id_pv 
						and a.cod_item=b.cod_item 
						and a.cod_ind_cob=b.cod_ind_cob 
						and a.cod_ramo=b.cod_ramo 
						and a.cod_subramo=b.cod_subramo 
						and a.cod_producto=b.cod_producto 
						and a.cod_tarifa=b.cod_tarifa 
						and a.cod_item_pregunta=b.cod_item_pregunta 



if OBJECT_ID('wfdi_col_benef','U') is not null
	drop table wfdi_col_benef

select a.* 
into wfdi_col_benef
from di_col_benef a
join wfdi_col b on a.id_pv_cero=b.id_pv_cero
and a.nro_aseg=b.nro_aseg
and a.nro_pariente=b.nro_pariente 


if OBJECT_ID('wfdi_col_bitacora','U') is not null
	drop table wfdi_col_bitacora


select a.* 
into wfdi_col_bitacora
from di_col_bitacora a
join wfdi_col b on a.id_pv_cero=b.id_pv_cero 
and a.nro_aseg=b.nro_aseg
and a.nro_pariente=b.nro_pariente 



if OBJECT_ID('wfdi_col_cober','U') is not null
	drop table wfdi_col_cober

	select a.* 
into wfdi_col_cober
from di_col_cober a
join wfdi_col b on a.id_pv_cero=b.id_pv_cero
and a.nro_aseg=b.nro_aseg
and a.nro_pariente=b.nro_pariente 

/* Se omitió debido a que wfpv_nro_endo no existe 
if OBJECT_ID('wfdi_col_exclus_diag_gm','U') is not null
	drop table wfdi_col_exclus_diag_gm
	select a.* 
	into wfdi_col_exclus_diag_gm
	from di_col_exclus_diag_gm a
	join wfpv_nro_endo b on a.id_pv_cero=b.id_pv_cero
*/

if OBJECT_ID('wfdi_col_fact','U') is not null
	drop table wfdi_col_fact


	select a.* 
into wfdi_col_fact
from di_col_fact a
join wfdi_col b on a.id_pv_cero=b.id_pv_cero
and a.nro_aseg=b.nro_aseg
and a.nro_pariente=b.nro_pariente 



/* Se omitió debido a que di_col_fact_mov no existe 
	if OBJECT_ID('wfdi_col_fact_mov','U') is not null
		drop table wfdi_col_fact_mov

		select a.* 
	into wfdi_col_fact_mov
	from di_col_fact_mov a
	join wfdi_col b on a.id_pv_cero=b.id_pv 
	and a.nro_aseg=b.nro_aseg
	and a.nro_pariente=b.nro_pariente

*/

if OBJECT_ID('wfdi_col_persona_texto','U') is not null
	drop table wfdi_col_persona_texto

select a.* 
into wfdi_col_persona_texto
from di_col_persona_texto a
join wfdi_col b on a.id_pv_cero=b.id_pv_cero 
and a.nro_aseg=b.nro_aseg
and a.nro_pariente=b.nro_pariente 


if OBJECT_ID('wfdi_header','U') is not null
	drop table wfdi_header

select a.* 
into wfdi_header
from di_header a
join wfpv_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfdi_pagador','U') is not null
	drop table wfdi_pagador
select a.* 
into wfdi_pagador
from di_pagador a
join wfpv_header b on a.id_pv=b.id_pv 



if OBJECT_ID('wfdi_cober','U') is not null
	drop table wfdi_cober

select a.* 
into wfdi_cober
from di_cober a
join wfpv_header b on a.id_pv=b.id_pv 


if OBJECT_ID('wfdi_cober_imp','U') is not null
	drop table wfdi_cober_imp

select distinct a.*
into wfdi_cober_imp
from di_cober_imp a
join wfdi_cober b on a.id_pv=b.id_pv 

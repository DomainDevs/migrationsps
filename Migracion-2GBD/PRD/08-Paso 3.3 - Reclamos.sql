set nocount on
GO
--Reclamos

if OBJECT_ID('wfstro_header','U') is not null
	drop table wfstro_header

select a.* 
into wfstro_header
from stro_header a 
join wfpv_header b on a.id_pv=b.id_pv_cero


insert into wfstro_header
select a.* 
from stro_header a 
join wfpv_header b on a.id_pv=b.id_pv
and not exists (select * from wfstro_header c where a.id_stro=c.id_stro)

/* Se omitió debido a que stro_header_ap no existe
	if OBJECT_ID('wfstro_header_ap','U') is not null
		drop table wfstro_header_ap

	select a.* 
	into wfstro_header_ap
	from stro_header_ap a 
	join wfstro_header b on a.id_stro=b.id_stro

*/


/* Se omitió debido a que stro_header_bc no existe
	if OBJECT_ID('wfstro_header_bc','U') is not null
		drop table wfstro_header_bc

	select a.* 
	into wfstro_header_bc
		from stro_header_bc a 
	join wfstro_header b on a.id_stro=b.id_stro

*/


/* Se omitió debido a que stro_log_cierre_solicitado no existe
	if OBJECT_ID('wfstro_log_cierre_solicitado','U') is not null
		drop table wfstro_log_cierre_solicitado

	select a.* 
	into wfstro_log_cierre_solicitado
	from stro_log_cierre_solicitado a 
	join wfstro_header b on a.id_stro=b.id_stro

*/



if OBJECT_ID('wfstro_op_header_reas','U') is not null
	drop table wfstro_op_header_reas

select a.* 
into wfstro_op_header_reas
from stro_op_header_reas a 
join wfstro_header b on a.id_stro=b.id_stro


if OBJECT_ID('wfstro_op_pagos','U') is not null
	drop table wfstro_op_pagos

select a.* 
into wfstro_op_pagos
from stro_op_pagos a 
join wfstro_header b on a.id_stro=b.id_stro

if OBJECT_ID('wfstro_op_pagos_cpto','U') is not null
	drop table wfstro_op_pagos_cpto

select a.* 
into wfstro_op_pagos_cpto
from stro_op_pagos_cpto a 
join wfstro_header b on a.id_stro=b.id_stro


if OBJECT_ID('wfstro_op_pagos_reas','U') is not null
	drop table wfstro_op_pagos_reas

select a.* 
into wfstro_op_pagos_reas
from stro_op_pagos_reas a 
join wfstro_header b on a.id_stro=b.id_stro


if OBJECT_ID('wfstro_texto','U') is not null
	drop table wfstro_texto

select a.* 
into wfstro_texto
from stro_texto a 
join wfstro_header b on a.id_stro=b.id_stro


if OBJECT_ID('wfstro_op_header','U') is not null
	drop table wfstro_op_header

select distinct a.* 
into wfstro_op_header
from stro_op_header a 
join wfstro_op_pagos b on a.id_stro_op=b.id_stro_op



/* Se omitió debido a que stro_reg_contab_aut no existe
if OBJECT_ID('wfstro_reg_contab_aut','U') is not null
	drop table wfstro_reg_contab_aut

select a.* 
into wfstro_reg_contab_aut
from stro_reg_contab_aut a
join wfstro_op_header b 
on a.nro_aut_tec=b.nro_aut_tec and a.nro_op=b.nro_op

*/


if OBJECT_ID('wfstro_recepcion_seg_gm','U') is not null
	drop table wfstro_recepcion_seg_gm

select a.* 
into wfstro_recepcion_seg_gm
from stro_recepcion_seg_gm a 
join wfstro_header b on a.id_stro=b.id_stro


if OBJECT_ID('wfstro_recepcion_gm','U') is not null
	drop table wfstro_recepcion_gm

select distinct a.* 
into wfstro_recepcion_gm
from stro_recepcion_gm a 
join wfstro_recepcion_seg_gm b on a.id_recepcion =b.id_recepcion


if OBJECT_ID('wfstro_gm_header','U') is not null
	drop table wfstro_gm_header

select a.* 
into wfstro_gm_header
from stro_gm_header a 
join wfstro_header b on a.id_stro=b.id_stro

/* Se omitió debido a que wfstro_header no existe
if OBJECT_ID('wfstro_gm_importes','U') is not null
	drop table wfstro_gm_importes

select a.* 
into wfstro_gm_importes
from stro_gm_importes a 
join wfstro_header b on a.id_stro=b.id_stro

*/


/* Se omitió debido a que stro_azure no existe
if OBJECT_ID('wfstro_azure','U') is not null
	drop table wfstro_azure

select a.* 
into wfstro_azure
from stro_azure a 
join wfstro_header b on a.cod_ramo=b.cod_ramo and a.nro_stro=b.cod_ramo

*/


/* Se omitió debido a que stro_eliminada no existe
if OBJECT_ID('wfstro_eliminada','U') is not null
	drop table wfstro_eliminada

select a.* 
into wfstro_eliminada
from stro_eliminada a 
join wfstro_header b on a.cod_ramo=b.cod_ramo and a.nro_stro=b.cod_ramo

*/

---estimaciones

if OBJECT_ID('wfestim_acumulados_formulario_gm','U') is not null
	drop table wfestim_acumulados_formulario_gm

select a.* 
into wfestim_acumulados_formulario_gm
from estim_acumulados_formulario_gm a 
join wfstro_header b on a.id_stro=b.id_stro

/* Se omitió debido a que estim_credito_gm no existe
if OBJECT_ID('wfestim_credito_gm','U') is not null
	drop table wfestim_credito_gm

select a.* 
into wfestim_credito_gm
from estim_credito_gm a 
join wfstro_header b on a.id_stro=b.id_stro

*/

if OBJECT_ID('wfestim_header','U') is not null
	drop table wfestim_header

select a.* 
into wfestim_header
from estim_header a 
join wfstro_header b on a.id_stro=b.id_stro


if OBJECT_ID('wfestim_header_gm','U') is not null
	drop table wfestim_header_gm

select a.* 
into wfestim_header_gm
from estim_header_gm a 
join wfstro_header b on a.id_stro=b.id_stro


if OBJECT_ID('wfestim_header_reas','U') is not null
	drop table wfestim_header_reas

select a.* 
into wfestim_header_reas
from estim_header_reas a 
join wfstro_header b on a.id_stro=b.id_stro

/* Se omitió debido a que estim_header_reembolso_gm no existe
if OBJECT_ID('wfestim_header_reembolso_gm','U') is not null
	drop table wfestim_header_reembolso_gm

select a.* 
into wfestim_header_reembolso_gm
from estim_header_reembolso_gm a 
join wfstro_header b on a.id_stro=b.id_stro

*/


/* Se omitió debido a que estim_header_wkf_QQ no existe
if OBJECT_ID('wfestim_header_wkf_QQ','U') is not null
	drop table wfestim_header_wkf_QQ

select a.* 
into wfestim_header_wkf_QQ
from estim_header_wkf_QQ a 
join wfstro_header b on a.id_stro=b.id_stro

*/

if OBJECT_ID('wfestim_importe','U') is not null
	drop table wfestim_importe

select a.* 
into wfestim_importe
from estim_importe a 
join wfstro_header b on a.id_stro=b.id_stro


/* Se omitió debido a que estim_importe_bc no existe
if OBJECT_ID('wfestim_importe_bc','U') is not null
	drop table wfestim_importe_bc

select a.* 
into wfestim_importe_bc
from estim_importe_bc a 
join wfstro_header b on a.id_stro=b.id_stro

*/

if OBJECT_ID('wfestim_importe_gm','U') is not null
	drop table wfestim_importe_gm

select a.* 
into wfestim_importe_gm
from estim_importe_gm a 
join wfstro_header b on a.id_stro=b.id_stro

if OBJECT_ID('wfestim_polizas_gm','U') is not null
	drop table wfestim_polizas_gm

select a.* 
into wfestim_polizas_gm
from estim_polizas_gm a 
join wfstro_header b on a.id_stro=b.id_stro

if OBJECT_ID('wfestim_texto','U') is not null
	drop table wfestim_texto

select a.* 
into wfestim_texto
from estim_texto a 
join wfstro_header b on a.id_stro=b.id_stro

/* Se omitió debido a que credito_hospitalario_header_gm no existe
if OBJECT_ID('wfcredito_hospitalario_header_gm','U') is not null
	drop table wfcredito_hospitalario_header_gm

select a.* 
into wfcredito_hospitalario_header_gm
from credito_hospitalario_header_gm a
join wfstro_header b on a.id_stro=b.id_stro

*/


/* Se omitió debido a que credito_hospitalario_det_gm no existe
if OBJECT_ID('wfcredito_hospitalario_det_gm','U') is not null
	drop table wfcredito_hospitalario_det_gm

select distinct  a.* 
into wfcredito_hospitalario_det_gm
from credito_hospitalario_det_gm a
join wfcredito_hospitalario_header_gm b on a.id_stro=b.id_stro and a.nro_correla_credito=b.nro_correla_credito

*/

if OBJECT_ID('wfestim_mnc_gm','U') is not null
	drop table wfestim_mnc_gm
select a.* 
into wfestim_mnc_gm
from estim_mnc_gm a 
join wfestim_header b on a.id_stro=b.id_stro 


if OBJECT_ID('wfstro_op_pagos_impuesto_grupo','U') is not null
	drop table wfstro_op_pagos_impuesto_grupo
select a.* 
into wfstro_op_pagos_impuesto_grupo
from stro_op_pagos_impuesto_grupo a 
join wfstro_op_pagos b on a.id_stro_op=b.id_stro_op 


if OBJECT_ID('wfstro_texto','U') is not null
	drop table wfstro_texto
select a.* 
into wfstro_texto
from stro_texto a 
join wfstro_header b on a.id_stro=b.id_stro 


if OBJECT_ID('wfestim_actualiza_taller','U') is not null
	drop table wfestim_actualiza_taller
select a.* 
into wfestim_actualiza_taller
from estim_actualiza_taller a 
join wfestim_header b on a.id_stro=b.id_stro 


if OBJECT_ID('wfstro_recepcion_obs_gm','U') is not null
	drop table wfstro_recepcion_obs_gm
select a.* 
into wfstro_recepcion_obs_gm
from stro_recepcion_obs_gm a 

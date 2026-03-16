set nocount on
GO
--Reaseguro

declare @FechaInicial date = '20190101'


if OBJECT_ID('wfmreas_header','U') is not null
	drop table wfmreas_header

select a.*
	into wfmreas_header
	from mreas_header  a	
		join wfpv_header wpv on a.id_pv=wpv.id_pv


if OBJECT_ID('wfmreas_imp','U') is not null
	drop table wfmreas_imp

select a.*
	into wfmreas_imp
	from mreas_imp  a	
	join wfpv_header wpv on a.id_pv=wpv.id_pv


if OBJECT_ID('wfestim_reas_relacion','U') is not null
	drop table wfestim_reas_relacion

select a.*
	into wfestim_reas_relacion
	from estim_reas_relacion  a	
	
	
if OBJECT_ID('wfestim_reas_header','U') is not null
	drop table wfestim_reas_header

select a.*
	into wfestim_reas_header
	from estim_reas_header  a	
	


if OBJECT_ID('wfestim_reas_imp','U') is not null
	drop table wfestim_reas_imp

select a.*
	into wfestim_reas_imp
	from estim_reas_imp a	
	


if OBJECT_ID('wfstro_op_reas_relacion','U') is not null
	drop table wfstro_op_reas_relacion

select a.*
	into wfstro_op_reas_relacion
	from stro_op_reas_relacion a	
	


if OBJECT_ID('wfstro_op_reas_header','U') is not null
	drop table wfstro_op_reas_header

select a.*
	into wfstro_op_reas_header
	from stro_op_reas_header a	
	


if OBJECT_ID('wfstro_op_reas_imp','U') is not null
	drop table wfstro_op_reas_imp

select a.*
	into wfstro_op_reas_imp
	from stro_op_reas_imp a	
	


if OBJECT_ID('wfmreas_auditoria_ajustes_prima','U') is not null
	drop table wfmreas_auditoria_ajustes_prima

select a.*
	into wfmreas_auditoria_ajustes_prima
	from mreas_auditoria_ajustes_prima a	



	/*NO ENCUENTRO LA PRINCIPAL
sp_help mcta_tec  
sp_help wfmcta_header

if OBJECT_ID('wfmcta_tec','U') is not null
	drop table wfmcta_tec

select a.*
	into wfmcta_tec
	from mcta_tec a	
	join wf b on a.cod_moneda=b.cod_moneda 

*/

if OBJECT_ID('wfmcta_tec_suc','U') is not null
	drop table wfmcta_tec_suc

select a.*
	into wfmcta_tec_suc
	from mcta_tec_suc a	
	


set nocount on
GO
--Contabilidad

declare @FechaInicial date = '20190101'

if OBJECT_ID('wfasientos','U') is not null
	drop table wfasientos

select a.* 
into wfasientos
from asientos a 
WHERE a.fec_mov>=@FechaInicial


if OBJECT_ID('wfasientos_txt','U') is not null
	drop table wfasientos_txt

select distinct a.* 
into wfasientos_txt
from asientos_txt a 
join wfasientos b on a.cod_sistema=b.cod_sistema and a.nro_asiento=b.nro_asiento
and a.fec_mov=b.fec_mov


if OBJECT_ID('wfch_asientos','U') is not null
	drop table wfch_asientos

select a.* 
into wfch_asientos
from ch_asientos a 
join wfasientos b on a.id_asiento=b.id_asientos


if OBJECT_ID('wfmcb','U') is not null
	drop table wfmcb

select a.* 
into wfmcb
from mcb a 
WHERE a.fec_mov>=@FechaInicial


if OBJECT_ID('wfanalisis','U') is not null
	drop table wfanalisis

select a.* 
into wfanalisis
from analisis a 
join wfmcb b on a.id_mcb=b.id_mcb


if OBJECT_ID('wfcartera_ch','U') is not null
	drop table wfcartera_ch

select a.* 
into wfcartera_ch
from cartera_ch a 
join wfmcb b on a.id_mcb=b.id_mcb


if OBJECT_ID('wfch_mcb','U') is not null
	drop table wfch_mcb

select a.* 
into wfch_mcb
from ch_mcb a 
join wfmcb b on a.id_mcb=b.id_mcb




if OBJECT_ID('wfrecibo_header','U') is not null
	drop table wfrecibo_header

select distinct a.* 
into wfrecibo_header
from recibo_header a 
join wfmcb b on a.nro_recibo=b.nro_recibo


insert into wfrecibo_header
select distinct a.* 
from recibo_header a 
join wfcob_header b on a.nro_recibo=b.nro_recibo
where not exists(select * from wfrecibo_header b where a.nro_recibo=b.nro_recibo)



/*Se omitió porque recibo_anulado no existe
if OBJECT_ID('wfrecibo_anulado','U') is not null
	drop table wfrecibo_anulado

select a.* 
into wfrecibo_anulado
from recibo_anulado a 
join wfrecibo_header b on a.nro_recibo=b.nro_recibo

*/


/*Se omitió porque recibo_basura no existe
if OBJECT_ID('wfrecibo_basura','U') is not null
	drop table wfrecibo_basura

select a.* 
into wfrecibo_basura
from recibo_basura a 
join wfrecibo_header b on a.nro_recibo=b.nro_recibo
*/


if OBJECT_ID('wfmp','U') is not null
	drop table wfmp

select distinct a.* 
into wfmp
from mp a 
join wfmcb b on a.nro_recibo=b.nro_recibo

if OBJECT_ID('wfmp_impuesto_grupo_res','U') is not null
	drop table wfmp_impuesto_grupo_res

select a.* 
into wfmp_impuesto_grupo_res
from mp_impuesto_grupo_res a 
join wfmp b on a.id_mp=b.id_mp


if OBJECT_ID('wfmop','U') is not null
	drop table wfmop

select a.* 
into wfmop
from mop a 
WHERE a.fec_generacion>=@FechaInicial


if OBJECT_ID('wfmcb_op','U') is not null
	drop table wfmcb_op

select a.* 
into wfmcb_op
from mcb_op a 
join wfmop b on a.nro_op=b.nro_op


if OBJECT_ID('wfmop_texto','U') is not null
	drop table wfmop_texto

select a.* 
into wfmop_texto
from mop_texto a 
join wfmop b on a.nro_op=b.nro_op


/*Se omitió porque mop_metodo_pago no existe
if OBJECT_ID('wfmop_metodo_pago','U') is not null
	drop table wfmop_metodo_pago

select a.* 
into wfmop_metodo_pago
from mop_metodo_pago a 
join wfmop b on a.nro_op=b.nro_op
*/


/*Se omitió porque mop_medio_magnetico no existe
if OBJECT_ID('wfmop_medio_magnetico','U') is not null
	drop table wfmop_medio_magnetico

select a.* 
into wfmop_medio_magnetico
from mop_medio_magnetico a 
join wfmop b on a.nro_op=b.nro_op
*/

if OBJECT_ID('wfcheques_anulados','U') is not null
	drop table wfcheques_anulados

select a.* 
into wfcheques_anulados
from cheques_anulados a 
join wfmop b on a.nro_op=b.nro_op


---Catalogos de Contabilidad

if OBJECT_ID('wfasientos_tipificados_cierres','U') is not null
	drop table wfasientos_tipificados_cierres

select a.* 
into wfasientos_tipificados_cierres
from asientos_tipificados_cierres a 



/*Se omitió porque op_manual no existe
if OBJECT_ID('wfop_manual','U') is not null
	drop table wfop_manual

select distinct a.* 
into wfop_manual
from op_manual a
join wfmop b on a.nro_op = b.nro_op
*/

if OBJECT_ID('wfmp_impuesto_grupo','U') is not null
	drop table wfmp_impuesto_grupo

select a.*
	into wfmp_impuesto_grupo
	from mp_impuesto_grupo a
	join wfmp b on a.id_mp=b.id_mp


if OBJECT_ID('wfpolizas_diferidas','U') is not null
	drop table wfpolizas_diferidas

select a.*
	into wfpolizas_diferidas
	from polizas_diferidas a


if OBJECT_ID('wftmp_datos_agente_mp','U') is not null
	drop table wftmp_datos_agente_mp

select a.*
	into wftmp_datos_agente_mp
	from tmp_datos_agente_mp a
	join tmp_header b on a.id_pv=b.id_pv


if OBJECT_ID('wfhist_datos_agente_mp','U') is not null
	drop table wfhist_datos_agente_mp

select a.*
	into wfhist_datos_agente_mp
	from hist_datos_agente_mp a


if OBJECT_ID('wfmagente_saldo','U') is not null
	drop table wfmagente_saldo

select a.*
	into wfmagente_saldo
	from magente_saldo a
	join wfmagente b on a.cod_agente=b.cod_agente and a.cod_tipo_agente=b.cod_tipo_agente


if OBJECT_ID('wfsolicitud_header','U') is not null
	drop table wfsolicitud_header

select a.*
	into wfsolicitud_header
	from solicitud_header a
	join wfrecibo_header b on a.nro_recibo=b.nro_recibo and a.cod_suc=b.cod_suc 


if OBJECT_ID('wftrecibo_no_comis','U') is not null
	drop table wftrecibo_no_comis

select a.*
	into wftrecibo_no_comis
	from recibo_no_comis a
	join wfrecibo_header b on a.nro_recibo=b.nro_recibo and a.nro_asiento=b.nro_asiento 


if OBJECT_ID('wftrecibos_fuera_planilla','U') is not null
	drop table wftrecibos_fuera_planilla

select a.*
	into wftrecibos_fuera_planilla
	from recibos_fuera_planilla  a
	join wfrecibo_header b on a.nro_recibo=b.nro_recibo 


if OBJECT_ID('wftcai_header','U') is not null
	drop table wftcai_header

select a.*
	into wftcai_header
	from cai_header  a
	
	   	  
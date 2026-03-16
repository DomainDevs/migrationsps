set nocount on
GO
---Cobranza


if OBJECT_ID('wfcob_header','U') is not null
	drop table wfcob_header

	select ch.*
	into wfcob_header 
	from cob_header ch
	join wfpv_header b on ch.id_pv_cero=b.id_pv_cero

/* Se omitió, ya existe wfcob_header
		select ch.*
	into wfcob_header 
	from cob_header ch
	join polizas_migracion  b on ch.cod_ramo=b.cod_ramo and ch.nro_pol=b.nro_pol
	where b.cod_ramo=32
*/
if OBJECT_ID('wfcob_importe','U') is not null
	drop table wfcob_importe

select ch.*
	into wfcob_importe
	from cob_importe ch
	join wfcob_header b on ch.id_cob=b.id_cob

if OBJECT_ID('wfcob_ramo','U') is not null
	drop table wfcob_ramo

select ch.*
	into wfcob_ramo
	from cob_ramo ch
	join wfcob_header b on ch.id_cob=b.id_cob


if OBJECT_ID('wfcob_tipo_comprobante','U') is not null
	drop table wfcob_tipo_comprobante

select ch.*
	into wfcob_tipo_comprobante
	from cob_tipo_comprobante ch
	join wfcob_header b on ch.id_cob=b.id_cob


if OBJECT_ID('wfcob_ramo_contable','U') is not null
	drop table wfcob_ramo_contable

select ch.*
	into wfcob_ramo_contable
	from cob_ramo_contable ch
	join wfcob_ramo b on ch.id_cob=b.id_cob


if OBJECT_ID('wfbol_dep_interna','U') is not null
	drop table wfbol_dep_interna

select *
	into wfbol_dep_interna
	from bol_dep_interna 


if OBJECT_ID('wfbol_dep_interna_tarjeta','U') is not null
	drop table wfbol_dep_interna_tarjeta

select ch.*
	into wfbol_dep_interna_tarjeta
	from bol_dep_interna_tarjeta ch
	join bol_dep_interna b on ch.id_bol_dep_interna=b.id_bol_dep_interna


if OBJECT_ID('wftsuc_cierre_diario','U') is not null
	drop table wftsuc_cierre_diario

select ch.*
	into wftsuc_cierre_diario
	from tsuc_cierre_diario ch
	join tsuc b on ch.cod_suc=b.cod_suc


if OBJECT_ID('wfcartera_ch','U') is not null
	drop table wfcartera_ch

select ch.*
	into wfcartera_ch
	from cartera_ch ch


if OBJECT_ID('wfcartera_tarjeta','U') is not null
	drop table wfcartera_tarjeta

select ch.*
	into wfcartera_tarjeta
	from cartera_tarjeta ch


if OBJECT_ID('wfcartera_usuarios','U') is not null
	drop table wfcartera_usuarios

select ch.*
	into wfcartera_usuarios
	from cartera_usuarios ch

	   	 
/*Se omitió porque cob_credito_hospitalario no existe
if OBJECT_ID('wfcob_credito_hospitalario','U') is not null
	drop table wfcob_credito_hospitalario

select ch.*
	into wfcob_credito_hospitalario 
	from cob_credito_hospitalario ch
	join wfcob_header b on ch.id_cob=b.id_cob
*/

--taviso


/* Se omitió, no existe la tabla taviso_cob_header
if OBJECT_ID('wftaviso_cob_header','U') is not null
	drop table wftaviso_cob_header

select ch.*
	into wftaviso_cob_header 
	from taviso_cob_header ch
join wfpv_nro_endo b on ch.id_pv_cero=b.id_pv_cero
*/

/* Se omitió, no existe la tabla taviso_cob_aseg_res
if OBJECT_ID('wftaviso_cob_aseg_res','U') is not null
	drop table wftaviso_cob_aseg_res

select ch.*
	into wftaviso_cob_aseg_res
	from taviso_cob_aseg_res ch
join wftaviso_cob_header b on ch.nro_aviso=b.nro_aviso and ch.cod_ramo=b.cod_ramo
*/

/*El siguiente código fue omitido, debido a que las tablas taviso no se encuentran

if OBJECT_ID('wftaviso_cob_aseg','U') is not null
	drop table wftaviso_cob_aseg

select ch.*
	into wftaviso_cob_aseg
	from taviso_cob_aseg ch
join wftaviso_cob_header b on ch.nro_aviso=b.nro_aviso and ch.cod_ramo=b.cod_ramo


if OBJECT_ID('wftaviso_cob_aseg_det','U') is not null
	drop table wftaviso_cob_aseg_det

select ch.*
	into wftaviso_cob_aseg_det
	from taviso_cob_aseg_det ch
join wftaviso_cob_header b on ch.nro_aviso=b.nro_aviso and ch.cod_ramo=b.cod_ramo

if OBJECT_ID('wftaviso_cob_saldo','U') is not null
	drop table wftaviso_cob_saldo

select ch.*
	into wftaviso_cob_saldo
	from taviso_cob_saldo ch
join wftaviso_cob_header b on ch.nro_aviso=b.nro_aviso and ch.cod_ramo=b.cod_ramo

if OBJECT_ID('wftaviso_cob_aseg_mov','U') is not null
	drop table wftaviso_cob_aseg_mov

select ch.*
	into wftaviso_cob_aseg_mov
	from taviso_cob_aseg_mov ch
join wftaviso_cob_header b on ch.nro_aviso=b.nro_aviso and ch.cod_ramo=b.cod_ramo


if OBJECT_ID('wftaviso_cob_ch_cuota','U') is not null
	drop table wftaviso_cob_ch_cuota

select ch.*
	into wftaviso_cob_ch_cuota
	from taviso_cob_ch_cuota ch
join wftaviso_cob_header b on ch.nro_aviso=b.nro_aviso and ch.cod_ramo=b.cod_ramo

if OBJECT_ID('wftaviso_cob_ch_cuota_det','U') is not null
	drop table wftaviso_cob_ch_cuota_det

select ch.*
	into wftaviso_cob_ch_cuota_det
	from taviso_cob_ch_cuota_det ch
join wftaviso_cob_header b on ch.nro_aviso=b.nro_aviso and ch.cod_ramo=b.cod_ramo

*/

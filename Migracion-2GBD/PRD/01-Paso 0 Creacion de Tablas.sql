set nocount on
GO
CREATE TABLE migra_poliza
(
	anio int,
	cod_ramo numeric(5,0),
	nro_pol numeric(13,0)
)
go


insert into migra_poliza
select distinct year(getdate()), cod_ramo, nro_pol from pv_header 
where
cod_ramo=32 and
 fec_vig_hasta>='20190101'

 select * from migra_poliza
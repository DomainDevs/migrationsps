ObtenerDatosConTablaTemporal '20190101', '20240310';


Insert into migra_poliza
(
anio,
cod_ramo,
nro_pol,
cod_suc
)
select
YEAR(fec_emi),
cod_ramo,
nro_pol,
cod_suc
from TempResults


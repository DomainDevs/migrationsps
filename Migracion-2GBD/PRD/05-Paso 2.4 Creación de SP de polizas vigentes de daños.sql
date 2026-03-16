ALTER PROCEDURE [dbo].[ObtenerDatosConTablaTemporal]
    @fecha_desde DATETIME,
    @fecha_hasta DATETIME
AS
BEGIN
    SET NOCOUNT ON;

    -- Crear tabla temporal para almacenar los resultados
    CREATE TABLE  TempResults (
	    id_pv INT,
        nro_pol INT,
        cod_ramo INT,
		cod_suc INT,
        fec_emi DATETIME,
        fec_vig_desde DATETIME,
        fec_vig_hasta DATETIME
        --id_pv_cero INT,
        --tipo_fact INT,
        --id_pv INT,
        --cod_aseg INT,
        --contratante NVARCHAR(255),
        --cod_tipo_agente INT,
        --cod_agente INT,
        --monto_siniestro DECIMAL(18, 2)
    );

    -- Insertar los resultados de la consulta en la tabla temporal
    INSERT INTO TempResults (id_pv, nro_pol, cod_ramo, cod_suc,  fec_emi, fec_vig_desde, fec_vig_hasta)
    --INSERT INTO TempResults (nro_pol, cod_ramo, ramo, cod_suc, fec_emi, fec_vig_desde, fec_vig_hasta, id_pv_cero, tipo_fact, id_pv, cod_aseg, contratante, cod_tipo_agente, cod_agente, monto_siniestro)
    
   SELECT pvh.id_pv_cero,
           pvh.nro_pol,
           tra.cod_ramo,
           --tra.txt_desc AS ramo,
           Pvh.cod_suc,
           MAX(pvh.fec_emi) AS fec_emi,
           MAX(pvh.fec_vig_desde) AS fec_vig_desde,
           MAX(pvh.fec_vig_hasta) AS fec_vig_hasta
           --pvh.id_pv_cero,
           --0 as tipo_fact,
           --MAX(pvh.id_pv) AS id_pv,
           --mh.cod_aseg,
           --LTRIM(RTRIM(ISNULL(mpe.txt_nombre, '')+' '+ISNULL(mpe.txt_apellido1, ''))+' '+ISNULL(mpe.txt_apellido2, '')) AS contratante,
           --pvh.cod_tipo_agente,
           --pvh.cod_agente,
           --0.00 AS monto_siniestro
    FROM pv_header pvh
         INNER JOIN tramo tra ON tra.cod_ramo = pvh.cod_ramo
         INNER JOIN tgrupo_endo tge ON tge.cod_grupo_endo = pvh.cod_grupo_endo
         LEFT JOIN pv_col pvc ON pvc.id_pv = pvh.id_pv
         INNER JOIN maseg_header mh ON mh.cod_aseg = pvh.cod_aseg
         INNER JOIN mpersona mpe ON mpe.id_persona = mh.id_persona
    WHERE pvh.cod_grupo_endo IN (16, 5, 6, 1, 9, 23)
      AND pvh.fec_emi BETWEEN @fecha_desde AND @fecha_hasta
	  AND tra.cod_ttipo_ramo NOT IN (3,4,9,10)
    GROUP BY tra.txt_desc,
             tra.cod_ramo,
             pvh.nro_pol,
             pvh.id_pv_cero,
             mh.cod_aseg,
             mpe.txt_nombre,
             mpe.txt_apellido1,
             mpe.txt_apellido2,
             pvh.cod_tipo_agente,
             pvh.cod_agente,
             Pvh.cod_suc;

    -- Seleccionar los resultados de la tabla temporal
    SELECT 
	   id_pv,
	   cod_ramo,
       nro_pol,
	   cod_suc,
	   fec_emi
	FROM TempResults order by fec_emi;


END;

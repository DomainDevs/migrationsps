--USE [IMPSISEATL5]
--GO
--/****** Object:  StoredProcedure [dbo].[polizas_vigentes_migracion]    Script Date: 3/21/2024 11:31:24 PM ******/
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO


--ALTER procedure [dbo].[polizas_vigentes_migracion] @fec_hasta DATETIME, @cod_ramo INT, @nro_pol INT, @debug INT
--as
--DECLARE ;
/*SET @cod_ramo = 0;
SET @fec_hasta = '20211031';--20181231--20191231--20201231--20211231 ---Correr script para los 3 años que quieren
SET @nro_pol = 0;
SET @debug = 0;
*/
declare @fec_hasta as DATETIME 
declare @cod_ramo as INT 
declare @nro_pol as INT 
declare @debug as INT
SET @cod_ramo = 0;
SET @fec_hasta = '20211031';
SET @nro_pol = 0;
SET @debug = 0;


SELECT pvh.nro_pol,
       tra.[cod_ramo],
       tra.txt_desc AS ramo,
	   pvh.cod_suc,
       MAX(pvh.fec_emi) AS fec_emi,
       MAX(pvh.fec_vig_desde) AS fec_vig_desde,
       MAX(pvh.fec_vig_hasta) AS fec_vig_hasta,
       pvh.id_pv_cero,
       0 as tipo_fact,
       MAX(pvh.id_pv) AS id_pv,
       mh.cod_aseg,
       LTRIM(RTRIM(ISNULL(mpe.txt_nombre, '')+' '+ISNULL(mpe.txt_apellido1, ''))+' '+ISNULL(mpe.txt_apellido2, '')) AS contratante,
       PA.[cod_tipo_agente],
       PA.[cod_agente],
       0.00 AS monto_siniestro
INTO   #tmp_datos_pol
FROM pv_header pvh 
     INNER JOIN tramo tra ON tra.cod_ramo = pvh.cod_ramo
     INNER JOIN tgrupo_endo tge ON tge.cod_grupo_endo = pvh.cod_grupo_endo
     LEFT JOIN pv_col pvc ON pvc.id_pv = pvh.id_pv
     --INNER JOIN pv_col_categ pvcc ON [pvc].[id_pv] = [pvcc].[id_pv]
       --                              AND pvcc.cod_producto IN(4, 5, 6, 12, 11, 13, 14) --para provivir
     INNER JOIN maseg_header mh ON mh.cod_aseg = pvh.cod_aseg
     INNER JOIN mpersona mpe ON mpe.id_persona = mh.id_persona
     LEFT JOIN [dbo].[pv_agente] PA ON [PA].[id_pv] = [pvh].[id_pv]
                                       AND [PA].[cod_tipo_agente] <> 6
WHERE pvh.cod_grupo_endo IN(16, 5, 6, 1, 9, 23)
     AND pvh.fec_vig_desde <= @fec_hasta
     AND pvh.fec_vig_hasta >= @fec_hasta
     AND pvh.cod_ramo = CASE
                            WHEN @cod_ramo = 0
                            THEN pvh.cod_ramo
                            ELSE @cod_ramo
                        END
     AND pvh.[nro_pol] = CASE
                             WHEN @nro_pol = 0
                             THEN pvh.[nro_pol]
                             ELSE @nro_pol
                         END

GROUP BY tra.txt_desc,
         tra.[cod_ramo],
         pvh.nro_pol,
		 pvh.cod_suc,
         pvh.id_pv_cero,
         --pvc.tipo_fact,
         mh.cod_aseg,
         mpe.txt_nombre,
         mpe.txt_apellido1,
         mpe.txt_apellido2,
         PA.[cod_tipo_agente],
         PA.[cod_agente]
ORDER BY tra.txt_desc ASC,
         pvh.nro_pol ASC;
         --FIN QUERY 1
         --Datos de la tabla temporal de datos de pólizas
IF @debug = 1 
    BEGIN
        SELECT nro_pol,
               [cod_ramo],
               ramo,
			   cod_suc,
               fec_emi,
               fec_vig_desde,
               fec_vig_hasta,
               id_pv_cero,
               tipo_fact,
               id_pv,
               cod_aseg,
               contratante,
               [cod_tipo_agente],
               [cod_agente]
       FROM #tmp_datos_pol;
    END;
		
         --Creación de la tabla temporal para datos de pagadores
CREATE TABLE #tmp_datos_rpt
(nro_pol               NUMERIC(20, 0),
 cod_ramo              INT,
 ramo                  VARCHAR(80),
 cod_suc               NUMERIC(3, 0),
 fec_vig_desde         SMALLDATETIME,
 fec_vig_hasta         SMALLDATETIME,
 cod_ind_empre         INT,
 pagador               VARCHAR(50),
 nro_asegurados        INT,
 suma_aseg             NUMERIC(18, 2),
 contratante           VARCHAR(255),
 prima                 NUMERIC(18, 2),
 prima_pagada          NUMERIC(18, 2),
 comision_seguro       NUMERIC(18, 2),
 cod_aseg              INT,
 fec_emi               SMALLDATETIME,
 [cod_agente]          INT,
 [cod_tipo_agente]     INT,
 periodicidad_prima    VARCHAR(255),
 monto_siniestros_r    NUMERIC(18, 2),
 cantidad_siniestros_r NUMERIC(18, 0),
 monto_siniestros_p    NUMERIC(18, 2),
 cantidad_siniestros_p NUMERIC(18, 0)
);
	
         --Variables para el cursor
DECLARE @cr_nro_pol AS NUMERIC(20, 0);
DECLARE @cr_ramo AS VARCHAR(80);
DECLARE @cr_cod_suc AS NUMERIC(3, 0);
DECLARE @cr_fec_desde AS SMALLDATETIME;
DECLARE @cr_fec_hasta AS SMALLDATETIME;
DECLARE @cr_id_pv_cero AS INT;
DECLARE @cr_tipo_fact VARCHAR(1);
DECLARE @cr_id_pv AS INT;
DECLARE @cr_contratante AS VARCHAR(255);
DECLARE @codigo_contratante AS INT;
DECLARE @cr_fec_emi AS SMALLDATETIME;
DECLARE @cr_cod_ramo AS INT;
DECLARE @cr_cod_agente AS INT;
DECLARE @cr_cod_tipo_agente AS INT;
DECLARE @imp_suma NUMERIC(18, 2);
DECLARE @imp_prima NUMERIC(18, 2);
DECLARE @imp_prima_pagada NUMERIC(18, 2);
DECLARE @imp_comis NUMERIC(18, 2);
	



         --Se declara el cursor
DECLARE @cr_polizas CURSOR;
         --Se obtiene los datos de la tabla temporal a un cursor
SET @cr_polizas = CURSOR
FOR SELECT nro_pol,
           ramo,		   
		   cod_suc,		   
           fec_vig_desde,
           fec_vig_hasta,
           id_pv_cero,
           tipo_fact,
           id_pv,
		   contratante,  
		   fec_emi,
		   cod_ramo,
		   cod_aseg,
           [cod_agente],     
		   [cod_tipo_agente]		   
    FROM #tmp_datos_pol
FOR READ ONLY;
	
         --Se abre el cursor
OPEN @cr_polizas;
         --Se obtienen los datos del cursor
FETCH NEXT FROM @cr_polizas INTO @cr_nro_pol, @cr_ramo, @cr_cod_suc, @cr_fec_desde, @cr_fec_hasta, @cr_id_pv_cero, @cr_tipo_fact, @cr_id_pv, @cr_contratante, @cr_fec_emi, @cr_cod_ramo, @codigo_contratante, @cr_cod_agente, @cr_cod_tipo_agente;
         --Mientras el estado no indique un error de lectura
WHILE @@FETCH_STATUS = 0
         --Inicio de las operaciones con los datos del cursor
    BEGIN
	
                 --Se declara cursor para pagadores
        DECLARE @cr_pagadores01 CURSOR;
        DECLARE @cr_pagadores02 CURSOR;
                 --Se declaran las variables para el cursor @cr_pagadores01
        DECLARE @cr_cod_ind_empre01 NUMERIC(5, 0);
        DECLARE @cr_pagador01 VARCHAR(50);
        DECLARE @cr_nro_asegurados01 INT;		
                 --Se declaran las variables para el cursor @cr_pagadores02
        DECLARE @cr_cod_ind_empre02 NUMERIC(5, 0);
        DECLARE @cr_pagador02 VARCHAR(50);
        DECLARE @cr_nro_asegurados02 INT;
        DECLARE @cr_ult_id_pv_fact02 INT;
        DECLARE @cod_aseg_pag INT;
        DECLARE @cr_nro_aseg02 INT;
        DECLARE @cr_ult_id_pv INT;
        DECLARE @cr_ult_id_pv_gen INT;
        SET @cr_ult_id_pv = NULL;
        SELECT @cr_ult_id_pv = MAX(ph.id_pv)
        FROM pv_header ph
        WHERE ph.id_pv_cero = @cr_id_pv_cero
              AND ph.id_pv > @cr_id_pv
              AND ph.fec_vig_desde <= @fec_hasta
              AND ph.fec_vig_hasta >= @fec_hasta
              AND ph.cod_grupo_endo IN(3, 11, 13, 18, 51);
                 --Se verifica el tipo de facturación


        SELECT @cr_ult_id_pv_gen = MAX(ph.id_pv)
        FROM pv_header ph
        WHERE ph.id_pv_cero = @cr_id_pv_cero
              AND ph.id_pv > @cr_id_pv
              AND ph.[fec_emi] <= @fec_hasta+' 23:59:59';
        IF @cr_ult_id_pv_gen IS NULL
            BEGIN
                SET @cr_ult_id_pv_gen = @cr_id_pv;
            END;

                 --SELECT @cr_ult_id_pv,@cr_ult_id_pv_gen,@cr_id_pv_cero

        IF @cr_ult_id_pv IS NULL
            BEGIN
                IF @cr_tipo_fact IN('C', 'D')
                    BEGIN 
                                 --Se asignan los valores al cursor
                        SET @cr_pagadores01 = CURSOR
                        FOR 
                                     --Se obtienen los pagadores y número de pagador por asegurado
                            SELECT pce.cod_ind_empresa,
                                   --pce.txt_nombre pagador,
                                   pce.[cod_aseg_empre] cod_aseg_pag,
                                   COUNT(dc.id_persona) AS nro_asegurados
                            FROM  di_col dc
                                 INNER JOIN pv_col_empresa pce ON pce.id_pv = dc.id_pv_cero
                                                                  AND pce.cod_ind_empresa = dc.cod_ind_empresa
                            WHERE dc.id_pv_cero = @cr_id_pv_cero
                                  AND (dc.fec_baja IS NULL
                                       OR dc.fec_baja > @fec_hasta)
                            GROUP BY pce.cod_ind_empresa,
                                     --pce.txt_nombre,
                                     pce.[cod_aseg_empre]
                                 --Se indica que el cursor es de solo lectura
                        FOR READ ONLY;					
                                 --Se procede a recorrer el cursor
                        OPEN @cr_pagadores01;
                                 --Se obtienen los datos del cursor
                        FETCH NEXT FROM @cr_pagadores01 INTO @cr_cod_ind_empre01, @cr_pagador01, @cod_aseg_pag, @cr_nro_asegurados01;
                                 --Mientras el estado no indique un error de lectura
                        WHILE @@FETCH_STATUS = 0
                                 --Inicio de las operaciones con los datos del cursor
                            BEGIN
                                         --Se obtiene la suma asegurada
                                SELECT @imp_suma = ISNULL(SUM(dcc.imp_suma_aseg), 0)
                                FROM di_col_cober dcc
                                     -- INNER JOIN tvtries_desc tvd ON tvd.cod_ramo_tec = dcc.cod_ramo_tec
                                     --                               AND tvd.cod_subramo_tec = dcc.cod_subramo_tec
                                     --                               AND tvd.cod_riesgo = dcc.cod_riesgo
                                     INNER JOIN di_col dic ON dic.id_pv_cero = dcc.id_pv_cero
                                                              AND dic.nro_aseg = dcc.nro_aseg
                                                              AND dic.nro_pariente = dcc.nro_pariente
                                WHERE 
								--tvd.sn_afecta_cob_basica = -1 AND
                                       dcc.id_pv_fact =
(
    SELECT MAX(id_pv_fact)
    FROM di_col_fact dcf
    WHERE dcf.id_pv_cero = @cr_id_pv_cero
          AND dcf.nro_aseg = dcc.nro_aseg
          AND dcf.nro_pariente = dcc.nro_pariente
          AND dcf.id_pv_fact >= @cr_id_pv
          AND [dcf].[id_pv_fact] <= @cr_ult_id_pv_gen --CMEJIA
)
                                      AND dic.id_pv_cero = @cr_id_pv_cero
                                      AND dic.cod_ind_empresa = @cr_cod_ind_empre01
                                      AND (dic.fec_baja IS NULL
                                           OR dic.fec_baja > @fec_hasta);
                                         --Se obtiene la suma asegura, el agente y la comisión del agente.
                                SELECT @imp_prima = SUM(ISNULL(dcf.imp_prima_neta, 0)),
                                       @imp_comis = SUM(ISNULL(pagc.pje_comis_normal, 0) * ISNULL(dcf.imp_prima_neta, 0) / 100)
                                FROM di_col dc
                                     INNER JOIN di_col_fact dcf ON dcf.id_pv_cero = dc.id_pv_cero
                                                                   AND dcf.nro_aseg = dc.nro_aseg
                                                                   AND dcf.nro_pariente = dc.nro_pariente
                                     INNER JOIN pv_header ph ON ph.id_pv = dcf.id_pv_fact
                                     INNER JOIN maseg_header mh ON mh.cod_aseg = dc.cod_aseg
                                     INNER JOIN pv_col_empresa pce ON pce.id_pv = dc.id_pv_cero
                                                                      AND pce.cod_ind_empresa = dc.cod_ind_empresa
                                     INNER JOIN magente mag ON mag.cod_tipo_agente = ph.cod_tipo_agente
                                                               AND mag.cod_agente = ph.cod_agente
                                     INNER JOIN pv_agente pag ON pag.id_pv = ph.id_pv
                                                                 AND pag.cod_tipo_agente = ph.cod_tipo_agente
                                                                 AND pag.cod_agente = ph.cod_agente
                                     INNER JOIN pv_agente_comis pagc ON pagc.id_pv = pag.id_pv
                                                                        AND pagc.ind_agente = pag.ind_agente
                                WHERE dc.id_pv_cero = @cr_id_pv_cero
                                      AND dc.cod_ind_empresa = @cr_cod_ind_empre01
                                               --AND (dc.fec_baja IS NULL OR dc.fec_baja > @fec_hasta)
                                      AND ph.id_pv >= @cr_id_pv
                                      AND [ph].[id_pv] <= @cr_ult_id_pv_gen; --ADD CMEJIA
                                         --Se procede a hacer el insert de los datos en la tabla temporal
										-- SELECT @cr_id_pv,@cr_ult_id_pv_gen,@cr_id_pv_cero,@cr_cod_ind_empre01
										--prima
                                SELECT @imp_prima = SUM(ISNULL(PPC.[imp_prima_eq], 0))
                                FROM pv_header ph
                                     JOIN [dbo].[pv_pagador_cuota] PPC ON ph.id_pv = PPC.[id_pv]
                                WHERE ph.id_pv_cero = @cr_id_pv_cero
                                      AND [PPC].[cod_aseg] = @cod_aseg_pag
                                      AND ph.id_pv >= @cr_id_pv
                                      AND [ph].[id_pv] <= @cr_ult_id_pv_gen;
                                --prima pagada
                                SELECT @imp_prima_pagada = SUM(ISNULL(PPC.[imp_prima_eq], 0))
                                FROM pv_header ph
                                     JOIN [dbo].[pv_pagador_cuota] PPC ON ph.id_pv = PPC.[id_pv]
                                WHERE ph.id_pv_cero = @cr_id_pv_cero
                                      AND [PPC].[cod_aseg] = @cod_aseg_pag
                                      AND [PPC].[cod_estado] = 2
                                      AND ph.id_pv >= @cr_id_pv
                                      AND [ph].[id_pv] <= @cr_ult_id_pv_gen;
                                INSERT INTO #tmp_datos_rpt
(nro_pol,
 ramo,
 cod_suc,
 fec_vig_desde,
 fec_vig_hasta,
 cod_ind_empre,
 pagador,
 nro_asegurados,
 suma_aseg,
 contratante,
 prima,
 comision_seguro,
 cod_aseg,
 fec_emi,
 cod_ramo,
 [cod_agente],
 [cod_tipo_agente],
 prima_pagada
)
                                       SELECT @cr_nro_pol,
                                              @cr_ramo,
											  @cr_cod_suc,
                                              @cr_fec_desde,
                                              @cr_fec_hasta,
                                              @cod_aseg_pag,
                                              @cr_pagador01,
                                              @cr_nro_asegurados01,
                                              @imp_suma,
                                              @cr_contratante,
                                              @imp_prima,
                                              @imp_comis,
                                              @codigo_contratante,
                                              @cr_fec_emi,
                                              @cr_cod_ramo,
                                              @cr_cod_agente,
                                              @cr_cod_tipo_agente,
                                              @imp_prima_pagada;
	
                                         --Se obtiene el siguiente record del cursor
                                FETCH NEXT FROM @cr_pagadores01 INTO @cr_cod_ind_empre01, @cr_pagador01, @cod_aseg_pag, @cr_nro_asegurados01;
                            END;
                                 --Se cierra el cursor
                        CLOSE @cr_pagadores01;
                                 --Se destruye el cursor y se libera la memoria ocupada por este
                        DEALLOCATE @cr_pagadores01;
                    END;
                    ELSE
                    BEGIN 
                                 --Se asignan los valores al cursor
                        SET @cr_pagadores02 = CURSOR
                        FOR SELECT dc.nro_aseg,
                                   dc.cod_ind_empresa,
                                   mh.txt_nom_factura pagador,
                                   mh.cod_aseg cod_aseg_pagador,
                                   COUNT(dc.id_persona) nro_asegurados,
                                   MAX(dcf.id_pv_fact) ult_id_pv_fact
                            FROM di_col dc
                                 INNER JOIN di_col_fact dcf ON dcf.id_pv_cero = dc.id_pv_cero
                                                               AND dcf.nro_aseg = dc.nro_aseg
                                                               AND dcf.nro_pariente = dc.nro_pariente
                                 INNER JOIN di_col dc2 ON dc2.id_pv_cero = dc.id_pv_cero
                                                          AND dc2.nro_aseg = dc.nro_aseg
                                                          AND dc2.nro_pariente = 0
                                 INNER JOIN maseg_header mh ON mh.cod_aseg = dc2.cod_aseg
                            WHERE dc.id_pv_cero = @cr_id_pv_cero
                                  AND dcf.id_pv_fact >= @cr_id_pv
                                  AND (dc.fec_baja IS NULL
                                       OR dc.fec_baja > @fec_hasta)
                            GROUP BY dc.nro_aseg,
                                     dc.cod_ind_empresa,
                                     mh.txt_nom_factura,
                                     mh.cod_aseg
                        FOR READ ONLY;					
                                 --
                                 --Se procede a recorrer el cursor
                        OPEN @cr_pagadores02;
                                 --Se obtienen los datos del cursor
                        FETCH NEXT FROM @cr_pagadores02 INTO @cr_nro_aseg02, @cr_cod_ind_empre02, @cr_pagador02, @cod_aseg_pag, @cr_nro_asegurados02, @cr_ult_id_pv_fact02;
                                 --Mientras el estado no indique un error de lectura
                        WHILE @@FETCH_STATUS = 0
                                 --Inicio de las operaciones con los datos del cursor
                            BEGIN
                                         --Se obtiene la suma asegurada
                                SELECT @imp_suma = ISNULL(SUM(dcc.imp_suma_aseg), 0)
                                FROM di_col_cober dcc
                                     --INNER JOIN tvtries_desc tvd ON tvd.cod_ramo_tec = dcc.cod_ramo_tec
                                     --                               AND tvd.cod_subramo_tec = dcc.cod_subramo_tec
                                     --                               AND tvd.cod_riesgo = dcc.cod_riesgo
                                     INNER JOIN di_col dic ON dic.id_pv_cero = dcc.id_pv_cero
                                                              AND dic.nro_aseg = dcc.nro_aseg
                                                              AND dic.nro_pariente = dcc.nro_pariente
                                WHERE --tvd.sn_afecta_cob_basica = -1 AND
                                       dcc.id_pv_fact = @cr_ult_id_pv_fact02
                                      AND dic.id_pv_cero = @cr_id_pv_cero
                                      AND dic.cod_ind_empresa = @cr_cod_ind_empre02
                                      AND dcc.nro_aseg = @cr_nro_aseg02;
                                         --AND (dic.fec_baja IS NULL OR dic.fec_baja > @fec_hasta)
                                         --Se obtiene la suma asegura, el agente y la comisión del agente.
                                SELECT @imp_prima = SUM(ISNULL(dcf.imp_prima_neta, 0)),
                                       @imp_comis = SUM(ISNULL(pagc.pje_comis_normal, 0) * ISNULL(dcf.imp_prima_neta, 0) / 100)
                                FROM di_col dc
                                     INNER JOIN di_col_fact dcf ON dcf.id_pv_cero = dc.id_pv_cero
                                                                   AND dcf.nro_aseg = dc.nro_aseg
                                                                   AND dcf.nro_pariente = dc.nro_pariente
                                     INNER JOIN pv_header ph ON ph.id_pv = dcf.id_pv_fact
                                     INNER JOIN maseg_header mh ON mh.cod_aseg = dc.cod_aseg
                                     INNER JOIN pv_col_empresa pce ON pce.id_pv = dc.id_pv_cero
                                                                      AND pce.cod_ind_empresa = dc.cod_ind_empresa
                                     INNER JOIN magente mag ON mag.cod_tipo_agente = ph.cod_tipo_agente
                                                               AND mag.cod_agente = ph.cod_agente
                                     INNER JOIN pv_agente pag ON pag.id_pv = ph.id_pv
                                                                 AND pag.cod_tipo_agente = ph.cod_tipo_agente
                                                                 AND pag.cod_agente = ph.cod_agente
                                     INNER JOIN pv_agente_comis pagc ON pagc.id_pv = pag.id_pv
                                                                        AND pagc.ind_agente = pag.ind_agente
                                WHERE dc.id_pv_cero = @cr_id_pv_cero
                                      AND dc.cod_ind_empresa = @cr_cod_ind_empre01
                                               --AND (dc.fec_baja IS NULL OR dc.fec_baja > @fec_hasta)
                                      AND ph.id_pv >= @cr_id_pv;
								--prima
                                SELECT @imp_prima = SUM(ISNULL(PPC.[imp_prima_eq], 0))
                                FROM pv_header ph
                                     JOIN [dbo].[pv_pagador_cuota] PPC ON ph.id_pv = PPC.[id_pv]
                                WHERE ph.id_pv_cero = @cr_id_pv_cero
                                      AND [PPC].[cod_aseg] = @cod_aseg_pag
                                      AND ph.id_pv >= @cr_id_pv
                                      AND [ph].[id_pv] <= @cr_ult_id_pv_gen;
                                --prima pagada
                                SELECT @imp_prima_pagada = SUM(ISNULL(PPC.[imp_prima_eq], 0))
                                FROM pv_header ph
                                     JOIN [dbo].[pv_pagador_cuota] PPC ON ph.id_pv = PPC.[id_pv]
                                WHERE ph.id_pv_cero = @cr_id_pv_cero
                                      AND [PPC].[cod_aseg] = @cod_aseg_pag
                                      AND [PPC].[cod_estado] = 2
                                      AND ph.id_pv >= @cr_id_pv
                                      AND [ph].[id_pv] <= @cr_ult_id_pv_gen;

                                         --Se procede a hacer el insert de los datos en la tabla temporal
                                INSERT INTO #tmp_datos_rpt
(nro_pol,
 ramo,
 cod_suc,
 fec_vig_desde,
 fec_vig_hasta,
 cod_ind_empre,
 pagador,
 nro_asegurados,
 suma_aseg,
 contratante,
 prima,
 comision_seguro,
 cod_aseg,
 fec_emi,
 cod_ramo,
 [cod_agente],
 [cod_tipo_agente],
 [prima_pagada]
)
                                SELECT @cr_nro_pol,
                                       @cr_ramo,
									   @cr_cod_suc,
                                       @cr_fec_desde,
                                       @cr_fec_hasta,
                                       @cod_aseg_pag,
                                       @cr_pagador01,
                                       @cr_nro_asegurados01,
                                       @imp_suma,
                                       @cr_contratante,
                                       @imp_prima,
                                       @imp_comis,
                                       @codigo_contratante,
                                       @cr_fec_emi,
                                       @cr_cod_ramo,
                                       @cr_cod_agente,
                                       @cr_cod_tipo_agente,
                                       @imp_prima_pagada;
							
                                         --
                                FETCH NEXT FROM @cr_pagadores02 INTO @cr_nro_aseg02, @cr_cod_ind_empre02, @cr_pagador02, @cod_aseg_pag, @cr_nro_asegurados02, @cr_ult_id_pv_fact02;
                            END;
                                 --Se cierra el cursor
                        CLOSE @cr_pagadores02;
                                 --Se destruye el cursor y se libera la memoria ocupada por este
                        DEALLOCATE @cr_pagadores02;
                    END;
            END;
                 --Se obtiene el siguiente record del cursor
        FETCH NEXT FROM @cr_polizas INTO @cr_nro_pol, @cr_ramo, @cr_cod_suc, @cr_fec_desde, @cr_fec_hasta, @cr_id_pv_cero, @cr_tipo_fact, @cr_id_pv, @cr_contratante, @codigo_contratante, @cr_fec_emi, @cr_cod_ramo, @cr_cod_agente, @cr_cod_tipo_agente;
    		END;
         --Se cierra el cursor
CLOSE @cr_polizas;
         --Se destruye el cursor y se libera la memoria ocupada por este
DEALLOCATE @cr_polizas;

/*CREATE TABLE #periodicidad
(cod_ramo  INT NOT NULL,
 nro_pol   INT NOT NULL,
 cod_ppago INT DEFAULT 0 NOT NULL
);
INSERT INTO #periodicidad
(cod_ramo,
 nro_pol,
 cod_ppago
)
       SELECT ph.cod_ramo,
              ph.nro_pol,
              cod_ppago = ISNULL(MAX(pp.cod_ppago), -1)
       FROM pv_header ph,
            pv_pagador pp,
            pv_pagador_cuota ppc,
            #tmp_datos_rpt pol
       WHERE ph.cod_ramo = pol.cod_ramo
             AND ph.nro_pol = pol.nro_pol
                      -- AND ph.nro_endoso = 0
             AND ph.id_pv = pp.id_pv
             AND ph.id_pv = ppc.id_pv
       GROUP BY ph.cod_ramo,
                ph.nro_pol;
	*/

--Se elmina la tabla temporal de pólizas
DROP TABLE #tmp_datos_pol;

/*UPDATE #tmp_datos_rpt
  SET
      periodicidad_prima = --1=Anual, 2=Semestral, 3=Trimestral, 4=Bimensual, 5=Mensual, 6=Quincenal,
               --7=Semanal, 8=Al Vencimiento, 9=Otras
      CASE
          WHEN pe.cod_ppago = 1
          THEN 'ANUAL'--1 --Anual
          WHEN pe.cod_ppago = 2
          THEN 'SEMESTRAL'--2 --Semestral
          WHEN pe.cod_ppago IN(3, 20, 21)
          THEN 'OTRO/CUATRIMESTRAL'--9  --Otro/cuatrimestral
          WHEN pe.cod_ppago IN(4, 15, 16)
          THEN 'TRIMESTRAL'--3  --trimestral
          WHEN pe.cod_ppago IN(5, 7, 8, 9, 10, 11)
          THEN 'OTRAS'--9 -- Otras
          WHEN pe.cod_ppago IN(6)
          THEN 'BIMENSUAL'--4 --bimensual
          WHEN pe.cod_ppago IN(12, 13, 14, 17, 18, 19)
          THEN 'MENSUAL'--5 --mensual
          ELSE 'OTRAS'--9 -- otras
      END
FROM #tmp_datos_rpt p, #periodicidad pe
WHERE p.nro_pol*=pe.nro_pol
      AND p.cod_ramo*=pe.cod_ramo;
DROP TABLE #periodicidad;
*/

--siniestros tomados fin
         --la poliza de la corte
/*DELETE FROM #tmp_datos_rpt
WHERE [#tmp_datos_rpt].[nro_pol] IN(250, 2)
      AND [#tmp_datos_rpt].[cod_ramo] = 35;
		 --las dos polizas de la pnc y la corte
DELETE FROM #tmp_datos_rpt
WHERE [#tmp_datos_rpt].[nro_pol] IN(261, 262, 264, 265, 213)
      AND [#tmp_datos_rpt].[cod_ramo] = 36;
DELETE FROM #tmp_datos_rpt
WHERE [#tmp_datos_rpt].[cod_aseg] IN(107488, 10001);*/

insert into migra_poliza
SELECT distinct --ramo, --AS RAMO,
		year(@fec_hasta),
       cod_ramo,
       nro_pol,
	   cod_suc/*, --AS 'PÓLIZA',
       fec_vig_desde, -- AS 'VIGENCIA DESDE',
       fec_vig_hasta, -- AS 'VIGENCIA HASTA',
       cod_aseg, --AS 'CODIGO CONTRATANTE', --ADD CMEJIA
       contratante, --AS CONTRATANTE,
       #tmp_datos_rpt.[cod_agente],
       #tmp_datos_rpt.[cod_tipo_agente],
       M.[txt_cheque_a_nom], -- AS 'AGENTE',
       SUM(prima) prima, --AS 'PRIMA',
       SUM(suma_aseg) suma_asegurada, --AS 'SUMA ASEGURADA',
       SUM(comision_seguro) comision, --AS 'COMISION'
	   sum([#tmp_datos_rpt].[nro_asegurados]) num_asegurados
            --  SUM(prima_pagada) AS 'PRIMA PAGADA'*/
--INTO #tmp_polizas_vigentes
FROM #tmp_datos_rpt b where 
not exists(select * from migra_poliza a where a.nro_pol=b.nro_pol and a.cod_ramo=b.cod_ramo and a.cod_suc=b.cod_suc)
    -- JOIN [dbo].[magente] M ON #tmp_datos_rpt.[cod_agente] = [M].[cod_agente]
      --                         AND #tmp_datos_rpt.[cod_tipo_agente] = [M].[cod_tipo_agente]
/*GROUP BY ramo,
         cod_ramo,
         nro_pol,
         fec_vig_desde,
         fec_vig_hasta,
         cod_aseg,
         contratante,
         #tmp_datos_rpt.[cod_agente],
         #tmp_datos_rpt.[cod_tipo_agente],
         M.[txt_cheque_a_nom]*/
/*ORDER BY 11 DESC,
         ramo ASC,
         nro_pol ASC;
		 */
/*
		 ---siniestros
CREATE TABLE #sini
(cod_ramo        INT NOT NULL,
 nro_pol         INT NOT NULL,
 sini_reserva    NUMERIC(18, 2) DEFAULT 0 NOT NULL,
 cantidad_r      NUMERIC(18, 0) DEFAULT 0 NOT NULL,
 sini_pagado     NUMERIC(18, 2) DEFAULT 0 NOT NULL,
 cantidad_pagado NUMERIC(18, 0) DEFAULT 0 NOT NULL
);
INSERT INTO [#sini]
([cod_ramo],
 [nro_pol],
 [sini_reserva],
 [cantidad_r],
 [sini_pagado],
 [cantidad_pagado]
)
       SELECT [TCRSV].[cod_ramo],
              [TCRSV].[nro_pol],
              CASE
                  WHEN TCRSV.[estado] = 'RESERVADO'
                  THEN SUM([TCRSV].[imp_reembolso_cia])
                  ELSE 0
              END reservado,
              CASE
                  WHEN TCRSV.[estado] = 'RESERVADO'
                  THEN COUNT(TCRSV.[nro_stro])
                  ELSE 0
              END creservado,
              CASE
                  WHEN TCRSV.[estado] = 'SINIESTRO PAGADO TOTALMENTE'
                  THEN SUM([TCRSV].[imp_reembolso_cia])
                  ELSE 0
              END pagado,
              CASE
                  WHEN TCRSV.[estado] = 'SINIESTRO PAGADO TOTALMENTE'
                  THEN COUNT(TCRSV.[nro_stro])
                  ELSE 0
              END cpagado
       FROM [dbo].[tmp_calculo_reporte_siniestros_vida] TCRSV
            JOIN [#tmp_polizas_vigentes] TPV ON TCRSV.[cod_ramo] = TPV.[cod_ramo]
                                                AND TCRSV.[nro_pol] = TPV.[nro_pol]
       WHERE CONVERT(CHAR(10), [TCRSV].[fec_registro], 112) >= TPV.[fec_vig_desde]
             AND CONVERT(CHAR(10), [TCRSV].[fec_registro], 112) <= TPV.[fec_vig_hasta]
             AND TCRSV.[estado] IN('RESERVADO', 'SINIESTRO PAGADO TOTALMENTE')
       GROUP BY [TCRSV].[cod_ramo],
                [TCRSV].[nro_pol],
                TCRSV.[estado];
INSERT INTO [#sini]
([cod_ramo],
 [nro_pol],
 [sini_reserva],
 [cantidad_r],
 [sini_pagado],
 [cantidad_pagado]
)
       SELECT TCRSG.[cod_ramo],
              TCRSG.[nro_pol],
              CASE
                  WHEN TCRSG.[estado] = 'RESERVAR Y NO PAGAR'
                  THEN SUM(TCRSG.[imp_reembolso_cia])
                  ELSE 0
              END reservado,
              CASE
                  WHEN TCRSG.[estado] = 'RESERVAR Y NO PAGAR'
                  THEN COUNT(TCRSG.nro_siniestro)
                  ELSE 0
              END creservado,
              CASE
                  WHEN TCRSG.[estado] = 'RESERVAR, LIQUIDAR Y PAGAR'
                  THEN SUM(TCRSG.[imp_reembolso_cia])
                  ELSE 0
              END pagado,
              CASE
                  WHEN TCRSG.[estado] = 'RESERVAR, LIQUIDAR Y PAGAR'
                  THEN COUNT(TCRSG.nro_siniestro)
                  ELSE 0
              END cpagado
       FROM [dbo].[tmp_calculo_reporte_siniestros_gm] TCRSG
            JOIN [#tmp_polizas_vigentes] TPV ON TCRSG.[cod_ramo] = TPV.[cod_ramo]
                                                AND TCRSG.[nro_pol] = TPV.[nro_pol]
       WHERE CONVERT(CHAR(10), [TCRSG].[fec_registro], 112) >= TPV.[fec_vig_desde]
             AND CONVERT(CHAR(10), [TCRSG].[fec_registro], 112) <= TPV.[fec_vig_hasta]
             AND TCRSG.[estado] IN('RESERVAR Y NO PAGAR', 'RESERVAR, LIQUIDAR Y PAGAR')
       GROUP BY TCRSG.[cod_ramo],
                TCRSG.[nro_pol],
                TCRSG.[estado];
SELECT [#sini].[cod_ramo],
       [#sini].[nro_pol],
       SUM([#sini].[sini_reserva]) reservado,
       SUM([#sini].[cantidad_r]) reservadoc,
       SUM([#sini].[sini_pagado]) pagado,
       SUM([#sini].[cantidad_pagado]) pagadoc
INTO #siniestros
FROM [#sini]
GROUP BY [#sini].[cod_ramo],
         [#sini].[nro_pol];*/

/*INSERT INTO polizas_activas
       SELECT a.*,
              MONTH(@fec_hasta) mes,
              YEAR(@fec_hasta) anio
       FROM #tmp_polizas_vigentes a
       WHERE [a].[cod_ramo] IN(39, 36, 45, 43);
	   */
/*SELECT a.*,
       b.[reservado],
       b.[reservadoc],
       b.[pagado],
       b.[pagadoc]
FROM #tmp_polizas_vigentes a
     left JOIN #siniestros b ON [a].[nro_pol] = b.[nro_pol]
                           AND a.[cod_ramo] = [b].[cod_ramo];*/

--Se elmina la tabla temporal de pagadores
--drop table #tmp_datos_pol;
DROP TABLE #tmp_datos_rpt;
--DROP TABLE #tmp_polizas_vigentes;
--DROP TABLE #sini;
--DROP TABLE #siniestros;

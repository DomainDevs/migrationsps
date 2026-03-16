

UPDATE dbo.tgenero_vida
SET txt_genero = 'MASCULINO'
WHERE txt_desc = 'M'
 

UPDATE dbo.tgenero_vida
SET txt_genero = 'FEMENINO'
WHERE txt_desc = 'F'

INSERT INTO dbo.tusuario_ramo(cod_usuario,cod_ramo)
SELECT 'DEMO', cod_ramo FROM tramo WHERE sn_ramo_comercial = -1

UPDATE tvprod_cob
SET cod_redondeo = 2 --Redondeo de prima


UPDATE tvprod_capitales
SET cod_redondeo = 99 -- Redondeo de Suma"


UPDATE dbo.tgenero_vida
SET txt_genero = 'MASCULINO'
WHERE txt_desc = 'M'


UPDATE dbo.tgenero_vida
SET txt_genero = 'FEMENINO'
WHERE txt_desc = 'F'


UPDATE dbo.ttipo_telef
SET sn_email = -1
, sn_telef = 0 
WHERE txt_desc = 'E-MAIL'


UPDATE dbo.ttipo_telef
SET sn_email = 0
WHERE sn_email <> -1

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = NULL 
WHERE txt_desc = 'RAMO TECNICO' -- cod_ttipo_ramo = 0

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 2 
WHERE txt_desc = 'GENERALES' --cod_ttipo_ramo = 1

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 1
WHERE txt_desc = 'AUTOS'  -- cod_ttipo_ramo = 2

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 3
WHERE txt_desc = 'VIDA GRUPO - ACC.PERSONALES' -- cod_ttipo_ramo = 3

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 8
WHERE txt_desc = 'ACCIDENTES' -- cod_ttipo_ramo = 4

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 5
WHERE txt_desc = 'TRANSPORTES' -- cod_ttipo_ramo = 5

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 9
WHERE txt_desc = 'VIDA INDIVIDUAL' -- cod_ttipo_ramo = 9

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 10
WHERE txt_desc = 'SALUD' -- cod_ttipo_ramo = 10

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 2
WHERE txt_desc = 'MODULAR' -- cod_ttipo_ramo = 12


UPDATE dbo.ttipo_ramo
SET cod_datos_emi = NULL
WHERE txt_desc IN (
'CAUCION JUDICIAL'
,'AERONAVEGACION' 
,'GENERAL LIBILITY'
,'S.O.A.T.'
,'A.R.P.'
,'CUMPLIMIENTO - FIANZAS - MANEJO'
,'MANEJO'
,'SEGURO OBRERO'
)

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 7
WHERE txt_desc = 'FIANZA' --cod_ttipo_ramo = 16

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 2
WHERE txt_desc = 'RESPONSABILIDAD CIVIL' -- cod_ttipo_ramo = 18

UPDATE dbo.ttipo_ramo
SET cod_datos_emi = 8
WHERE txt_desc = 'AGRICOLA' -- cod_ttipo_ramo = 19


INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 1)
GO

INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 2)
GO

INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 3)
GO

INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 4)
GO

INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 5)
GO

INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 7)
GO

INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 9)
GO

INSERT INTO dbo.tpto_vta_suc_asoc (cod_pto_vta, cod_suc)
VALUES (1, 99)
GO

BEGIN TRAN 

	DECLARE @cod_ppago NUMERIC(3)
	    , @cod_periodo NUMERIC(2) 		
		, @id_linea INT 
		, @total INT 
		, @id_linea_pagos  INT 
		, @total_pagos INT		

	CREATE TABLE #tmp_periodo 
	(
      FILA INT IDENTITY(1,1) PRIMARY KEY CLUSTERED	
	, cod_periodo NUMERIC(2)
	)			


	CREATE TABLE #tmp_pagos
	(
      FILA INT IDENTITY(1,1) PRIMARY KEY CLUSTERED	
	, cod_ppago NUMERIC(3)
	)		

	INSERT INTO #tmp_periodo 
		 SELECT tp.cod_periodo_fact 
		   FROM tperiodo_facturacion tp 
		   
	INSERT INTO #tmp_pagos 
		 SELECT tp.cod_ppago 
		   FROM tppago tp 

		 SELECT @total = Count(1) 
		   FROM #tmp_periodo 
		   
		 SELECT @total_pagos = Count(1) 
		   FROM #tmp_pagos 		   
		   
	     SET @id_linea_pagos = 1    
	     
	WHILE @id_linea_pagos <= @total_pagos
			BEGIN 
				
				SELECT @cod_ppago = cod_ppago
				  FROM #tmp_pagos
				 WHERE FILA = @id_linea_pagos
				 
					print CONCAT(@cod_ppago, ' pago')
					
						     SET @id_linea = 1 
			   				WHILE @id_linea <= @total
								BEGIN
									
									SELECT @cod_periodo = cod_periodo   
									  FROM #tmp_periodo
									 WHERE FILA = @id_linea								 
									 	
									IF NOT EXISTS (SELECT 1 FROM tppago_vida WHERE cod_ppago = @cod_ppago AND cod_periodo = @cod_periodo)
										BEGIN 

											INSERT INTO dbo.tppago_vida
												(
												cod_ramo
												, cod_periodo
												, cod_ppago
												, cod_usuario
												, fec_modifica
												, usuario_creacion
												, fec_creacion
												, usuario_modificacion
												, fec_modificacion
												, sn_activo
												)

											SELECT cod_ramo  
											      , @cod_periodo 
											      ,@cod_ppago
											      , 'DEMO'
											      ,GETDATE()
											      ,'DEMO'
											      ,GETDATE()
											      ,'DEMO'
											      ,GETDATE()
											      ,-1
											      
											 FROM tramo 
											WHERE sn_ramo_comercial = -1

											
											print CONCAT(@cod_ppago, ' pagooo ',@cod_periodo, ' @cod_periodo')
										END 									 	
									 
									 
									 SET @id_linea = @id_linea + 1
				 
								END					
					
				SET @id_linea_pagos = @id_linea_pagos + 1
			END 
			
	    DROP TABLE #tmp_pagos
	    DROP TABLE #tmp_periodo 
	     

COMMIT  TRAN 


GO 

BEGIN TRAN 

	DECLARE @cod_producto INT 
	    , @cod_ramo NUMERIC(3) 	 
	    , @cod_ramo_com NUMERIC(3) 	    	
		, @id_linea_productos  INT 
		, @total_productos INT	
		
DELETE FROM dbo.tproducto_suc_asoc
DELETE FROM dbo.tprod_usuario

	CREATE TABLE #productos_activos
	(
      FILA INT IDENTITY(1,1) PRIMARY KEY CLUSTERED	
	, cod_producto INT 
	, cod_ramo NUMERIC(3)
	)		
		   
	INSERT INTO #productos_activos 
		 SELECT tp.cod_producto
		      , tp.cod_ramo 
		   FROM tiso_producto tp
		  WHERE sn_producto_habilitado = -1  
		   
		 SELECT @total_productos = Count(1) 
		   FROM #productos_activos 		   
		   
	     SET @id_linea_productos = 1    
	     
	WHILE @id_linea_productos <= @total_productos
			BEGIN 
				
				SELECT @cod_producto = cod_producto
				       , @cod_ramo = cod_ramo 
				  FROM #productos_activos
				 WHERE FILA = @id_linea_productos
				 
				 
				 SELECT @cod_ramo_com = cod_ramo 
				   FROM tramo_asoc 
				  WHERE cod_ramo_asoc = @cod_ramo
				 
				 
				 
						INSERT INTO tproducto_suc_asoc (
											cod_producto
											,cod_suc
											,cod_ramo
											,cod_subramo
											)
								SELECT @cod_producto cod_producto 
								      , cod_suc 
								      , @cod_ramo  
								      , 1  
								  FROM tsuc   

				 
				 		INSERT INTO dbo.tprod_usuario (id_usuario, cod_producto, cod_tipo_agente, cod_agente, cod_ramo, cod_ramo_tec)
				 		  SELECT tui.id_usuario
					  		, @cod_producto cod_producto
					  		,0
					  		,0
					  		,@cod_ramo_com cod_ramo_comercial
					  		,@cod_ramo cod_ramo_tecnico 
					    FROM tusuario_id tui
					    	INNER JOIN tusuario tu ON tu.cod_usuario = tui.cod_usuario 
					    WHERE tu.sn_activo = -1
					     AND tu.txt_nombre = 'DEMO'				 
				 
					print CONCAT(@cod_producto, ' Producto')
					
			
				SET @id_linea_productos = @id_linea_productos + 1
			END 
			
	    DROP TABLE #productos_activos
     

COMMIT  TRAN 


UPDATE dbo.tvarias_cta_cble
SET cod_cta_cb = '2071999906' --'2706091070000000'
WHERE id_orden = 1
GO

UPDATE dbo.tvarias_cta_cble
SET cod_cta_cb = '2071999901'--'2706091080000000'
WHERE id_orden = 2
GO
UPDATE dbo.tvarias_cta_cble
SET cod_cta_cb = '2061TA01'
WHERE id_orden = 4
GO

UPDATE dbo.tvarias_cta_cble
SET cod_cta_cb = '2071999904'
WHERE id_orden = 17
GO

UPDATE dbo.tvarias_cta_cble
SET cod_cta_cb = '5091010101'
WHERE id_orden = 22
GO

update tvarias_ult_nro 
set txt_nom_tabla='stro_autorizacion_factura'
where txt_nom_tabla='tsolicitud_aut_nro_factura'

/*

Pendiente de actualizar  consultar 

"emi_spc_imp_const_au_masivo
emi_spc_print_carnet_ind_au
sp_certifiacado_fianzas
sp_pp_anexo_resumen
sp_pp_anexos_au -- Existe (renombrar) y realizar el update en la tdot a estos sp
sp_pp_atlantida -- Existe (renombrar) y realizar el update en la tdot a estos sp
sp_pp_atlantida_cotiz
sp_pp_atlantida_item -- Existe (renombrar) y realizar el update en la tdot a estos sp
sp_pp_atlantida_item_cotiz
sp_pp_aviso_cobro -- Existe (renombrar) y realizar el update en la tdot a estos sp
sp_pp_caratula_reclamos_au
sp_pp_carta
sp_pp_certificados
sp_pp_certificados_ag
sp_pp_certificados_au
sp_pp_certificados_div
sp_pp_Cond_TodoRiesgo
sp_pp_deduc_au
sp_pp_deduc_div_au
sp_pp_endo_benef
sp_pp_nota_remision
sp_pp_print_carnet -- Existe (renombrar) y realizar el update en la tdot a estos sp
sp_pp_print_carnet_ap
sp_pp_print_carnet_ap1
sp_pp_print_carnet_ap2
sp_pp_print_carnet_au -- Existe (renombrar) y realizar el update en la tdot a estos sp

*/

--delete from tproceso_sise_x_usuario

-- Crear una vez
--CREATE NONCLUSTERED INDEX IX_tproceso_sise_x_usuario ON tproceso_sise_x_usuario (llave)


--Borro Tabla Temporal 
drop table wftmp_tprocesosise
Go 

--Creo Tabla para recorrer 
	   select  id_pv into wftmp_tprocesosise  From pv_header  
	   WHERE COD_RAMO IN                                                             --125
         (SELECT COD_RAMO FROM TRAMO WHERE cod_ttipo_ramo = 3)
GO

--Ejecutar Scripts llena Tproceso_sise_x_usuario
DECLARE @id INT;
DECLARE c_Users CURSOR FAST_FORWARD
FOR
 
        SELECT id_pv FROM wftmp_tprocesosise WITH (NOLOCK)
	
               
   
OPEN c_Users;
FETCH NEXT FROM c_Users INTO @id;
WHILE ( @@FETCH_STATUS = 0 )
        BEGIN
                EXEC SP_wfsave_process_current 125,0,@id

                FETCH NEXT FROM c_Users INTO @id;
        END;

CLOSE c_Users;
DEALLOCATE c_Users;

-----------------------------------------------------------------
-----------------------------------------------------------------
GO

--Borro Tabla Temporal 
drop table wftmp_tprocesosise
Go 

--Creo Tabla para recorrer 
	   select  id_pv into wftmp_tprocesosise  From pv_header  
 WHERE COD_RAMO IN
       (SELECT COD_RAMO FROM TRAMO WHERE cod_ttipo_ramo = 10)         --128
GO

--Ejecutar Scripts llena Tproceso_sise_x_usuario
DECLARE @id INT;
DECLARE c_Users CURSOR FAST_FORWARD
FOR
 
        SELECT id_pv FROM wftmp_tprocesosise WITH (NOLOCK)
	 
OPEN c_Users;
FETCH NEXT FROM c_Users INTO @id;
WHILE ( @@FETCH_STATUS = 0 )
        BEGIN
                EXEC SP_wfsave_process_current 128,0,@id

                FETCH NEXT FROM c_Users INTO @id;
        END;

CLOSE c_Users;
DEALLOCATE c_Users;

GO

---------------------------------------------------------------------------------
---------------------------------------------------------------------------------

--Borro Tabla Temporal 
drop table wftmp_tprocesosise
Go 

--Creo Tabla para recorrer 
select  id_stro into wftmp_tprocesosise  From stro_header  
 WHERE COD_RAMO IN
       (SELECT COD_RAMO FROM TRAMO WHERE cod_ttipo_ramo = 10)   --- 135

--Ejecutar Scripts llena Tproceso_sise_x_usuario
DECLARE @id INT;
DECLARE c_Users CURSOR FAST_FORWARD
FOR
 
        SELECT id_stro FROM wftmp_tprocesosise WITH (NOLOCK)
	 
OPEN c_Users;
FETCH NEXT FROM c_Users INTO @id;
WHILE ( @@FETCH_STATUS = 0 )
        BEGIN
                EXEC SP_wfsave_process_current 135,0,@id

                FETCH NEXT FROM c_Users INTO @id;
        END;

CLOSE c_Users;
DEALLOCATE c_Users;

GO

------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------
exec SP_wfsave_process_current 39 ,0,168674
go
exec SP_wfsave_process_current 39 ,0,381546
go
exec SP_wfsave_process_current 39 ,0,641937
go
exec SP_wfsave_process_current 39 ,0,727325
go
exec SP_wfsave_process_current 39 ,0,727337
	

	   

GO

--Comprobaciones LLENADO CORRECTAMENTE 

select COUNT (*)  id_stro  From stro_header  
 WHERE COD_RAMO IN
       (SELECT COD_RAMO FROM TRAMO WHERE cod_ttipo_ramo = 10)
	   (select Count (*) llave from tproceso_sise_x_usuario With (nolocK) where cod_proceso =135 )   --135

GO
	   select COUNT (*) id_pv  From pv_header  
 WHERE COD_RAMO IN                                                             --125
         (SELECT COD_RAMO FROM TRAMO WHERE cod_ttipo_ramo = 3)
		(select Count (*) llave from tproceso_sise_x_usuario With (nolocK) where cod_proceso =125 ) 
GO


	   select COUNT_BIG(*) id_pv  From pv_header  With (nolocK)
 WHERE COD_RAMO IN
       (SELECT COD_RAMO FROM TRAMO WHERE cod_ttipo_ramo = 10)   
	   (select Count (*) llave from tproceso_sise_x_usuario With (nolocK) where cod_proceso =128 )   --128
GO


/*
LLENAR TPROCESO_SISE_X_USUARIO CON RAMO 32
*/
    DELETE tproceso_sise_x_usuario WHERE llave IN (SELECT convert(VARCHAR,id_pv_cero) FROM pv_header WHERE cod_ramo = 32)
    
    DECLARE @cod AS INT
	DECLARE @fecha AS DATETIME

	SELECT @cod = isnull(max(codigo) + 1, 1)
	FROM tproceso_sise_x_usuario;
	
	SET @fecha = GETDATE();

	INSERT INTO tproceso_sise_x_usuario
	SELECT  @cod + (ROW_NUMBER() OVER(ORDER BY id_pv ASC)),
			125,
			convert(VARCHAR,ph.id_pv_cero),
			0,
			1034,
			@fecha
		FROM pv_header ph
		WHERE ph.id_pv = ph.id_pv_cero
		  AND cod_ramo = 32 
		  
	
	SELECT @cod = isnull(max(codigo) + 1, 1)
	FROM tproceso_sise_x_usuario;
	  
	INSERT INTO tproceso_sise_x_usuario
	SELECT  @cod + (ROW_NUMBER() OVER(ORDER BY id_pv ASC)),
			128,
			convert(VARCHAR,ph.id_pv_cero),
			1,
			1034,
			@fecha
		FROM pv_header ph
		WHERE ph.id_pv = ph.id_pv_cero
		  AND cod_ramo = 32 
		 
	
	GO
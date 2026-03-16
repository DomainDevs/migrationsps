use sise_atlantida_hn_parametros
--insert into sise_atlantida_hn_parametros..prm_catalogo_errores select * from SISEATLTEST ..prm_catalogo_errores GO
--insert into sise_atlantida_hn_parametros..prm_columna_definicion select * from SISEATLTEST ..prm_columna_definicion GO
--insert into sise_atlantida_hn_parametros..prm_comando_sql select id,comando,tipo_comando,activo,usr_creacion,fecha_creacion,usr_modificacion,fecha_modificacion,usr_anulacion,fecha_anulacion,nombre,-1 from SISEATLTEST ..prm_comando_sql GO
--insert into sise_atlantida_hn_parametros..prm_comportamiento select * from SISEATLTEST ..prm_comportamiento GO
--insert into sise_atlantida_hn_parametros..prm_datos_varios select * from SISEATLTEST ..prm_datos_varios GO

--insert into sise_atlantida_hn_parametros..prm_definicion_componente select id, cmd_select,cmd_insert,cmd_update,cmd_delete,tipo_componente,id_padre,title,width,editable,height,url,editUrl,delUrl,activo,usr_creacion,fecha_creacion,usr_modificacion,fecha_modificacion,'SISTRAN',GETDATE(),0,0 from SISEATLTEST ..prm_definicion_componente GO
--insert into sise_atlantida_hn_parametros..prm_definicion_opcion select * from SISEATLTEST ..prm_definicion_opcion GO
--insert into sise_atlantida_hn_parametros..prm_formatoptions select * from SISEATLTEST ..prm_formatoptions GO
--insert into sise_atlantida_hn_parametros..prm_options select * from SISEATLTEST ..prm_options GO
--insert into sise_atlantida_hn_parametros..prm_tipo_accion select * from SISEATLTEST ..prm_tipo_accion GO
--insert into sise_atlantida_hn_parametros..prm_tipo_columna select * from SISEATLTEST ..prm_tipo_columna GO
--insert into sise_atlantida_hn_parametros..prm_tipo_comando_sql select * from SISEATLTEST ..prm_tipo_comando_sql GO
--insert into sise_atlantida_hn_parametros..prm_tipo_dato select * from SISEATLTEST ..prm_tipo_dato GO


--insert into sise_atlantida_hn_parametros..SCOECATA_xml select * from SISEATLTEST ..SCOECATA_xml GO
--insert into sise_atlantida_hn_parametros..seg_aplicacion_rol select * from SISEATLTEST ..seg_aplicacion_rol GO   NO existe
--insert into sise_atlantida_hn_parametros..seg_circuito_op select * from SISEATLTEST ..seg_circuito_op GO
--insert into sise_atlantida_hn_parametros..seg_columna_auditada select * from SISEATLTEST ..seg_columna_auditada GO
--insert into sise_atlantida_hn_parametros..seg_ctr_control select * from SISEATLTEST ..seg_ctr_control GO
--insert into sise_atlantida_hn_parametros..seg_cxr_control_x_rol select * from SISEATLTEST ..seg_cxr_control_x_rol GO
--insert into sise_atlantida_hn_parametros..seg_id_auditoria select id_auditoria,llave,valor from SISEATLTEST ..seg_id_auditoria GO
--insert into sise_atlantida_hn_parametros..seg_usuario_sucursal select * from SISEATLTEST ..seg_usuario_sucursal GO
insert into sise_atlantida_hn_parametros..seg_vis_vista select * from SISEATLTEST ..seg_vis_vista GO
insert into sise_atlantida_hn_parametros..t_criterios_conciliacion select * from SISEATLTEST ..t_criterios_conciliacion GO
--insert into sise_atlantida_hn_parametros..tabona select * from SISEATLTEST ..tabona GO    
--insert into sise_atlantida_hn_parametros..tacciones_fact select * from SISEATLTEST ..tacciones_fact GO
insert into sise_atlantida_hn_parametros..tacred_agente select * from SISEATLTEST ..tacred_agente GO
--insert into sise_atlantida_hn_parametros..tactividades_sise select * from SISEATLTEST ..tactividades_sise GO  nO existe
insert into sise_atlantida_hn_parametros..tanalisis_codigo select * from SISEATLTEST ..tanalisis_codigo GO
insert into sise_atlantida_hn_parametros..tanalisis_concepto select * from SISEATLTEST ..tanalisis_concepto GO
insert into sise_atlantida_hn_parametros..tanalisis_concepto_x_codigo select * from SISEATLTEST ..tanalisis_concepto_x_codigo GO
insert into sise_atlantida_hn_parametros..tanalisis_concepto_columnas select * from SISEATLTEST ..tanalisis_concepto_columnas GO
--insert into sise_atlantida_hn_parametros..tanexo select cod_ramo,cod_texto,cod_tipo_anexo,txt_titulo,txt_anexo,txt_titulo_abrev,txt_filesystem_name,fec_vigencia_desde,sn_grupo_anexo,cod_ramo_tec,sn_mandatory,-1from SISEATLTEST ..tanexo GO              
insert into sise_atlantida_hn_parametros..tanios_renta select * from SISEATLTEST ..tanios_renta GO    
insert into sise_atlantida_hn_parametros..tareas select * from SISEATLTEST ..tareas GO
insert into sise_atlantida_hn_parametros..tasiento select * from SISEATLTEST ..tasiento GO
insert into sise_atlantida_hn_parametros..tasignacion_abogado_ramo select * from SISEATLTEST ..tasignacion_abogado_ramo GO   
--insert into sise_atlantida_hn_parametros..tau_amparo select * from SISEATLTEST ..tau_amparo GO
--insert into sise_atlantida_hn_parametros..tau_cober_amp select * from SISEATLTEST ..tau_cober_amp GO
--insert into sise_atlantida_hn_parametros..tau_coberturas select * from SISEATLTEST ..tau_coberturas GO
insert into sise_atlantida_hn_parametros..tau_concep_puntajes select * from SISEATLTEST ..tau_concep_puntajes GO
insert into sise_atlantida_hn_parametros..tau_marca_localizador select * from SISEATLTEST ..tau_marca_localizador GO
insert into sise_atlantida_hn_parametros..tau_materias_trans select * from SISEATLTEST ..tau_materias_trans GO
--insert into sise_atlantida_hn_parametros..tautoriz_movimiento select * from SISEATLTEST ..tautoriz_movimiento GO
insert into sise_atlantida_hn_parametros..tbanco select * from SISEATLTEST ..tbanco GO
insert into sise_atlantida_hn_parametros..ttipo_dir select cod_tipo_dir,txt_desc,num_direc,-1 from SISEATLTEST ..ttipo_dir GO
insert into sise_atlantida_hn_parametros..ttipo_telef select cod_tipo_telef,txt_desc,-1,-1,-1 from SISEATLTEST ..ttipo_telef GO      
insert into sise_atlantida_hn_parametros..tsuc select cod_suc,txt_nom_suc,cod_tipo_dir,txt_direccion,nro_cod_postal,cod_zona_dir,cod_colonia,cod_municipio,cod_dpto,cod_pais,cod_tipo_telef,
txt_telefono,cod_tipo_iva,nro_nit,nro_pol_desde,nro_pol_hasta,aaaa_endoso,nro_endoso_desde,nro_endoso_hasta,pje_igss,sn_regional,cod_suc_reg,
id_bco_default,fec_cierre_diario,sn_linea,dias_desvio,sn_caja,sn_sucursal_debito,cod_calle1,txt_desc1,nro_apto,cod_ciudad,nro_nro1,sn_hub,txt_abrev,0,0
 from SISEATLTEST ..tsuc GO
insert into sise_atlantida_hn_parametros..tbanco_egreso select * from SISEATLTEST ..tbanco_egreso GO    
insert into sise_atlantida_hn_parametros..tbusqueda select * from SISEATLTEST ..tbusqueda GO
--insert into sise_atlantida_hn_parametros..tcaja select * from SISEATLTEST ..tcaja GO
insert into sise_atlantida_hn_parametros..tcalculo_fecha_mov select * from SISEATLTEST ..tcalculo_fecha_mov GO
insert into sise_atlantida_hn_parametros..tcalidad_aseg select * from SISEATLTEST ..tcalidad_aseg GO
insert into sise_atlantida_hn_parametros..tcalif_cartera select * from SISEATLTEST ..tcalif_cartera GO
insert into sise_atlantida_hn_parametros..tcalle select * from SISEATLTEST ..tcalle GO
--insert into sise_atlantida_hn_parametros..tmoneda select cod_moneda,txt_desc_redu,txt_desc,imp_dif_max,cnt_decimales,cnt_decimales_cambio,pje_desvio_cambio_ingreso,
--pje_desvio_cambio_aplicacion,cnt_decimales_emi,cnt_decimales_suma_aseg,cnt_decimales_prima,cnt_decimales_gastos,cnt_decimales_impuestos,cnt_decimales_iva,
--cnt_decimales_comis,0
--from SISEATLTEST ..tmoneda GO
insert into sise_atlantida_hn_parametros..tcambio select cod_moneda,fecha,imp_cambio,imp_cambio_comprador from SISEATLTEST ..tcambio GO
insert into sise_atlantida_hn_parametros..tcambio_mes select * from SISEATLTEST ..tcambio_mes GO
--insert into sise_atlantida_hn_parametros..tcarroceria select * from SISEATLTEST ..tcarroceria GO
insert into sise_atlantida_hn_parametros..tcategoria select * from SISEATLTEST ..tcategoria GO
insert into sise_atlantida_hn_parametros..tcategoria_det select * from SISEATLTEST ..tcategoria_det GO
insert into sise_atlantida_hn_parametros..tcategorias_riesgos select * from SISEATLTEST ..tcategorias_riesgos GO
insert into sise_atlantida_hn_parametros..tcausa_cober_au_stro select * from SISEATLTEST ..tcausa_cober_au_stro GO
insert into sise_atlantida_hn_parametros..tcausa_stro select cod_ramo,cod_causa,txt_desc,sn_datos_conductor,sn_causa_robo,cod_fasecolda,cod_causa_cnbs,cod_motivos_cnbs,-1 from SISEATLTEST ..tcausa_stro GO 
insert into sise_atlantida_hn_parametros..tcheque_estado select * from SISEATLTEST ..tcheque_estado GO
insert into sise_atlantida_hn_parametros..tcheque_motivo_rech select * from SISEATLTEST ..tcheque_motivo_rech GO
insert into sise_atlantida_hn_parametros..Tciclo_siembra select * from SISEATLTEST ..Tciclo_siembra GO
insert into sise_atlantida_hn_parametros..tciiu select cod_ciiu,txt_descr,sn_titulo,0 from SISEATLTEST ..tciiu GO
insert into sise_atlantida_hn_parametros..tciudad select * from SISEATLTEST ..tciudad GO
insert into sise_atlantida_hn_parametros..tclase_pago select * from SISEATLTEST ..tclase_pago GO
insert into sise_atlantida_hn_parametros..tclase_movimiento_estim select * from SISEATLTEST ..tclase_movimiento_estim GO
insert into sise_atlantida_hn_parametros..tcoas_pact select * from SISEATLTEST ..tcoas_pact GO
insert into sise_atlantida_hn_parametros..tcob_formato select cod_formato,cod_tipo_formato,txt_desc,0 from SISEATLTEST ..tcob_formato GO
insert into sise_atlantida_hn_parametros..tcob_formato_det select cod_formato,0 as cod_tipo_formato,ind_orden,cod_clave,txt_desc,nro_col_excel,nro_fila_excel,sn_obligatorio,0,0,-1 from SISEATLTEST ..tcob_formato_det GO --Pendiente
insert into sise_atlantida_hn_parametros..tcod_construccion select * from SISEATLTEST ..tcod_construccion GO
--insert into sise_atlantida_hn_parametros..tcod_estim select cod_estim,txt_desc,-1 from SISEATLTEST ..tcod_estim GO   
--insert into sise_atlantida_hn_parametros..tcod_sisemi select * from SISEATLTEST ..tcod_sisemi GO      
--insert into sise_atlantida_hn_parametros..tcod_sistema select * from SISEATLTEST ..tcod_sistema GO
insert into sise_atlantida_hn_parametros..tcod_unif_au select * from SISEATLTEST ..tcod_unif_au GO
insert into sise_atlantida_hn_parametros..tcol_habilitadas select * from SISEATLTEST ..tcol_habilitadas GO
insert into sise_atlantida_hn_parametros..tcol_lineas select cod_tipo_asoc,tabla,columna,orden,-1 from SISEATLTEST ..tcol_lineas GO
insert into sise_atlantida_hn_parametros..tdpto select cod_pais,cod_dpto,txt_desc,txt_desc_reduc,cod_dpto_cnbs,cod_region_cnbs from SISEATLTEST ..tdpto GO
insert into sise_atlantida_hn_parametros..tmunicipio select cod_pais,cod_dpto,cod_municipio,txt_desc,cod_divipola,cod_postal,cod_zona_sismica,cod_zona,cod_municipio_cnbs from SISEATLTEST ..tmunicipio a where EXISTS (
    select *
    from tdpto m
    where a.cod_pais = m.cod_pais and a.cod_dpto=m.cod_dpto and a.cod_dpto=m.cod_dpto) 
GO 
insert into sise_atlantida_hn_parametros..tcolonia select cod_pais,cod_dpto,cod_municipio,cod_ciudad,cod_colonia,txt_desc,cod_postal,conf_Ubic,0 from SISEATLTEST ..tcolonia GO 
insert into sise_atlantida_hn_parametros..tcolor_au select * from SISEATLTEST ..tcolor_au GO            
insert into sise_atlantida_hn_parametros..tcomisiones_det select * from SISEATLTEST ..tcomisiones_det GO
insert into sise_atlantida_hn_parametros..tcomisiones_header select * from SISEATLTEST ..tcomisiones_header GO
insert into sise_atlantida_hn_parametros..tcomp_cumulo select * from SISEATLTEST ..tcomp_cumulo GO
insert into sise_atlantida_hn_parametros..tcomp_cumulo_stro select * from SISEATLTEST ..tcomp_cumulo_stro GO
--insert into sise_atlantida_hn_parametros..tconcepto_emi select cod_concepto,txt_dec,cod_tipo_concepto,0,0,0,0,0,0,0,0 from SISEATLTEST ..tconcepto_emi GO   
insert into sise_atlantida_hn_parametros..tconcepto_reas select * from SISEATLTEST ..tconcepto_reas GO
insert into sise_atlantida_hn_parametros..tconceptos_anulacion select * from SISEATLTEST ..tconceptos_anulacion GO
insert into sise_atlantida_hn_parametros..tconceptos_cierres select cod_modulo,cod_concepto,txt_descripcion from SISEATLTEST ..tconceptos_cierres GO
insert into sise_atlantida_hn_parametros..tconceptos_ingreso select cod_concepto_ing,desc_concepto_ing,-1 from SISEATLTEST ..tconceptos_ingreso GO
insert into sise_atlantida_hn_parametros..tcondicion_impuesto select * from SISEATLTEST ..tcondicion_impuesto GO   
insert into sise_atlantida_hn_parametros..tcondicion_vida select * from SISEATLTEST ..tcondicion_vida GO      --
insert into sise_atlantida_hn_parametros..tconducto select * from SISEATLTEST ..tconducto GO  
insert into sise_atlantida_hn_parametros..tcontrol select * from SISEATLTEST ..tcontrol GO
insert into sise_atlantida_hn_parametros..tcorto_plazo select * from SISEATLTEST ..tcorto_plazo GO
insert into sise_atlantida_hn_parametros..tcorto_plazo_val select * from SISEATLTEST ..tcorto_plazo_val GO
insert into sise_atlantida_hn_parametros..tcpto_demanda select * from SISEATLTEST ..tcpto_demanda GO
insert into sise_atlantida_hn_parametros..tcpto_pago_egreso_suc select cod_cpto,cod_suc,txt_desc,cod_cta_cble,cod_clase_pago,sn_prestador,sn_agente,sn_fondofijo,
sn_reclamo,aplica_a,sn_descuento,cod_cpto_retefuente,sn_activo,0,0,0
from SISEATLTEST ..tcpto_pago_egreso_suc GO
insert into sise_atlantida_hn_parametros..tcpto_pago_ctacte_suc select cod_cpto,cod_suc,cod_cpto_egreso,txt_desc,
sn_rsr,sn_importe_base,sn_cpto_interno,sn_agente,sn_asegurado,sn_coaseguro,sn_reaseguro,sn_pres,0,0,0
from SISEATLTEST ..tcpto_pago_ctacte_suc GO
insert into sise_atlantida_hn_parametros..tcpto_recobro select * from SISEATLTEST ..tcpto_recobro GO
--insert into sise_atlantida_hn_parametros..tcta_cb_nivel select * from SISEATLTEST ..tcta_cb_nivel GO
insert into sise_atlantida_hn_parametros..tcuadro_res select * from SISEATLTEST ..tcuadro_res GO
insert into sise_atlantida_hn_parametros..tsub_cuadro_res select distinct * from SISEATLTEST ..tsub_cuadro_res GO
insert into sise_atlantida_hn_parametros..tcta_cb select 
cod_cta_cb,txt_denomin,sn_nomenclatura_oficial,sn_input_contab,sn_input_caja,cod_moneda,cod_analisis,cod_cuadro_res,cod_sub_cuadro_res,
cod_grupo_londres,sn_ajuste_inflacion,cod_cta_cb_inflacion,sn_revaluo,cod_cta_cb_revaluo,sn_intersuc,cod_suc,cod_tipo_mov_intersuc,cod_grupo_contaduria,
cod_cta_cb_inflacion_neg,cod_cta_cb_revaluo_neg,sn_req_ccosto,cnbs,sn_reporte_flujo_efectivo,sn_reporte_estado_patrimonio,0 as id_cta_cb,0 as id_padre_cta_cb
--into tmp_b
from SISEATLTEST ..tcta_cb where right(rtrim(cod_cta_cb),2)  <>'_1'
GO

insert into sise_atlantida_hn_parametros..ttipo_ramo select cod_ttipo_ramo,txt_desc,cod_sisemi,prioridad,0 from SISEATLTEST ..ttipo_ramo GO 

insert into sise_atlantida_hn_parametros..tramo select cod_ramo,txt_desc_abrev,txt_desc_redu,txt_desc,sn_iva,pje_bomberos,cod_ttipo_ramo,pje_rrc,ult_nro_poliza,
ult_nro_stro,sn_det_cta_cte,cod_grupo,cod_ramo_super,cod_ramo_fasecolda,cta_primas_dep,auxiliar_cble,cod_perfil,cod_ramo_cumulo_reas,cod_tipo_ejer_reas,
pje_recargo_gral,auxiliar_cble_ge,auxiliar_cble_com,auxiliar_cble_stro,aux_cble_int_ctatec_reas,aux_cble_pma_reas_ced,aux_cble_pma_reas_ced,aux_cble_rva_tec,
auxiliar_cble_recob_salv,aux_cble_reas_tom,aux_cble_com_reas_tom,aux_cble_dev_reas_tom,txt_departamento,cod_grupo_ramo,sn_ramo_comercial,auxiliar_emi_pxc,
auxiliar_emi_dev,auxiliar_emi_com,auxiliar_emi_ing,auxiliar_emi_der,auxiliar_rrc,auxiliar_sin,cod_lob,pje_rprev,sn_vt,sn_vu,sn_rv,-1,0,-1,-1,0
from SISEATLTEST ..tramo
GO

insert into sise_atlantida_hn_parametros..tsubramo select * from SISEATLTEST..tsubramo GO

insert into sise_atlantida_hn_parametros..tcta_cb_rsr select  cod_cta_cb, cod_ramo, cod_subramo from SISEATLTEST..tcta_cb_rsr a where EXISTS (
    select *
    from tcta_cb m
    where a.cod_cta_cb = m.cod_cta_cb)

insert into sise_atlantida_hn_parametros..tctrol_ch select * from SISEATLTEST ..tctrol_ch GO
--insert into sise_atlantida_hn_parametros..tctrol_factura select cod_suc,cod_comprobante,cod_serie,nro_resolucion,fec_resolucion,nro_fact_desde,nro_fact_hasta,ult_nro_fact,sn_activo,sn_pendiente,cod_moneda,0 from SISEATLTEST ..tctrol_factura GO
insert into sise_atlantida_hn_parametros..tctrol_transferencia select * from SISEATLTEST ..tctrol_transferencia GO
insert into sise_atlantida_hn_parametros..tdeducible_aplica select cod_deduc_aplica,txt_desc,0 from SISEATLTEST ..tdeducible_aplica GO
insert into sise_atlantida_hn_parametros..tdeducible select * from SISEATLTEST ..tdeducible GO
--insert into sise_atlantida_hn_parametros..tdefault select  txt_tabla,nro_default,'' from SISEATLTEST ..tdefault  GO
insert into sise_atlantida_hn_parametros..tdeporte select * from SISEATLTEST ..tdeporte GO
insert into sise_atlantida_hn_parametros..tdespachos select * from SISEATLTEST ..tdespachos GO
insert into sise_atlantida_hn_parametros..tdestino select * from SISEATLTEST ..tdestino GO
--insert into sise_atlantida_hn_parametros..tdestino_veh select * from SISEATLTEST ..tdestino_veh GO
--insert into sise_atlantida_hn_parametros..tdiagnostico_gm select * from SISEATLTEST ..tdiagnostico_gm GO
insert into sise_atlantida_hn_parametros..tdiagrama_jua select * from SISEATLTEST ..tdiagrama_jua GO
insert into sise_atlantida_hn_parametros..tdias_renta select * from SISEATLTEST ..tdias_renta GO
insert into sise_atlantida_hn_parametros..tdoc_recibida_stro select * from SISEATLTEST ..tdoc_recibida_stro GO
insert into sise_atlantida_hn_parametros..tdocumentos select * from SISEATLTEST ..tdocumentos GO
--insert into sise_atlantida_hn_parametros..tdot select distinct  id_dot,nro_nivel,txt_nom_dot,txt_nom_sp,txt_ubicacion,cod_tipo_dot,0,0,0,0,0 from SISEATLTEST ..tdot GO                            ---P
--insert into sise_atlantida_hn_parametros..tdot_cod_times select * from SISEATLTEST ..tdot_cod_times GO
--insert into sise_atlantida_hn_parametros..tdot_jobs select cod_source, cod_ramo,cod_grupo_endo,cod_tipo_poliza,nro_seq,id_dot,id_job,cod_flota,cod_section,cod_times,0,0,0,0,cod_ttipo_dot,
--0,0
--from SISEATLTEST ..tdot_jobs GO
--insert into sise_atlantida_hn_parametros..tdot_templates select * from SISEATLTEST ..tdot_templates GO     ---P
insert into sise_atlantida_hn_parametros..te_acciones select * from SISEATLTEST ..te_acciones GO
insert into sise_atlantida_hn_parametros..tISO_source select cod_source,txt_desc,null  from SISEATLTEST ..tISO_source GO     

insert into sise_atlantida_hn_parametros..te_conceptos_afectados select cod_concepto_afectado,txt_desc,cod_source,txt_prop_sise,sn_otro_concepto,sn_tabla,txt_tabla,txt_campo_tabla,sn_actualiza_campo,-1,NUll,NULL,nULL,nULL
from SISEATLTEST ..te_conceptos_afectados GO
insert into sise_atlantida_hn_parametros..te_tipo_preguntas select * from SISEATLTEST ..te_tipo_preguntas GO

insert into sise_atlantida_hn_parametros..te_pregunta select * from SISEATLTEST ..te_pregunta GO

insert into sise_atlantida_hn_parametros..te_tipo_afectaciones select cod_tipo_afectacion,txt_desc,sn_comparar,-1,0,0,0,0,0,0 from SISEATLTEST ..te_tipo_afectaciones GO


insert into sise_atlantida_hn_parametros..temi_condicion select * from SISEATLTEST ..temi_condicion GO
--insert into sise_atlantida_hn_parametros..temma_sise select * from SISEATLTEST ..temma_sise GO     --NO EXISTE 3G
--insert into sise_atlantida_hn_parametros..teq_esp select * from SISEATLTEST ..teq_esp GO--p
insert into sise_atlantida_hn_parametros..test_civil select * from SISEATLTEST ..test_civil GO
insert into sise_atlantida_hn_parametros..testado_comprobante select * from SISEATLTEST ..testado_comprobante GO
insert into sise_atlantida_hn_parametros..testado_sin select * from SISEATLTEST ..testado_sin GO
insert into sise_atlantida_hn_parametros..testado_sol select * from SISEATLTEST ..testado_sol GO
insert into sise_atlantida_hn_parametros..tevento_req select * from SISEATLTEST ..tevento_req GO
insert into sise_atlantida_hn_parametros..texclusion_anulacion select cod_exclusion,txt_desc,-1,0 from SISEATLTEST ..texclusion_anulacion GO
insert into sise_atlantida_hn_parametros..tf_formulas select * from SISEATLTEST ..tf_formulas GO
insert into sise_atlantida_hn_parametros..tf_variables select * from SISEATLTEST ..tf_variables GO
insert into sise_atlantida_hn_parametros..tforma_pago select * from SISEATLTEST ..tforma_pago GO
insert into sise_atlantida_hn_parametros..tgenero_vida select cod_genero,txt_desc,' ',cod_usuario,fec_modifica from SISEATLTEST ..tgenero_vida GO
insert into sise_atlantida_hn_parametros..tgiro_negocio select cod_ramo,cod_giro_negocio,txt_desc,txt_categoria,cod_cnsf_negocio,cod_amis,sn_residencia,0,0 from SISEATLTEST ..tgiro_negocio GO
insert into sise_atlantida_hn_parametros..tgrupo_economico select * from SISEATLTEST ..tgrupo_economico GO

insert into sise_atlantida_hn_parametros..tgrupo_endo
select cod_grupo_endo,txt_desc,sn_adicional,sn_aporte_adic_manual,sn_aporte_adic_automatico,sn_cancelacion,sn_cancelacion_aporte_adic,sn_cambio_periodicidad,
sn_declaracion,sn_devolucion,sn_nota_credit_aporte_adic,sn_poliza,sn_prima_cero,sn_prorroga,sn_refacturacion_automatica,sn_refacturacion_manual,sn_rehabilitacion,sn_renovacion_automatica,sn_renovacion_manual,sn_reserva_cero,sn_seguro_saldado,sn_seguro_prorrogado,
sn_sin_mov_prima,sn_carga_historica,sn_cancelacion_historica,sn_nota_credito,sn_historico,sn_nota_debito,sn_cancelacion_automatica,sn_excedente_prima,sn_cancelacion_endoso,sn_reduccion_vigencia,
sn_reinst_suma_manual,sn_reinst_suma_automatica,sn_devolucion_noafectada,sn_cambio_conducto,sn_premio_sin_prima,sn_rehabilitacion_automatica,sn_ajuste_vencidas,sn_cancelacion_auto_pagador,sn_cancelacion_saldo,0
from SISEATLTEST ..tgrupo_endo GO

insert into sise_atlantida_hn_parametros..tgrupo_endo_ttiporamo select * from SISEATLTEST ..tgrupo_endo_ttiporamo GO
insert into sise_atlantida_hn_parametros..tgrupo_ramo select distinct cod_grupo,cod_ramo from SISEATLTEST ..tgrupo_ramo GO
insert into sise_atlantida_hn_parametros..tgrupo_ramo_desc select distinct * from SISEATLTEST ..tgrupo_ramo_desc GO
insert into sise_atlantida_hn_parametros..tidioma select distinct * from SISEATLTEST ..tidioma GO
insert into sise_atlantida_hn_parametros..timportancia_aseg select * from SISEATLTEST ..timportancia_aseg GO
insert into sise_atlantida_hn_parametros..timpuesto select * from SISEATLTEST ..timpuesto GO
insert into sise_atlantida_hn_parametros..timpuesto_grupo select * from SISEATLTEST ..timpuesto_grupo GO
insert into sise_atlantida_hn_parametros..timpuesto_grupo_condicion select distinct * from SISEATLTEST ..timpuesto_grupo_condicion GO
insert into sise_atlantida_hn_parametros..timpuesto_grupo_cpto_suc select * from SISEATLTEST ..timpuesto_grupo_cpto_suc GO
insert into sise_atlantida_hn_parametros..timpuesto_tratamiento_suc select * from SISEATLTEST ..timpuesto_tratamiento_suc GO
insert into sise_atlantida_hn_parametros..tinstituciones_financieras select * from SISEATLTEST ..tinstituciones_financieras GO
insert into sise_atlantida_hn_parametros..tipo_movimiento_cierres select * from SISEATLTEST ..tipo_movimiento_cierres GO
insert into sise_atlantida_hn_parametros..tlatitud select * from SISEATLTEST ..tlatitud GO
--insert into sise_atlantida_hn_parametros..tlinea_ramo select * from SISEATLTEST ..tlinea_ramo GO    ---NO EXISTE 3G
insert into sise_atlantida_hn_parametros..tliquidacion_beneficio select distinct * from SISEATLTEST ..tliquidacion_beneficio GO
--insert into sise_atlantida_hn_parametros..tlogo select * from SISEATLTEST ..tlogo GO
insert into sise_atlantida_hn_parametros..tlst_rg_motivos_autoriza select * from SISEATLTEST ..tlst_rg_motivos_autoriza GO
insert into sise_atlantida_hn_parametros..tlst_rg_tipo_operaciones select * from SISEATLTEST ..tlst_rg_tipo_operaciones GO
insert into sise_atlantida_hn_parametros..tmarca select * from SISEATLTEST ..tmarca GO
insert into sise_atlantida_hn_parametros..tMARS_producing_office select * from SISEATLTEST ..tMARS_producing_office GO
insert into sise_atlantida_hn_parametros..tmcta_tec_suc_fec select * from SISEATLTEST ..tmcta_tec_suc_fec GO
insert into sise_atlantida_hn_parametros..tmedio_cobro select * from SISEATLTEST ..tmedio_cobro GO
insert into sise_atlantida_hn_parametros..tmedio_trans select * from SISEATLTEST ..tmedio_trans GO
insert into sise_atlantida_hn_parametros..tmercadeo select * from SISEATLTEST ..tmercadeo GO
insert into sise_atlantida_hn_parametros..tmercancias select * from SISEATLTEST ..tmercancias GO
insert into sise_atlantida_hn_parametros..tmes select * from SISEATLTEST ..tmes GO
insert into sise_atlantida_hn_parametros..tminor_line_ramo select * from SISEATLTEST ..tminor_line_ramo GO
insert into sise_atlantida_hn_parametros..ttipo_veh select * from SISEATLTEST ..ttipo_veh GO
insert into sise_atlantida_hn_parametros..ttransmision_au select * from SISEATLTEST ..ttransmision_au GO
insert into sise_atlantida_hn_parametros..tmodelo select * from SISEATLTEST ..tmodelo GO
insert into sise_atlantida_hn_parametros..tmodelo_ano select * from SISEATLTEST ..tmodelo_ano GO
insert into sise_atlantida_hn_parametros..tmodo_imputacion select * from SISEATLTEST ..tmodo_imputacion GO
--insert into sise_atlantida_hn_parametros..tmodulo select cod_modulo,txt_desc,aaaa_tope,mm_tope,nro_ult_asiento_tipif,aaaa_ult_cierre,mm_ult_cierre,aaaa_tope_fuera_linea,
--mm_tope_fuera_linea,dd_tope,dd_ult_cierre,dd_tope_fuera_linea,'',0
--from SISEATLTEST ..tmodulo GO

insert into sise_atlantida_hn_parametros..tmodulo_control select * from SISEATLTEST ..tmodulo_control GO
--insert into sise_atlantida_hn_parametros..tmodulo_imputacion select * from SISEATLTEST ..tmodulo_imputacion GO
--insert into sise_atlantida_hn_parametros..tmodulo_sistema select distinct cod_modulo,txt_desc,cod_mod_ppal,sn_web,0 from SISEATLTEST ..tmodulo_sistema
--insert into sise_atlantida_hn_parametros..tmodulos_sisemi select * from SISEATLTEST ..tmodulos_sisemi GO

--insert into sise_atlantida_hn_parametros..tmoneda select cod_moneda,txt_desc_redu,txt_desc,imp_dif_max,cnt_decimales,cnt_decimales_cambio,pje_desvio_cambio_ingreso,
--pje_desvio_cambio_aplicacion,cnt_decimales_emi,cnt_decimales_suma_aseg,cnt_decimales_prima,cnt_decimales_gastos,cnt_decimales_impuestos,cnt_decimales_iva,
--cnt_decimales_comis,0
--from SISEATLTEST ..tmoneda GO

--insert into sise_atlantida_hn_parametros..tmoneda_valor_suc select * from SISEATLTEST ..tmoneda_valor_suc GO   
insert into sise_atlantida_hn_parametros..tmop_cpto select * from SISEATLTEST ..tmop_cpto GO
insert into sise_atlantida_hn_parametros..tmotivo_baja select * from SISEATLTEST ..tmotivo_baja GO
insert into sise_atlantida_hn_parametros..tmotivo_egreso select cod_motivo_egreso,txt_desc_motivo,usuario_creacion,fec_creacion,usuario_modificacion,fec_modificacion,sn_activo from SISEATLTEST ..tmotivo_egreso GO
insert into sise_atlantida_hn_parametros..tmotivo_estado_sin select * from SISEATLTEST ..tmotivo_estado_sin GO
--insert into sise_atlantida_hn_parametros..tmov_bancario select * from SISEATLTEST ..tmov_bancario GO
insert into sise_atlantida_hn_parametros..tocupacion select cod_ocupacion,txt_desc,0,0,0 from SISEATLTEST ..tocupacion  GO
insert into sise_atlantida_hn_parametros..toperacion select * from SISEATLTEST ..toperacion GO
insert into sise_atlantida_hn_parametros..tparam_sie_deduc select id_parametro,txt_desc,nro_param from SISEATLTEST ..tparam_sie_deduc GO
insert into sise_atlantida_hn_parametros..tparam_vigencia select cod_ramo,cant_dias_retroactivos,cant_dias_posteriores,cant_dias_stro,cant_dias_stro_pago from SISEATLTEST ..tparam_vigencia GO
--insert into sise_atlantida_hn_parametros..tparametro select * from SISEATLTEST ..tparametro GO
insert into sise_atlantida_hn_parametros..tpermiso_menu select cod_modulo,cod_submodulo,cod_menu,cod_usuario,0 from SISEATLTEST ..tpermiso_menu GO
--insert into sise_atlantida_hn_parametros..tpermiso_modulo select * from SISEATLTEST ..tpermiso_modulo GO    -- de 3G
--insert into sise_atlantida_hn_parametros..tpermiso_submodulo select * from SISEATLTEST ..tpermiso_submodulo GO  --de 3G
insert into sise_atlantida_hn_parametros..tppago select * from SISEATLTEST ..tppago GO
insert into sise_atlantida_hn_parametros..tppago_cuota select * from SISEATLTEST ..tppago_cuota GO          
insert into sise_atlantida_hn_parametros..tppago_ramo_mon select * from SISEATLTEST ..tppago_ramo_mon GO
--insert into sise_atlantida_hn_parametros..tprinter select cod_impresora,txt_desc,sn_urge,sn_pend,sn_tarj,sn_cert,txt_detalle,txt_serverpath,txt_default_tray,0,-1,-1 from SISEATLTEST ..tprinter GO
insert into sise_atlantida_hn_parametros..tprocedimiento select cod_cpt,fec_desde,txt_desc_red,txt_desc_ext,fec_hasta,imp_valor_proc,cnt_vitalicio,sn_perdiem,cpt_code,usuario_creacion,fec_creacion,'SISTRAN',GETDATE(),-1,0,0 from SISEATLTEST ..tprocedimiento GO
insert into sise_atlantida_hn_parametros..tproceso_excel select * from SISEATLTEST ..tproceso_excel GO
insert into sise_atlantida_hn_parametros..tprocesos_interfaz select * from SISEATLTEST ..tprocesos_interfaz GO
insert into sise_atlantida_hn_parametros..tproteccion_diversos select * from SISEATLTEST ..tproteccion_diversos GO
insert into sise_atlantida_hn_parametros..tqry_area_parametros select * from SISEATLTEST ..tqry_area_parametros GO  --Pendiente
insert into sise_atlantida_hn_parametros..tqry_tipo_parametro select * from SISEATLTEST ..tqry_tipo_parametro GO
--insert into sise_atlantida_hn_parametros..tqry_titulo select * from SISEATLTEST ..tqry_titulo GO

insert into sise_atlantida_hn_parametros..tramo_cnsf select * from SISEATLTEST ..tramo_cnsf GO
insert into sise_atlantida_hn_parametros..tramo_contable select * from SISEATLTEST ..tramo_contable GO

insert into sise_atlantida_hn_parametros..tramo_impuestos select cod_ramo,pje_fosyga,pje_fdo_vial, pje_contrib_soat,pje_contrib_bomberos,
pje_contrib_vida, pje_contrib_arp, pje_iva, imp_max_contrib_bomberos,null from SISEATLTEST ..tramo_impuestos GO

insert into sise_atlantida_hn_parametros..tramo_reas select * from SISEATLTEST ..tramo_reas GO
insert into sise_atlantida_hn_parametros..tramo_suc select cod_suc,cod_ramo,ult_nro_poliza,ult_nro_solic,ult_nro_stro,ult_nro_aut_tec,ult_nro_cotiz,ult_nro_insp,ult_nro_flota from SISEATLTEST ..tramo_suc GO
insert into sise_atlantida_hn_parametros..tramo_suc_stro select cod_suc,cod_ramo,aaaa_ejercicio,ult_nro_stro from SISEATLTEST ..tramo_suc_stro GO
--insert into sise_atlantida_hn_parametros..tramo_tec_cuadre select * from SISEATLTEST ..tramo_tec_cuadre GO
insert into sise_atlantida_hn_parametros..tramo_varios select * from SISEATLTEST ..tramo_varios GO
insert into sise_atlantida_hn_parametros..trango_cresta_incendio select * from SISEATLTEST ..trango_cresta_incendio GO
insert into sise_atlantida_hn_parametros..trecargo select * from SISEATLTEST ..trecargo GO
insert into sise_atlantida_hn_parametros..tredondeo select * from SISEATLTEST ..tredondeo GO
insert into sise_atlantida_hn_parametros..tredondeo_suma_aseg select * from SISEATLTEST ..tredondeo_suma_aseg GO
insert into sise_atlantida_hn_parametros..tregion_reas select * from SISEATLTEST ..tregion_reas GO
insert into sise_atlantida_hn_parametros..treglas_anticipo_header select * from SISEATLTEST ..treglas_anticipo_header GO
insert into sise_atlantida_hn_parametros..triesgo select * from SISEATLTEST ..triesgo GO
insert into sise_atlantida_hn_parametros..triesgo_moral select * from SISEATLTEST ..triesgo_moral GO
--insert into sise_atlantida_hn_parametros..trol select cod_rol,cod_sector_sistema,txt_desc,0,0 from SISEATLTEST ..trol GO
insert into sise_atlantida_hn_parametros..tsarlaft_motivo_autoriza select * from SISEATLTEST ..tsarlaft_motivo_autoriza GO
insert into sise_atlantida_hn_parametros..tsarlaft_parametro select * from SISEATLTEST ..tsarlaft_parametro GO
insert into sise_atlantida_hn_parametros..tschedule select * from SISEATLTEST ..tschedule GO
insert into sise_atlantida_hn_parametros..tsector select * from SISEATLTEST ..tsector GO
insert into sise_atlantida_hn_parametros..tsector_suc select * from SISEATLTEST ..tsector_suc GO
insert into sise_atlantida_hn_parametros..tsitio select * from SISEATLTEST ..tsitio GO
insert into sise_atlantida_hn_parametros..tsolar_salv select * from SISEATLTEST ..tsolar_salv GO
insert into sise_atlantida_hn_parametros..tstro_actividad select * from SISEATLTEST ..tstro_actividad GO
--insert into sise_atlantida_hn_parametros..tsubmodulo select * from SISEATLTEST ..tsubmodulo GO
--insert into sise_atlantida_hn_parametros..tsubmodulo_orden select * from SISEATLTEST ..tsubmodulo_orden GO
--insert into sise_atlantida_hn_parametros..tsubmodulo_sistema select * from SISEATLTEST ..tsubmodulo_sistema GO    Propia de 3G
insert into sise_atlantida_hn_parametros..tsuc_moneda_emi select * from SISEATLTEST ..tsuc_moneda_emi GO
insert into sise_atlantida_hn_parametros..ttabla_actuarial_header select * from SISEATLTEST ..ttabla_actuarial_header GO
insert into sise_atlantida_hn_parametros..ttabla_actuarial_det select * from SISEATLTEST ..ttabla_actuarial_det GO
insert into sise_atlantida_hn_parametros..ttarifa select 
cod_ramo,cod_subramo,cod_tarifa,txt_desc,cod_deduc,cod_item_deduc_defa,cod_categ,cod_item_categ_defa,sn_principal,sn_ast,sn_rc,txt_lim_comun,
txt_lim_agreg,cod_riesgo,col_cresta,sn_pje,sn_imprime,sn_adicional,txt_alias,txt_printing_as,cod_tipo_tarifa,cod_schedule,cod_grupo_simbolo,
sn_suma_reaseguro,sn_tercero,sn_reinstalable,sn_cancelable,sn_apt,sn_cubre_muerte,sn_cubre_accidente,sn_cubre_invalidez,sn_cubre_enfermedad,
cod_tipo_reclamante,sn_cubre_hospitalizacion,cod_emma,sn_convenio_hospitales,sn_cubre_asist,sn_aplica_pje,sn_pd,sn_bi,sn_especial,sn_robo,
sn_normal,sn_flat,sn_cubre_gtos_funebres,sn_indem_diaria,sn_aplica_cresta,sn_recargo_arma_fuego,0
from SISEATLTEST ..ttarifa 
insert into sise_atlantida_hn_parametros..tiso_producto select * from SISEATLTEST ..tiso_producto GO
insert into sise_atlantida_hn_parametros..ttarifa_producto select * from SISEATLTEST ..ttarifa_producto GO
insert into sise_atlantida_hn_parametros..ttarifa_ramo_com select * from SISEATLTEST ..ttarifa_ramo_com GO
insert into sise_atlantida_hn_parametros..ttarifa_ramo_contable select * from SISEATLTEST ..ttarifa_ramo_contable a where EXISTS (
    select *
    from tramo_contable m
    where a.cod_ramo_contable = m.cod_ramo_contable )
GO 

insert into sise_atlantida_hn_parametros..ttarifa_stro select * from SISEATLTEST ..ttarifa_stro GO
--insert into sise_atlantida_hn_parametros..ttarifa_tipo_construccion_pje select * from SISEATLTEST ..ttarifa_tipo_construccion_pje GO
--insert into sise_atlantida_hn_parametros..ttarifa_tipo_veh_pje select * from SISEATLTEST ..ttarifa_tipo_veh_pje GO
insert into sise_atlantida_hn_parametros..ttarjeta_estado select * from SISEATLTEST ..ttarjeta_estado GO
insert into sise_atlantida_hn_parametros..ttexto select cod_ramo,cod_texto,txt_titulo,txt_texto,0 from SISEATLTEST ..ttexto GO
--insert into sise_atlantida_hn_parametros..ttipo_agente select cod_tipo_agente,txt_desc,sn_agente_directo,-1 from SISEATLTEST ..ttipo_agente GO
--insert into sise_atlantida_hn_parametros..ttipo_agente_auxiliar_contable select * from SISEATLTEST ..ttipo_agente_auxiliar_contable GO
insert into sise_atlantida_hn_parametros..ttipo_anexo select * from SISEATLTEST ..ttipo_anexo GO
insert into sise_atlantida_hn_parametros..ttipo_aseg select cod_tipo_aseg,txt_desc,0 from SISEATLTEST ..ttipo_aseg GO
set identity_insert sise_atlantida_hn_parametros..ttipo_asientos on 
insert into sise_atlantida_hn_parametros..ttipo_asientos (id_registro,nro_tipo,txt_desc_redu,cod_cta_cb,cod_deb_cred,txt_desc,cod_moneda,cod_analisis,cod_concepto,cod_ccosto)
select * from SISEATLTEST.. ttipo_asientos
set identity_insert sise_atlantida_hn_parametros..ttipo_asientos off
go --
insert into sise_atlantida_hn_parametros..ttipo_asistencia select * from SISEATLTEST ..ttipo_asistencia GO
insert into sise_atlantida_hn_parametros..ttipo_asoc_lineas select * from SISEATLTEST ..ttipo_asoc_lineas GO  
insert into sise_atlantida_hn_parametros..ttipo_aumento_suma_asegurada select * from SISEATLTEST ..ttipo_aumento_suma_asegurada GO
insert into sise_atlantida_hn_parametros..ttipo_benef select * from SISEATLTEST ..ttipo_benef GO
insert into sise_atlantida_hn_parametros..ttipo_busqueda select * from SISEATLTEST ..ttipo_busqueda GO
insert into sise_atlantida_hn_parametros..ttipo_calculo select * from SISEATLTEST ..ttipo_calculo GO
insert into sise_atlantida_hn_parametros..ttipo_calculo_edad select * from SISEATLTEST ..ttipo_calculo_edad GO
insert into sise_atlantida_hn_parametros..ttipo_carga_masiva select * from SISEATLTEST ..ttipo_carga_masiva GO
insert into sise_atlantida_hn_parametros..ttipo_comis_reas select * from SISEATLTEST ..ttipo_comis_reas GO
--insert into sise_atlantida_hn_parametros..ttipo_comprobante select cod_comprobante,txt_desc,sn_autoriz,sn_imputacion,-1 from SISEATLTEST ..ttipo_comprobante GO
insert into sise_atlantida_hn_parametros..ttipo_concepto_emi select * from SISEATLTEST ..ttipo_concepto_emi GO
insert into sise_atlantida_hn_parametros..ttipo_conducto select cod_tipo_conducto,txt_desc,sn_dato_tarjeta,sn_dato_bancario,sn_agregar_auto,'SISTRAN',GETDATE(),'SISTRAN',GETDATE(),-1,'SISTRAN',GETDATE(),'SISTRAN',GETDATE(),-1,0,0 from SISEATLTEST ..ttipo_conducto GO
insert into sise_atlantida_hn_parametros..ttipo_construction_local select * from SISEATLTEST ..ttipo_construction_local GO
insert into sise_atlantida_hn_parametros..ttipo_contrato select cod_tipo_contrato,txt_desc,sn_prop,sn_catastrofico,sn_habilitado,sn_facultativo,sn_permite_autorizacion,0,0,0 from SISEATLTEST ..ttipo_contrato GO
--insert into sise_atlantida_hn_parametros..ttipo_cta_bco select cod_tipo_cta_bco,txt_desc,0,0  from SISEATLTEST ..ttipo_cta_bco GO
insert into sise_atlantida_hn_parametros..ttipo_cta_transferencia select * from SISEATLTEST ..ttipo_cta_transferencia GO
insert into sise_atlantida_hn_parametros..ttipo_culpabilidad select * from SISEATLTEST ..ttipo_culpabilidad GO
insert into sise_atlantida_hn_parametros..ttipo_cumulo select cod_tipo_cumulo,txt_desc,-1 from SISEATLTEST ..ttipo_cumulo GO
insert into sise_atlantida_hn_parametros..ttipo_doc select cod_tipo_doc,txt_desc_redu,txt_desc,sn_activo,0,99,0 from SISEATLTEST ..ttipo_doc GO
--insert into sise_atlantida_hn_parametros..ttipo_ejer_reas select * from SISEATLTEST ..ttipo_ejer_reas GO
insert into sise_atlantida_hn_parametros..ttipo_empaque select * from SISEATLTEST ..ttipo_empaque GO
insert into sise_atlantida_hn_parametros..ttipo_empresa select * from SISEATLTEST ..ttipo_empresa GO
insert into sise_atlantida_hn_parametros..ttipo_endo select cod_grupo_endo,cod_tipo_endo,txt_desc,sn_rehabilita,sn_reserva_cero,sn_prima_cero,sn_refactura,sn_cambio_plan,sn_short_rate,
sn_canc_flat,sn_rehab_gap,sn_canc_prima_dep,0,0,0 from SISEATLTEST ..ttipo_endo GO
insert into sise_atlantida_hn_parametros..ttipo_endo_ramo select * from SISEATLTEST ..ttipo_endo_ramo GO
insert into sise_atlantida_hn_parametros..ttipo_err_reas select * from SISEATLTEST ..ttipo_err_reas GO
insert into sise_atlantida_hn_parametros..ttipo_estim select * from SISEATLTEST ..ttipo_estim GO
insert into sise_atlantida_hn_parametros..ttipo_facturacion_evc select * from SISEATLTEST ..ttipo_facturacion_evc GO
insert into sise_atlantida_hn_parametros..ttipo_grupo select * from SISEATLTEST ..ttipo_grupo GO
insert into sise_atlantida_hn_parametros..ttipo_insp select * from SISEATLTEST ..ttipo_insp GO
insert into sise_atlantida_hn_parametros..ttipo_iva select * from SISEATLTEST ..ttipo_iva GO
insert into sise_atlantida_hn_parametros..ttipo_mov select cod_tipo_mov,txt_desc,0,-1,-1,-1,0 from SISEATLTEST ..ttipo_mov GO
--insert into sise_atlantida_hn_parametros..ttipo_mov_aseg select * from SISEATLTEST ..ttipo_mov_aseg GO
--insert into sise_atlantida_hn_parametros..ttipo_mov_suma select * from SISEATLTEST ..ttipo_mov_suma GO
insert into sise_atlantida_hn_parametros..ttipo_negocio select * from SISEATLTEST ..ttipo_negocio GO
insert into sise_atlantida_hn_parametros..ttipo_obj_seguro select * from SISEATLTEST ..ttipo_obj_seguro GO
insert into sise_atlantida_hn_parametros..ttipo_pared select * from SISEATLTEST ..ttipo_pared GO
insert into sise_atlantida_hn_parametros..ttipo_persona select cod_tipo_persona,txt_tipo_persona,txt_tabla,'' from  SISEATLTEST ..ttipo_persona GO     --
insert into sise_atlantida_hn_parametros..ttipo_poliza select cod_ramo,cod_tipo_poliza,txt_desc,cod_sistema,sn_triesgo,sn_referida,cod_referida,sn_fec_expiracion,cod_doble_int,sn_declarativa,sn_ap_viaje,-1 from SISEATLTEST ..ttipo_poliza GO   
insert into sise_atlantida_hn_parametros..ttipo_poliza_sisemi select * from SISEATLTEST ..ttipo_poliza_sisemi GO
insert into sise_atlantida_hn_parametros..ttipo_pres select cod_tipo_pres,txt_desc,sn_salud,-1 from SISEATLTEST ..ttipo_pres GO      
insert into sise_atlantida_hn_parametros..ttipo_presentacion select * from SISEATLTEST ..ttipo_presentacion GO
insert into sise_atlantida_hn_parametros..ttipo_prima_vida select cod_tipo_prima,txt_desc,sn_emision,sn_reserva,sn_comision,cod_usuario,fec_modifica,-1 from SISEATLTEST ..ttipo_prima_vida GO   

insert into sise_atlantida_hn_parametros..ttipo_ramo_clasif select * from SISEATLTEST ..ttipo_ramo_clasif GO
--insert into sise_atlantida_hn_parametros..ttipo_reaseguro select * from SISEATLTEST ..ttipo_reaseguro GO--
insert into sise_atlantida_hn_parametros..ttipo_reclamante_tarifa select * from SISEATLTEST ..ttipo_reclamante_tarifa GO
insert into sise_atlantida_hn_parametros..ttipo_reservas_matem select * from SISEATLTEST ..ttipo_reservas_matem GO
insert into sise_atlantida_hn_parametros..ttipo_seguro select * from SISEATLTEST ..ttipo_seguro GO
insert into sise_atlantida_hn_parametros..ttipo_tarifa select * from SISEATLTEST ..ttipo_tarifa GO
--insert into sise_atlantida_hn_parametros..ttipo_techo select * from SISEATLTEST ..ttipo_techo GO
insert into sise_atlantida_hn_parametros..ttipo_temporario select * from SISEATLTEST ..ttipo_temporario GO
insert into sise_atlantida_hn_parametros..ttipo_venc_cobert select * from SISEATLTEST ..ttipo_venc_cobert GO
insert into sise_atlantida_hn_parametros..ttipocia_reas select * from SISEATLTEST ..ttipocia_reas GO
insert into sise_atlantida_hn_parametros..tult_aviso_cobro_suc_ramo select * from SISEATLTEST ..tult_aviso_cobro_suc_ramo GO
insert into sise_atlantida_hn_parametros..tult_caratula_suc select * from SISEATLTEST ..tult_caratula_suc GO
insert into sise_atlantida_hn_parametros..tult_id_mcb_suc select * from SISEATLTEST ..tult_id_mcb_suc GO
insert into sise_atlantida_hn_parametros..tult_id_pv_suc select cod_suc,nro_ultimo from SISEATLTEST ..tult_id_pv_suc GO       
insert into sise_atlantida_hn_parametros..tult_id_pv_wkf_suc select * from SISEATLTEST ..tult_id_pv_wkf_suc GO   
insert into sise_atlantida_hn_parametros..tult_nro_asiento_suc select * from SISEATLTEST ..tult_nro_asiento_suc GO
insert into sise_atlantida_hn_parametros..tult_recibo_suc select * from SISEATLTEST ..tult_recibo_suc GO
insert into sise_atlantida_hn_parametros..tunidad_deduc select cod_unidad_deduc,txt_desc,txt_simbolo,0  from SISEATLTEST ..tunidad_deduc GO             
insert into sise_atlantida_hn_parametros..tunidad_gm select * from SISEATLTEST ..tunidad_gm GO
insert into sise_atlantida_hn_parametros..tunidad_medida select * from SISEATLTEST ..tunidad_medida GO

--insert into sise_atlantida_hn_parametros..tusuario select cod_usuario,txt_nombre,cod_suc,cod_sector,sn_activo,fec_vto_password,cnt_dias_validez_pwd,txt_password,
--fec_alta,circuito_op,iniciales,sn_cpto_cble,sn_todos_cta_cb,sn_cta_cble,sn_todos_cta_cb,nro_caja,cod_pto_vta,cod_ramo,sn_perfil,usuario_perfil,limite_op,sn_pedir_password,txt_email,
--cod_grupo_usuario,cod_idioma,tiempo_inactivo,usuario_creacion,fec_creacion,usuario_modificacion,fec_modificacion,cant_int_clave,cod_tipo_doc,txt_doc,sn_todos_permisos,
---1,-1,-1
--from SISEATLTEST ..tusuario GO      -- Pendiente     
                
insert into sise_atlantida_hn_parametros..tusuario_asignacion select * from SISEATLTEST ..tusuario_asignacion GO  --Pendiente
insert into sise_atlantida_hn_parametros..tusuario_banco_egreso select cod_usuario,id_bco from SISEATLTEST ..tusuario_banco_egreso --Pediente
insert into sise_atlantida_hn_parametros..tusuario_concepto select * from SISEATLTEST ..tusuario_concepto GO --Pediente
insert into sise_atlantida_hn_parametros..tusuario_limites select cod_usuario,cod_ramo,imp_limite_me from SISEATLTEST ..tusuario_limites GO --Pediente
--insert into sise_atlantida_hn_parametros..tusuario_limites_op select cod_usuario,cod_ramo,imp_limite_reserva_eq,imp_limite_pagos_eq,imp_limite_autorizacion_eq,sn_mayor_suma,sn_condusef,sn_rc_catastrofica,
--NUll,NULL,NULL,NULL,NULL,0 from SISEATLTEST ..tusuario_limites_op GO
--insert into sise_atlantida_hn_parametros..tusuario_modulo_imputacion select cod_usuario,cod_imputacion from SISEATLTEST ..tusuario_modulo_imputacion GO  --Pediente
insert into sise_atlantida_hn_parametros..tusuario_printer select * from SISEATLTEST ..tusuario_printer GO  --tusuario
--insert into sise_atlantida_hn_parametros..tusuario_ramo select cod_usuario,cod_ramo from SISEATLTEST ..tusuario_ramo GO
--insert into sise_atlantida_hn_parametros..tusuario_rol select * from SISEATLTEST ..tusuario_rol GO  
--insert into sise_atlantida_hn_parametros..tuw_criteria select * from SISEATLTEST ..tuw_criteria GO                     --- NO EXISTE 3G
insert into sise_atlantida_hn_parametros..tv_coaseguro_gm_header select * from SISEATLTEST ..tv_coaseguro_gm_header GO
insert into sise_atlantida_hn_parametros..tv_deducible_gm_header select * from SISEATLTEST ..tv_deducible_gm_header GO

--insert into sise_atlantida_hn_parametros..tvalidador_inversiones select ROW_NUMBER() OVER(ORDER BY cod_instrumento ASC) AS 'ID',cod_instrumento,0,0,0,-1,0,
--0,0,0,txt_nit,cod_concepto,imp_valor,0,0 from SISEATLTEST ..tvalidador_inversiones GO   

insert into sise_atlantida_hn_parametros..tvalor select * from SISEATLTEST ..tvalor GO
insert into sise_atlantida_hn_parametros..tvalor_suc select cod_valor,cod_suc,txt_desc,sn_ingreso,sn_egreso,sn_canje,sn_tmoneda,sn_tmoneda_oblig,cnt_dias_toleran_menos
,cnt_dias_toleran_mas,cta_cble_ingreso,cta_cble_ingreso_vrs,-1
from SISEATLTEST ..tvalor_suc GO   

insert into sise_atlantida_hn_parametros..tvalores_asoc select * from SISEATLTEST ..tvalores_asoc GO  
insert into sise_atlantida_hn_parametros..tvalores_conmut select * from SISEATLTEST ..tvalores_conmut GO
insert into sise_atlantida_hn_parametros..tvariaciones_header select * from SISEATLTEST..tvariaciones_header GO
insert into sise_atlantida_hn_parametros..tvariaciones_actuariales select * from SISEATLTEST ..tvariaciones_actuariales GO
--insert into sise_atlantida_hn_parametros..tvarias_cta_cble select * from SISEATLTEST ..tvarias_cta_cble GO 

insert into sise_atlantida_hn_parametros..tvarias_empresa select cod_cia,txt_nom_cia,cod_tipo_dir,txt_direccion,nro_cod_postal,cod_zona_dir,cod_colonia,cod_municipio,cod_dpto,
cod_pais,cod_tipo_telef,txt_telefono,cod_tipo_iva,nro_nit,imp_gasto_pilotaje,cnt_anos_min_ing_vida,cnt_anos_max_ing_vida,
cnt_anos_max_perman_vida,txt_nom_redu,0,'',-1,-1
from SISEATLTEST ..tvarias_empresa GO    

insert into sise_atlantida_hn_parametros..tvarias_ult_nro select * from SISEATLTEST ..tvarias_ult_nro GO
insert into sise_atlantida_hn_parametros..tvcaract_ope select * from SISEATLTEST ..tvcaract_ope GO
insert into sise_atlantida_hn_parametros..tzona_dir select * from SISEATLTEST ..tzona_dir GO
insert into sise_atlantida_hn_parametros..tparentesco select * from SISEATLTEST..tparentesco GO
insert into sise_atlantida_hn_parametros..tparentesco_vida select * from SISEATLTEST..tparentesco_vida GO
insert into sise_atlantida_hn_parametros..tpto_vta_usuario select * from sise_atlantida_hn_parametros..tpto_vta_usuario GO
insert into sise_atlantida_hn_parametros..tvprod_capitales select * from SISEATLTEST..tvprod_capitales GO

insert into sise_atlantida_hn_parametros..tvprod_cob select
cod_producto,cod_riesgo,cod_ramo,cod_parentesco,cod_ramo_tec,cod_subramo_tec,sn_tabla_tarifa,cod_tabla_tarifa,cod_tipo_tasa,pje_tasa,
nro_edad_minima_ingreso,nro_edad_maxima_ingreso,nro_edad_maxima_permanencia,sn_aplica_descto,sn_aplica_recargo,cod_tabla_beneficios,
cod_tabla_deducible,cod_tabla_stop_loss,cod_tabla_limites,cod_tabla_requisitos,sn_manejo_dias,cnt_dias_espera,cnt_dias_stro,sn_cobertura_basica,
sn_cobertura_armas,sn_acumula_prima_armas,sn_cobertura_motos,sn_acumula_suma_aseg,sn_acumula_prima_motos,sn_aplica_gtos_emi,cod_tabla_perdida_miembros,
cnt_max_manejo_dias,nro_dias_max_stro,sn_prima_informada,cod_redondeo,usuario_creacion,fec_creacion,usuario_modificacion,fec_modificacion,
activo,0,0,0,0,0,0,0
from SISEATLTEST..tvprod_cob GO

insert into sise_atlantida_hn_parametros..tvprod_header select
id_producto,cod_ramo,cod_producto,sn_frente_suma_individual,sn_periodo_corto,sn_descuentos,sn_diskete,sn_comis_anual,sn_presuscrito,
txt_desc_producto,cod_plan,sn_edad_actuarial,sn_cal_edad_renova,sn_excl_aseg_renov,sn_habilitado,sn_modif_prod_emis,cod_region_local,
cod_red,nro_edad_maxima,usuario_creacion,fec_creacion,usuario_modificacion,fec_modificacion,activo,0,0
from SISEATLTEST..tvprod_header GO

---Nuevas correcciones 

insert into sise_atlantida_hn_parametros..tvtries_header select  
cod_riesgo,cod_ramo_tec,cod_subramo_tec,txt_desc_riesgo,usuario_creacion,fec_creacion,usuario_modificacion,fec_modificacion,sn_activo
from SISEATLTEST..tvtries_header GO
insert into sise_atlantida_hn_parametros..tcobertura_vida select 
cod_ramo,cod_ramo_tecnico,cod_subramo_tecnico,cod_cobertura,txt_desc_completa,txt_desc_reducida,sn_cubre_muerte,sn_cubre_accidente,
sn_cubre_invalidez,sn_calcula_dias,cnt_dias,sn_exoneracion,sn_elimina_x_exon,sn_renta_vitalicia,sn_renta,cod_usuario,fec_modifica,
sn_anios_pago_reclamo,sn_beneficio_muerte,sn_seguro_termino,cod_ramo_contable,0,0,-1
from SISEATLTEST..tcobertura_vida GO

insert into sise_atlantida_hn_parametros..ttipo_planes_vida select * from SISEATLTEST..ttipo_planes_vida GO
insert into sise_atlantida_hn_parametros..producto_vida_porc select * from SISEATLTEST..producto_vida_porc GO
insert into sise_atlantida_hn_parametros..producto_vida_reemplazos select * from SISEATLTEST..producto_vida_reemplazos GO
insert into sise_atlantida_hn_parametros..producto_vida_reservas select * from SISEATLTEST..producto_vida_reservas GO
insert into sise_atlantida_hn_parametros..producto_vida_plazo_seguro select * from SISEATLTEST..producto_vida_plazo_seguro GO
insert into sise_atlantida_hn_parametros..producto_vida_period_pag_prima select 
cod_producto,nro_pagos,cod_formula,'SISTRAN',GETDATE()from SISEATLTEST..producto_vida_period_pag_prima GO
insert into sise_atlantida_hn_parametros..tperiodo_facturación select * from SISEATLTEST ..tperiodo_facturación GO
insert into sise_atlantida_hn_parametros..producto_vida_frac select * from SISEATLTEST..producto_vida_frac GO
insert into sise_atlantida_hn_parametros..producto_vida_item_fondos select cod_producto,cod_fondo,ind_fondo,ind_cpto,cod_clase_cpto_rsva,cod_tipo,cod_tabla_actuarial,cod_formula,cod_cta_cb,sn_suma_disponible,
sn_suma_resva_fondo,sn_suma_resva_cble,cod_usuario,fec_modifica,cod_tabla_interes,cod_formula_interes,sn_inicio_periodo,-1,-1,-1
from SISEATLTEST..producto_vida_item_fondos GO
insert into sise_atlantida_hn_parametros..producto_vida_cobert_primas select * from SISEATLTEST..producto_vida_cobert_primas GO
insert into sise_atlantida_hn_parametros..producto_vida_cobert_capitales select * from SISEATLTEST..producto_vida_cobert_capitales GO
insert into sise_atlantida_hn_parametros..producto_vida_cobert select * from SISEATLTEST..producto_vida_cobert GO
insert into sise_atlantida_hn_parametros..producto_vida select 
cod_producto,cod_plan,cod_tipo_plan,cod_ramo_comercial,cod_moneda,txt_desc_completa,txt_desc_reducida,nro_dias_gracia,cnt_aseg_adicionales,
sn_vig_hasta,sn_plazo_pago,sn_plazo_seguro,sn_tradicional,sn_fideicomiso,sn_habilitado,sn_renovable,sn_descuenta_prima_ahorro,
sn_salda_prorroga,sn_opcion_beneficio,sn_prestamo_automatico,sn_fondos,sn_recargo_fracc,sn_comis_extra_y_basica,sn_renta_vitalicia,
sn_modifica_prima_basica,sn_prima_planeada,cod_tabla_comis,cod_tabla_anticipos,cod_tabla_min_max_retiro,cod_tabla_min_max_retiro_suce,
cod_usuario,fec_modifica,nro_dias_envio_cartas,nro_dias_cancela,sn_primanivelada,sn_prima_base_comis,cod_tabla_prima_base_comis,0
from SISEATLTEST .. producto_vida GO
insert into sise_atlantida_hn_parametros..producto_vida_fondo select * from SISEATLTEST..producto_vida_fondo GO
insert into sise_atlantida_hn_parametros..tf_operador_funciones select * from SISEATLTEST..tf_operador_funciones GO
insert into sise_atlantida_hn_parametros..mtramos select * from SISEATLTEST..mtramos GO



insert into sise_atlantida_hn_parametros..tvtries_ramo  select * from SISEATLTEST..tvtries_ramo a where  EXISTS (
    select *
    from tvtries_header m
    where a.cod_ramo_tec = m.cod_ramo_tec and a.cod_subramo_tec=m.cod_subramo_tec and a.cod_riesgo=m.cod_riesgo
) 


insert into sise_atlantida_hn_parametros..tperiodo_facturacion_vida select * from SISEATLTEST ..tperiodo_facturacion_vida GO
insert into sise_atlantida_hn_parametros..tppago_vida select * from SISEATLTEST ..tppago_vida GO


--otros
insert into sise_atlantida_hn_parametros..mcias_reas select * from SISEATLTEST ..mcias_reas GO
insert into sise_atlantida_hn_parametros..mcias_reas_dir select * from SISEATLTEST ..mcias_reas_dir GO
insert into sise_atlantida_hn_parametros..mcias_reas_tel select * from SISEATLTEST ..mcias_reas_tel GO
insert into sise_atlantida_hn_parametros..tregiones_gm select * from SISEATLTEST ..tregiones_gm GO
insert into sise_atlantida_hn_parametros..tramo_asoc select * from SISEATLTEST ..tramo_asoc GO


insert into sise_atlantida_hn_parametros..mcontrato select 
id_contrato,txt_desc,fec_vig_desde,fec_vig_hasta,aaaa_ejercicio,cod_moneda,cod_tipo_contrato,txt_observaciones,cod_calculo_restab,
cod_tipo_calc_restab,importe_epi,fec_estimacion,imp_stro_contado,meses_lib_rva,cod_tipo_tasa,pje_negociado,imp_deposito,sn_clau_gtia_prima,
sn_clau_insp,fec_venc_facult,sn_limite_restab,id_externo,cod_treaty_type,cod_ri_type,id_contrato_local,sum_inicio_periodo,tasa_ajuste,
valor_recuperado,tasa_min_millar,limite_total_aseg,cod_agrupador_contrato,agrupador_contrato,0
from SISEATLTEST ..mcontrato GO

insert into sise_atlantida_hn_parametros..mtramos_cias_reas select 
id_contrato,nro_tramo,cod_cia_reas_brok,cod_cia_reas_cia,pje_participacion,pje_tasa_especial,pje_impu_primas,pje_impu_intereses,
pje_particip_util,pje_comis_normal,cod_tipo_present,pje_gtos_reaseg,cnt_anos_arras_perd,cod_cta_cb,sn_cia_lider,fec_vig_desde,
fec_vig_hasta,cod_tipo_comision,tope_comision,imp_limite_retencion,pje_brokerage,pje_override,cod_numero_confirmacion,
pje_sinies_incu_min,pje_sinies_incu_max,pje_comision_min,pje_comision_max,pje_dep_reserva,pje_interes,pje_gastos_reas,
arrastre_perdida,pje_comis_util,cesion_min_pu,pje_tasa_garantiza,imp_lim_cesion,imp_lim_evento,0
from SISEATLTEST ..mtramos_cias_reas GO

insert into sise_atlantida_hn_parametros..mlineas_contrato select * from SISEATLTEST ..mlineas_contrato GO
insert into sise_atlantida_hn_parametros..mlineas_contrato_orden select * from SISEATLTEST ..mlineas_contrato_orden GO
insert into sise_atlantida_hn_parametros..masoc_lineas select * from SISEATLTEST ..masoc_lineas GO
insert into sise_atlantida_hn_parametros..tv_benef_header_gm select * from SISEATLTEST ..tv_benef_header_gm GO
insert into sise_atlantida_hn_parametros..tv_benef_desc_gm select * from SISEATLTEST ..tv_benef_desc_gm GO
insert into sise_atlantida_hn_parametros..tv_stoploss_header_gm select cod_ramo,cod_tabla,txt_desc,sn_anio_calendar,cnt_meses,sn_limite_fuera_red,sn_limite_electivo,sn_acumula_famila,'SISTRAN',fec_modifica,
'SISTRAN',fec_creacion,'SISTRAN',fec_modificacion,sn_activo from SISEATLTEST ..tv_stoploss_header_gm GO
insert into sise_atlantida_hn_parametros..tv_stoploss_desc_gm select * from SISEATLTEST ..tv_stoploss_desc_gm GO
insert into sise_atlantida_hn_parametros..tv_deduc_header_gm select cod_ramo,cod_tabla,txt_desc,sn_anio_calendar,cnt_meses,sn_limite_fuera_red,sn_limite_electivo,sn_acumula_famila,'SISTRAN',fec_modifica,
sn_famila_por_cantidad,sn_reduccion_deduc,cod_tipo_tasa_deduc,vlr_tasa_deduc,'SISTRAN',fec_creacion,'SISTRAN',fec_modificacion,sn_activo,0
from SISEATLTEST ..tv_deduc_header_gm GO


insert into sise_atlantida_hn_parametros..tv_deduc_desc_gm select cod_ramo,cod_tabla,cod_region,fec_desde,fec_hasta,vlr_limite_normal,vlr_limite_fuera_red,vlr_limite_electivo,vlr_acumula_familiar,
sn_acumula_total,'SISTRAN',fec_modifica,'SISTRAN',fec_creacion,'SISTRAN',fec_modificacion,sn_activo,0,0
from SISEATLTEST ..tv_deduc_desc_gm a  where EXISTS (
    select *
    from tv_deduc_header_gm m
    where a.cod_ramo = m.cod_ramo and a.cod_tabla=m.cod_tabla )

	---por aqui vanmos
insert into sise_atlantida_hn_parametros..tv_limites_header_gm select 
cod_ramo,cod_tabla,txt_desc,sn_vitalicio,sn_anual,sn_evento,cod_usuario,fec_modifica,sn_activo,usuario_creacion,fec_creacion,usuario_modificacion,
fec_modificacion,0, sn_grupo_familiar,sn_solo_principal_grupo
from SISEATLTEST ..tv_limites_header_gm GO

set identity_insert sise_atlantida_hn_parametros..tv_limites_desc_gm on 
insert into sise_atlantida_hn_parametros..tv_limites_desc_gm (
cod_ramo,cod_tabla,fec_desde,fec_hasta,vlr_vitalicio,vlr_anual,vlr_evento,cod_usuario,fec_modifica,sn_activo,usuario_creacion,
fec_creacion,usuario_modificacion,fec_modificacion,cod_acum_otra_tabla,cod_limite
) select 
cod_ramo,cod_tabla,fec_desde,fec_hasta,vlr_vitalicio,vlr_anual,vlr_evento,cod_usuario,fec_modifica,sn_activo,usuario_creacion,
fec_creacion,usuario_modificacion,fec_modificacion,0,0
from SISEATLTEST ..tv_limites_desc_gm GO
set identity_insert sise_atlantida_hn_parametros..tv_limites_desc_gm off

insert into sise_atlantida_hn_parametros..trequisito_header select * from SISEATLTEST ..trequisito_header GO
insert into sise_atlantida_hn_parametros..trequisitos_det select * from SISEATLTEST ..trequisitos_det GO
insert into sise_atlantida_hn_parametros..ttipo_beneficio_gm select * from SISEATLTEST ..ttipo_beneficio_gm GO
insert into sise_atlantida_hn_parametros..tvgrupobeneficio_gm select * from SISEATLTEST ..tvgrupobeneficio_gm GO
insert into sise_atlantida_hn_parametros..tvbeneficio_desc_gm select * from SISEATLTEST ..tvbeneficio_desc_gm GO
insert into sise_atlantida_hn_parametros..tpto_vta select cod_pto_vta,txt_nom_pto_vta,cod_tipo_dir,txt_direccion,nro_cod_postal,cod_zona_dir,cod_colonia,cod_municipio,cod_dpto,cod_pais,
cod_tipo_telef,txt_telefono,sn_centro_oper,sn_cobranza,usuario_creacion,fec_creacion,usuario_modificacion,fec_modificacion,activo,-1 from SISEATLTEST ..tpto_vta GO
insert into sise_atlantida_hn_parametros..tpto_vta_suc_asoc select * from SISEATLTEST ..tpto_vta_suc_asoc where cod_pto_vta=1 

insert into sise_atlantida_hn_parametros..tvprod_edad_det select * from SISEATLTEST ..tvprod_edad_det GO
insert into sise_atlantida_hn_parametros..tvprod_edad_header select * from SISEATLTEST ..tvprod_edad_header GO
insert into sise_atlantida_hn_parametros..tvtipo_beneficio_gm select * from SISEATLTEST..tvtipo_beneficio_gm GO
insert into sise_atlantida_hn_parametros..tredes_prov_gm select * from SISEATLTEST..tredes_prov_gm GO
insert into sise_atlantida_hn_parametros..tespecialidad select * from SISEATLTEST ..tespecialidad 
insert into sise_atlantida_hn_parametros..tiso_input_definition select * from SISEATLTEST ..tiso_input_definition GO 

CREATE TABLE dbo.tocupacion_stro_cnbs (
	cod_ocupacion_cnbs int IDENTITY(1,1) NOT NULL,
	txt_desc varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AI NULL,
	txt_fecha_creacion smalldatetime DEFAULT getdate() NULL,
	txt_usuario varchar(16) COLLATE SQL_Latin1_General_CP1_CI_AI NULL,
	CONSTRAINT PK__tocupaci__E910CAB502995C01 PRIMARY KEY (cod_ocupacion_cnbs)
);

set identity_insert sise_atlantida_hn_parametros..tocupacion_stro_cnbs on 
insert into sise_atlantida_hn_parametros..tocupacion_stro_cnbs(
cod_ocupacion_cnbs,txt_desc,txt_fecha_creacion,txt_usuario)
select cod_ocupacion_cnbs,txt_desc,txt_fecha_creacion,txt_usuario from SISEATLTEST ..tocupacion_stro_cnbs 
set identity_insert sise_atlantida_hn_parametros..tocupacion_stro_cnbs off

CREATE TABLE dbo.tcausa_stro_cnbs (
	cod_causa_cnbs int NULL,
	txt_desc varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AI NULL
);

CREATE TABLE dbo.tvtries_calc_reas (
	id_contrato varchar(10) COLLATE SQL_Latin1_General_CP1_CI_AI NOT NULL,
	cod_riesgo numeric(3,0) NOT NULL,
	txt_desc_riesgo varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AI NULL,
	cod_cia_reas_cia numeric(4,0) NOT NULL,
	cod_ramo_tec numeric(3,0) NOT NULL,
	cod_subramo_tec numeric(3,0) NOT NULL,
	pje_prima pje4 NULL,
	sn_activo si_no DEFAULT -1 NULL,
	CONSTRAINT pk_tvtries_calc_reas PRIMARY KEY (id_contrato,cod_riesgo,cod_ramo_tec,cod_subramo_tec)
);

insert into sise_atlantida_hn_parametros..tcausa_stro_cnbs select * from SISEATLTEST ..tcausa_stro_cnbs GO 
insert into sise_atlantida_hn_parametros..tvtries_calc_reas select * from SISEATLTEST ..tvtries_calc_reas GO 
insert into sise_atlantida_hn_parametros..mlineas_contrato_plenos select * from SISEATLTEST ..mlineas_contrato_plenos GO 







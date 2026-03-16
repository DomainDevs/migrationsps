USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[CANCELLATION_DAY_PREFIX]  WITH CHECK ADD  CONSTRAINT [fk_CANCELLATION_DAY_PREFIX_tramo] FOREIGN KEY([PREFIX_CD])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [ACC].[CANCELLATION_DAY_PREFIX] CHECK CONSTRAINT [fk_CANCELLATION_DAY_PREFIX_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[CANCELLATION_EXCLUSION]  WITH CHECK ADD  CONSTRAINT [FK_BRANCH_CD] FOREIGN KEY([BRANCH_CD])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [ACC].[CANCELLATION_EXCLUSION] CHECK CONSTRAINT [FK_BRANCH_CD];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[CANCELLATION_EXCLUSION]  WITH CHECK ADD  CONSTRAINT [fk_CANCELLATION_EXCLUSION_tramo] FOREIGN KEY([PREFIX_CD])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [ACC].[CANCELLATION_EXCLUSION] CHECK CONSTRAINT [fk_CANCELLATION_EXCLUSION_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[CANCELLATION_EXCLUSION]  WITH CHECK ADD  CONSTRAINT [FK_POLICY_NUMBER] FOREIGN KEY([POLICY_ID])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [ACC].[CANCELLATION_EXCLUSION] CHECK CONSTRAINT [FK_POLICY_NUMBER];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[CANCELLATION_POLICY]  WITH CHECK ADD  CONSTRAINT [FK_LOG_CANCELLATION_POLICY] FOREIGN KEY([PROCESS_NUMBER])
REFERENCES [ACC].[LOG_CANCELLATION_POLICY] ([LOG_CANCELLATION_POLICY_ID]); ALTER TABLE [ACC].[CANCELLATION_POLICY] CHECK CONSTRAINT [FK_LOG_CANCELLATION_POLICY];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[FORMAT]  WITH CHECK ADD  CONSTRAINT [FK_FORMAT_REFERENCE_FORMAT_M] FOREIGN KEY([FORMAT_MODULE_CD])
REFERENCES [ACC].[FORMAT_MODULE] ([FORMAT_MODULE_CD]); ALTER TABLE [ACC].[FORMAT] CHECK CONSTRAINT [FK_FORMAT_REFERENCE_FORMAT_M];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[FORMAT_TYPE]  WITH CHECK ADD  CONSTRAINT [FK_FORMAT_T_REFERENCE_FORMAT] FOREIGN KEY([FORMAT_CD])
REFERENCES [ACC].[FORMAT] ([FORMAT_CD]); ALTER TABLE [ACC].[FORMAT_TYPE] CHECK CONSTRAINT [FK_FORMAT_T_REFERENCE_FORMAT];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[FORMAT_TYPE_FIELD]  WITH CHECK ADD  CONSTRAINT [FK_FORMAT_T_REFERENCE_FORMAT_T] FOREIGN KEY([FORMAT_TYPE_CD])
REFERENCES [ACC].[FORMAT_TYPE] ([FORMAT_TYPE_CD]); ALTER TABLE [ACC].[FORMAT_TYPE_FIELD] CHECK CONSTRAINT [FK_FORMAT_T_REFERENCE_FORMAT_T];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [ACC].[RANGE_VALUE]  WITH CHECK ADD  CONSTRAINT [FK_RANGENT_VAL_2] FOREIGN KEY([RANGE_VALUE_CD])
REFERENCES [ACC].[RANGE] ([RANGE_CD]); ALTER TABLE [ACC].[RANGE_VALUE] CHECK CONSTRAINT [FK_RANGENT_VAL_2];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[activo]  WITH CHECK ADD  CONSTRAINT [fk_activo_moneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[activo] CHECK CONSTRAINT [fk_activo_moneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[activo]  WITH CHECK ADD  CONSTRAINT [fk_cod_suc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[activo] CHECK CONSTRAINT [fk_cod_suc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[activo]  WITH CHECK ADD  CONSTRAINT [fk_cod_usuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[activo] CHECK CONSTRAINT [fk_cod_usuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[activo]  WITH CHECK ADD  CONSTRAINT [fk_modelo_activo] FOREIGN KEY([cod_modelo], [cod_marca])
REFERENCES [dbo].[modelo_activo] ([cod_modelo], [cod_marca]); ALTER TABLE [dbo].[activo] CHECK CONSTRAINT [fk_modelo_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[activo]  WITH CHECK ADD  CONSTRAINT [fk_motivo_baja_activo] FOREIGN KEY([cod_motivo_baja])
REFERENCES [dbo].[motivo_baja_activo] ([cod_motivo_baja]); ALTER TABLE [dbo].[activo] CHECK CONSTRAINT [fk_motivo_baja_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[activo]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_activo] FOREIGN KEY([cod_tipo_activo])
REFERENCES [dbo].[ttipo_activo] ([cod_tipo_activo]); ALTER TABLE [dbo].[activo] CHECK CONSTRAINT [fk_ttipo_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[analisis]  WITH CHECK ADD  CONSTRAINT [fk_analisis_mcb] FOREIGN KEY([id_mcb])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[analisis] CHECK CONSTRAINT [fk_analisis_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[analisis]  WITH CHECK ADD  CONSTRAINT [fk_analisis_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[analisis] CHECK CONSTRAINT [fk_analisis_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asiento_activo_fijo]  WITH CHECK ADD  CONSTRAINT [fk_asiento_activo_fijo_tipo_movimiento_activo] FOREIGN KEY([cod_tipo_movimiento_activo])
REFERENCES [dbo].[tipo_movimiento_activo] ([cod_tipo_movimiento_activo]); ALTER TABLE [dbo].[asiento_activo_fijo] CHECK CONSTRAINT [fk_asiento_activo_fijo_tipo_movimiento_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asiento_activo_fijo]  WITH CHECK ADD  CONSTRAINT [fk_asiento_activo_fijo_ttipo_activo] FOREIGN KEY([cod_tipo_activo])
REFERENCES [dbo].[ttipo_activo] ([cod_tipo_activo]); ALTER TABLE [dbo].[asiento_activo_fijo] CHECK CONSTRAINT [fk_asiento_activo_fijo_ttipo_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asiento_activo_fijo]  WITH CHECK ADD  CONSTRAINT [fk_cod_parametro] FOREIGN KEY([cod_parametro])
REFERENCES [dbo].[param_asiento_activo_fijo] ([cod_param_asiento_activo_fijo]); ALTER TABLE [dbo].[asiento_activo_fijo] CHECK CONSTRAINT [fk_cod_parametro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asientos]  WITH CHECK ADD  CONSTRAINT [fk_asientos_tcod_sistema] FOREIGN KEY([cod_sistema])
REFERENCES [dbo].[tcod_sistema] ([cod_sistema]); ALTER TABLE [dbo].[asientos] CHECK CONSTRAINT [fk_asientos_tcod_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asientos]  WITH CHECK ADD  CONSTRAINT [fk_asientos_tcta_cb] FOREIGN KEY([cod_cta_cb])
REFERENCES [dbo].[tcta_cb] ([cod_cta_cb]); ALTER TABLE [dbo].[asientos] CHECK CONSTRAINT [fk_asientos_tcta_cb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asientos]  WITH CHECK ADD  CONSTRAINT [fk_asientos_tdestino] FOREIGN KEY([cod_destino])
REFERENCES [dbo].[tdestino] ([cod_destino]); ALTER TABLE [dbo].[asientos] CHECK CONSTRAINT [fk_asientos_tdestino];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asientos]  WITH CHECK ADD  CONSTRAINT [fk_asientos_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[asientos] CHECK CONSTRAINT [fk_asientos_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[asientos]  WITH CHECK ADD  CONSTRAINT [fk_asientos_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[asientos] CHECK CONSTRAINT [fk_asientos_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_ch]  WITH CHECK ADD  CONSTRAINT [fk_cartera_ch_mcb] FOREIGN KEY([id_mcb])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[cartera_ch] CHECK CONSTRAINT [fk_cartera_ch_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_ch]  WITH CHECK ADD  CONSTRAINT [fk_cartera_ch_tbanco] FOREIGN KEY([cod_bco_emisor])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[cartera_ch] CHECK CONSTRAINT [fk_cartera_ch_tbanco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_ch]  WITH CHECK ADD  CONSTRAINT [fk_cartera_ch_tcheque_estado] FOREIGN KEY([cod_estado_ch])
REFERENCES [dbo].[tcheque_estado] ([cod_estado_ch]); ALTER TABLE [dbo].[cartera_ch] CHECK CONSTRAINT [fk_cartera_ch_tcheque_estado];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_ch]  WITH CHECK ADD  CONSTRAINT [fk_cartera_ch_tvalor_suc] FOREIGN KEY([cod_valor], [cod_suc])
REFERENCES [dbo].[tvalor_suc] ([cod_valor], [cod_suc]); ALTER TABLE [dbo].[cartera_ch] CHECK CONSTRAINT [fk_cartera_ch_tvalor_suc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_ch_cob_vinc_rech]  WITH CHECK ADD  CONSTRAINT [fk_cartera_ch_cob_vinc_rech_tb] FOREIGN KEY([cod_bco_emisor])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[cartera_ch_cob_vinc_rech] CHECK CONSTRAINT [fk_cartera_ch_cob_vinc_rech_tb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_ch_hist_rech]  WITH CHECK ADD  CONSTRAINT [fk_cartera_ch_hist_rech_mcb] FOREIGN KEY([id_mcb_rechazo])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[cartera_ch_hist_rech] CHECK CONSTRAINT [fk_cartera_ch_hist_rech_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_ch_hist_rech]  WITH CHECK ADD  CONSTRAINT [fk_cartera_ch_hist_rech_tchequ] FOREIGN KEY([cod_motivo_rechazo])
REFERENCES [dbo].[tcheque_motivo_rech] ([cod_motivo]); ALTER TABLE [dbo].[cartera_ch_hist_rech] CHECK CONSTRAINT [fk_cartera_ch_hist_rech_tchequ];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_tarjeta]  WITH CHECK ADD  CONSTRAINT [fk_cartera_tarjeta_mcb] FOREIGN KEY([id_mcb])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[cartera_tarjeta] CHECK CONSTRAINT [fk_cartera_tarjeta_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_tarjeta]  WITH CHECK ADD  CONSTRAINT [fk_cartera_tarjeta_tconducto] FOREIGN KEY([cod_conducto])
REFERENCES [dbo].[tconducto] ([cod_conducto]); ALTER TABLE [dbo].[cartera_tarjeta] CHECK CONSTRAINT [fk_cartera_tarjeta_tconducto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_tarjeta]  WITH CHECK ADD  CONSTRAINT [fk_cartera_tarjeta_ttarjeta_es] FOREIGN KEY([cod_estado_tarjeta])
REFERENCES [dbo].[ttarjeta_estado] ([cod_estado_tarjeta]); ALTER TABLE [dbo].[cartera_tarjeta] CHECK CONSTRAINT [fk_cartera_tarjeta_ttarjeta_es];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_tarjeta]  WITH CHECK ADD  CONSTRAINT [fk_cartera_tarjeta_tvalor_suc] FOREIGN KEY([cod_valor], [cod_suc])
REFERENCES [dbo].[tvalor_suc] ([cod_valor], [cod_suc]); ALTER TABLE [dbo].[cartera_tarjeta] CHECK CONSTRAINT [fk_cartera_tarjeta_tvalor_suc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_tarjeta_hist_rech]  WITH CHECK ADD  CONSTRAINT [fk_cartera_tarjeta_hist_rech_mcb] FOREIGN KEY([id_mcb_rechazo])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[cartera_tarjeta_hist_rech] CHECK CONSTRAINT [fk_cartera_tarjeta_hist_rech_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cartera_tarjeta_hist_rech]  WITH CHECK ADD  CONSTRAINT [fk_cartera_tarjeta_hist_rech_ttarjeta_motivo_rech] FOREIGN KEY([cod_motivo_rechazo])
REFERENCES [dbo].[ttarjeta_motivo_rech] ([cod_motivo]); ALTER TABLE [dbo].[cartera_tarjeta_hist_rech] CHECK CONSTRAINT [fk_cartera_tarjeta_hist_rech_ttarjeta_motivo_rech];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_cat_header] FOREIGN KEY([id_pv], [cod_ind_categ])
REFERENCES [dbo].[cat_header] ([id_pv], [cod_ind_categ]); ALTER TABLE [dbo].[cat_cober] CHECK CONSTRAINT [fk_cat_cober_cat_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[cat_cober] CHECK CONSTRAINT [fk_cat_cober_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_anexo]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_anexo_cat_cober] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_anexo] CHECK CONSTRAINT [fk_cat_cober_anexo_cat_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_anexo_texto]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_anexo_texto_cat_cober_anexo] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob], [cod_tipo_anexo], [cod_anexo])
REFERENCES [dbo].[cat_cober_anexo] ([id_pv], [cod_ind_categ], [cod_ind_cob], [cod_tipo_anexo], [cod_anexo]); ALTER TABLE [dbo].[cat_cober_anexo_texto] CHECK CONSTRAINT [fk_cat_cober_anexo_texto_cat_cober_anexo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_anexo_texto_wkf]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_anexo_texto_wkf_c] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_anexo_texto_wkf] CHECK CONSTRAINT [fk_cat_cober_anexo_texto_wkf_c];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_deduc]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_deduc_di_cober] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_deduc] CHECK CONSTRAINT [fk_cat_cober_deduc_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_deduc_wkf]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_deduc_wkf_di_cobe] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober_wkf] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_deduc_wkf] CHECK CONSTRAINT [fk_cat_cober_deduc_wkf_di_cobe];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_imp]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_imp_di_cober] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_imp] CHECK CONSTRAINT [fk_cat_cober_imp_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_imp_wkf]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_imp_wkf_di_cober] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober_wkf] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_imp_wkf] CHECK CONSTRAINT [fk_cat_cober_imp_wkf_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_recdesc]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_recdesc_cat_cober] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_recdesc] CHECK CONSTRAINT [fk_cat_cober_recdesc_cat_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_recdesc]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_recdesc_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[cat_cober_recdesc] CHECK CONSTRAINT [fk_cat_cober_recdesc_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_recdesc_wkf]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_recdesc_wkf_cat_c] FOREIGN KEY([id_pv], [cod_ind_categ], [cod_ind_cob])
REFERENCES [dbo].[cat_cober_wkf] ([id_pv], [cod_ind_categ], [cod_ind_cob]); ALTER TABLE [dbo].[cat_cober_recdesc_wkf] CHECK CONSTRAINT [fk_cat_cober_recdesc_wkf_cat_c];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_recdesc_wkf]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_recdesc_wkf_cat_h] FOREIGN KEY([id_pv], [cod_ind_categ])
REFERENCES [dbo].[cat_header_wkf] ([id_pv], [cod_ind_categ]); ALTER TABLE [dbo].[cat_cober_recdesc_wkf] CHECK CONSTRAINT [fk_cat_cober_recdesc_wkf_cat_h];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_recdesc_wkf]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_recdesc_wkf_pv_he] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header_wkf] ([id_pv]); ALTER TABLE [dbo].[cat_cober_recdesc_wkf] CHECK CONSTRAINT [fk_cat_cober_recdesc_wkf_pv_he];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_cober_wkf]  WITH CHECK ADD  CONSTRAINT [fk_cat_cober_wkf_cat_header] FOREIGN KEY([id_pv], [cod_ind_categ])
REFERENCES [dbo].[cat_header_wkf] ([id_pv], [cod_ind_categ]); ALTER TABLE [dbo].[cat_cober_wkf] CHECK CONSTRAINT [fk_cat_cober_wkf_cat_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cat_preguntas_iso_plan]  WITH CHECK ADD  CONSTRAINT [fk_cat_preguntas_iso_plan_cat_header] FOREIGN KEY([id_pv], [cod_ind_categ])
REFERENCES [dbo].[cat_header] ([id_pv], [cod_ind_categ]); ALTER TABLE [dbo].[cat_preguntas_iso_plan] CHECK CONSTRAINT [fk_cat_preguntas_iso_plan_cat_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cgarantia_poliza]  WITH CHECK ADD  CONSTRAINT [fk_cgarantia_poliza_contra_garantia] FOREIGN KEY([cod_aseg], [id_cgarantia])
REFERENCES [dbo].[contra_garantia] ([cod_aseg], [id_cgarantia]); ALTER TABLE [dbo].[cgarantia_poliza] CHECK CONSTRAINT [fk_cgarantia_poliza_contra_garantia];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cgarantia_poliza]  WITH CHECK ADD  CONSTRAINT [fk_cgarantia_poliza_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[cgarantia_poliza] CHECK CONSTRAINT [fk_cgarantia_poliza_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cger_eaviso_cob_det]  WITH CHECK ADD  CONSTRAINT [fk_cger_eaviso_cob_cger_eaviso_cob_det] FOREIGN KEY([nro_aviso], [cod_suc], [cod_ramo])
REFERENCES [dbo].[cger_eaviso_cob] ([nro_aviso], [cod_suc], [cod_ramo]); ALTER TABLE [dbo].[cger_eaviso_cob_det] CHECK CONSTRAINT [fk_cger_eaviso_cob_cger_eaviso_cob_det];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cger_eaviso_cob_det]  WITH CHECK ADD  CONSTRAINT [fK_cger_eaviso_cob_det_tparametros_envio_correo] FOREIGN KEY([id_parametro_envio])
REFERENCES [dbo].[tparametros_envio_correo] ([id_parametro_envio]); ALTER TABLE [dbo].[cger_eaviso_cob_det] CHECK CONSTRAINT [fK_cger_eaviso_cob_det_tparametros_envio_correo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ch_mcb]  WITH CHECK ADD  CONSTRAINT [fk_ch_mcb_mcb] FOREIGN KEY([id_mcb])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[ch_mcb] CHECK CONSTRAINT [fk_ch_mcb_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ch_mcb]  WITH CHECK ADD  CONSTRAINT [fk_ch_mcb_tbanco_egreso] FOREIGN KEY([id_bco])
REFERENCES [dbo].[tbanco_egreso] ([id_bco]); ALTER TABLE [dbo].[ch_mcb] CHECK CONSTRAINT [fk_ch_mcb_tbanco_egreso];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ch_mcb]  WITH CHECK ADD  CONSTRAINT [fk_ch_mcb_tmov_bancario] FOREIGN KEY([cod_mov_sise])
REFERENCES [dbo].[tmov_bancario] ([cod_mov_sise]); ALTER TABLE [dbo].[ch_mcb] CHECK CONSTRAINT [fk_ch_mcb_tmov_bancario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_agente]  WITH CHECK ADD  CONSTRAINT [fk_cob_agente_cob_header] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header] ([id_cob]); ALTER TABLE [dbo].[cob_agente] CHECK CONSTRAINT [fk_cob_agente_cob_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_agente]  WITH CHECK ADD  CONSTRAINT [fk_cob_agente_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[cob_agente] CHECK CONSTRAINT [fk_cob_agente_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_agente]  WITH CHECK ADD  CONSTRAINT [fk_cob_agente_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[cob_agente] CHECK CONSTRAINT [fk_cob_agente_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_agente]  WITH CHECK ADD  CONSTRAINT [fk_cob_agente_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[cob_agente] CHECK CONSTRAINT [fk_cob_agente_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_aviso_agrup]  WITH CHECK ADD  CONSTRAINT [fk_cob_aviso_agrup_ttipo_compr] FOREIGN KEY([cod_comprobante])
REFERENCES [dbo].[ttipo_comprobante] ([cod_comprobante]); ALTER TABLE [dbo].[cob_aviso_agrup] CHECK CONSTRAINT [fk_cob_aviso_agrup_ttipo_compr];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_pv_pagador] FOREIGN KEY([id_pv], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador] ([id_pv], [cod_ind_pagador]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_pv_pagador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_recibo_header] FOREIGN KEY([nro_recibo])
REFERENCES [dbo].[recibo_header] ([nro_recibo]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_recibo_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_tcaja] FOREIGN KEY([cod_caja])
REFERENCES [dbo].[tcaja] ([cod_caja]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_tcaja];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_tmoneda] FOREIGN KEY([cod_moneda_pol])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[cob_header] CHECK CONSTRAINT [fk_cob_header_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header_pres]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_pres_pv_pagador_pres] FOREIGN KEY([id_pv], [cod_aseg], [cod_ind_pagador], [id_stro], [nro_prestamo])
REFERENCES [dbo].[pv_pagador_pres] ([id_pv], [cod_aseg], [cod_ind_pagador], [id_stro], [nro_prestamo]); ALTER TABLE [dbo].[cob_header_pres] CHECK CONSTRAINT [fk_cob_header_pres_pv_pagador_pres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header_pres]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_pres_tcaja] FOREIGN KEY([cod_caja])
REFERENCES [dbo].[tcaja] ([cod_caja]); ALTER TABLE [dbo].[cob_header_pres] CHECK CONSTRAINT [fk_cob_header_pres_tcaja];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header_pres]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_pres_tmoneda] FOREIGN KEY([cod_moneda_pol])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[cob_header_pres] CHECK CONSTRAINT [fk_cob_header_pres_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_header_pres]  WITH CHECK ADD  CONSTRAINT [fk_cob_header_pres_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[cob_header_pres] CHECK CONSTRAINT [fk_cob_header_pres_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_importe]  WITH CHECK ADD  CONSTRAINT [fk_cob_importe_cob_header] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header] ([id_cob])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[cob_importe] CHECK CONSTRAINT [fk_cob_importe_cob_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_importe_coas]  WITH CHECK ADD  CONSTRAINT [fk_cob_importe_coas_cob_header] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header] ([id_cob]); ALTER TABLE [dbo].[cob_importe_coas] CHECK CONSTRAINT [fk_cob_importe_coas_cob_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_importe_pres]  WITH CHECK ADD  CONSTRAINT [fk_cob_importe_pres_cob_header_pres] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header_pres] ([id_cob])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[cob_importe_pres] CHECK CONSTRAINT [fk_cob_importe_pres_cob_header_pres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_prestador]  WITH CHECK ADD  CONSTRAINT [fk_cob_prestador_cob_header] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header] ([id_cob]); ALTER TABLE [dbo].[cob_prestador] CHECK CONSTRAINT [fk_cob_prestador_cob_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_prestador]  WITH CHECK ADD  CONSTRAINT [fk_cob_prestador_mpres] FOREIGN KEY([cod_pres])
REFERENCES [dbo].[mpres] ([cod_pres]); ALTER TABLE [dbo].[cob_prestador] CHECK CONSTRAINT [fk_cob_prestador_mpres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_prestador]  WITH CHECK ADD  CONSTRAINT [fk_cob_prestador_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[cob_prestador] CHECK CONSTRAINT [fk_cob_prestador_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_prestador]  WITH CHECK ADD  CONSTRAINT [fk_cob_prestador_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[cob_prestador] CHECK CONSTRAINT [fk_cob_prestador_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_ramo]  WITH CHECK ADD  CONSTRAINT [fk_cob_ramo_cob_header] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header] ([id_cob])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[cob_ramo] CHECK CONSTRAINT [fk_cob_ramo_cob_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_ramo]  WITH CHECK ADD  CONSTRAINT [fk_cob_ramo_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[cob_ramo] CHECK CONSTRAINT [fk_cob_ramo_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_ramo]  WITH CHECK ADD  CONSTRAINT [fk_cob_ramo_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[cob_ramo] CHECK CONSTRAINT [fk_cob_ramo_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_ramo_contable]  WITH CHECK ADD  CONSTRAINT [fk_cob_ramo_contable_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[cob_ramo_contable] CHECK CONSTRAINT [fk_cob_ramo_contable_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cob_recib_noimputado]  WITH CHECK ADD  CONSTRAINT [fk_cob_recib_noimputado_ttipo_] FOREIGN KEY([cod_comprobante])
REFERENCES [dbo].[ttipo_comprobante] ([cod_comprobante]); ALTER TABLE [dbo].[cob_recib_noimputado] CHECK CONSTRAINT [fk_cob_recib_noimputado_ttipo_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cont_rad_sector_area]  WITH CHECK ADD  CONSTRAINT [FK_cont_rad_sector_area_tsector] FOREIGN KEY([cod_sector])
REFERENCES [dbo].[tsector] ([cod_sector]); ALTER TABLE [dbo].[cont_rad_sector_area] CHECK CONSTRAINT [FK_cont_rad_sector_area_tsector];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cont_tk_rad_header]  WITH CHECK ADD  CONSTRAINT [FK_cont_tk_rad_header_cont_rad_header] FOREIGN KEY([id_radicacion])
REFERENCES [dbo].[cont_rad_header] ([id_radicacion]); ALTER TABLE [dbo].[cont_tk_rad_header] CHECK CONSTRAINT [FK_cont_tk_rad_header_cont_rad_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[contra_garantia]  WITH CHECK ADD  CONSTRAINT [fk_contra_garantia_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[contra_garantia] CHECK CONSTRAINT [fk_contra_garantia_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[contra_garantia]  WITH CHECK ADD  CONSTRAINT [fk_contra_garantia_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[contra_garantia] CHECK CONSTRAINT [fk_contra_garantia_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cot_di_reas]  WITH CHECK ADD  CONSTRAINT [fk_cot_di_reas_tuso_inmueble] FOREIGN KEY([cod_uso])
REFERENCES [dbo].[tuso_inmueble] ([cod_uso]); ALTER TABLE [dbo].[cot_di_reas] CHECK CONSTRAINT [fk_cot_di_reas_tuso_inmueble];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[cot_pv_adicional]  WITH CHECK ADD  CONSTRAINT [fk_cot_pv_adicional_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[cot_pv_header] ([id_pv]); ALTER TABLE [dbo].[cot_pv_adicional] CHECK CONSTRAINT [fk_cot_pv_adicional_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[debito_anexo]  WITH CHECK ADD  CONSTRAINT [fk_debito_anexo_debito_header] FOREIGN KEY([cod_red], [id_negocio], [fec_envio])
REFERENCES [dbo].[debito_header] ([cod_red], [id_negocio], [fec_envio]); ALTER TABLE [dbo].[debito_anexo] CHECK CONSTRAINT [fk_debito_anexo_debito_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[debito_anexo]  WITH CHECK ADD  CONSTRAINT [fk_debito_anexo_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[debito_anexo] CHECK CONSTRAINT [fk_debito_anexo_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[debito_header]  WITH CHECK ADD  CONSTRAINT [fk_debito_header_tredes_banco] FOREIGN KEY([cod_red])
REFERENCES [dbo].[tredes_banco] ([cod_red]); ALTER TABLE [dbo].[debito_header] CHECK CONSTRAINT [fk_debito_header_tredes_banco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[demanda]  WITH CHECK ADD  CONSTRAINT [FK_demanda_tabogado] FOREIGN KEY([cod_abogado])
REFERENCES [dbo].[tabogado] ([cod_abogado]); ALTER TABLE [dbo].[demanda] CHECK CONSTRAINT [FK_demanda_tabogado];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[demanda_concepto]  WITH CHECK ADD  CONSTRAINT [FK_demanda_concepto_demanda] FOREIGN KEY([id_demanda])
REFERENCES [dbo].[demanda] ([id_demanda]); ALTER TABLE [dbo].[demanda_concepto] CHECK CONSTRAINT [FK_demanda_concepto_demanda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[den_registro_reporte]  WITH CHECK ADD  CONSTRAINT [fk_den_registro_reporte_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[den_registro_reporte] CHECK CONSTRAINT [fk_den_registro_reporte_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[depreciacion_por_tipo_activo]  WITH CHECK ADD  CONSTRAINT [fk_periodicidad] FOREIGN KEY([cod_periodo])
REFERENCES [dbo].[tperiodicidad] ([cod_periodo]); ALTER TABLE [dbo].[depreciacion_por_tipo_activo] CHECK CONSTRAINT [fk_periodicidad];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[depreciacion_por_tipo_activo]  WITH CHECK ADD  CONSTRAINT [fk_tipo_activo] FOREIGN KEY([cod_tipo_activo])
REFERENCES [dbo].[ttipo_activo] ([cod_tipo_activo]); ALTER TABLE [dbo].[depreciacion_por_tipo_activo] CHECK CONSTRAINT [fk_tipo_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[depreciacion_por_tipo_activo]  WITH CHECK ADD  CONSTRAINT [fk_tipo_depreciacion] FOREIGN KEY([cod_tipo_depreciacion])
REFERENCES [dbo].[ttipo_depreciacion] ([cod_tipo_depreciacion]); ALTER TABLE [dbo].[depreciacion_por_tipo_activo] CHECK CONSTRAINT [fk_tipo_depreciacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_au_puntaje]  WITH CHECK ADD  CONSTRAINT [fk_di_au_puntaje_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_au_puntaje] CHECK CONSTRAINT [fk_di_au_puntaje_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_cober] CHECK CONSTRAINT [fk_di_cober_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober]  WITH NOCHECK ADD  CONSTRAINT [fk_di_cober_tgiro_negocio] FOREIGN KEY([cod_ramo], [cod_giro_negocio])
REFERENCES [dbo].[tgiro_negocio] ([cod_ramo], [cod_giro_negocio]); ALTER TABLE [dbo].[di_cober] NOCHECK CONSTRAINT [fk_di_cober_tgiro_negocio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[di_cober] CHECK CONSTRAINT [fk_di_cober_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober]  WITH NOCHECK ADD  CONSTRAINT [fk_di_cober_triesgo] FOREIGN KEY([cod_objeto], [cod_ramo])
REFERENCES [dbo].[triesgo] ([cod_riesgo], [cod_ramo]); ALTER TABLE [dbo].[di_cober] NOCHECK CONSTRAINT [fk_di_cober_triesgo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[di_cober] CHECK CONSTRAINT [fk_di_cober_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_anexo_texto]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_anexo_texto_di_cober_anexo] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_tipo_anexo], [cod_anexo])
REFERENCES [dbo].[di_cober_anexo] ([id_pv], [cod_item], [cod_ind_cob], [cod_tipo_anexo], [cod_anexo]); ALTER TABLE [dbo].[di_cober_anexo_texto] CHECK CONSTRAINT [fk_di_cober_anexo_texto_di_cober_anexo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_cober_au] CHECK CONSTRAINT [fk_di_cober_au_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_anexo]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_anexo_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_cober_au_anexo] CHECK CONSTRAINT [fk_di_cober_au_anexo_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_anexo]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_anexo_tau_ampar] FOREIGN KEY([cod_cob_au])
REFERENCES [dbo].[tau_amparo] ([cod_amparo]); ALTER TABLE [dbo].[di_cober_au_anexo] CHECK CONSTRAINT [fk_di_cober_au_anexo_tau_ampar];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_anexo]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_anexo_tcober_au] FOREIGN KEY([cod_cob_au])
REFERENCES [dbo].[tcober_au] ([cod_cob_au]); ALTER TABLE [dbo].[di_cober_au_anexo] CHECK CONSTRAINT [fk_di_cober_au_anexo_tcober_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_coas_di_cober_au] FOREIGN KEY([id_pv], [cod_item], [cod_cob_au])
REFERENCES [dbo].[di_cober_au] ([id_pv], [cod_item], [cod_cob_au]); ALTER TABLE [dbo].[di_cober_au_coas] CHECK CONSTRAINT [fk_di_cober_au_coas_di_cober_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_eq_esp_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_eq_esp_coas_di_cober_au_eq_esp] FOREIGN KEY([id_pv], [cod_item], [cod_ind_eq_esp])
REFERENCES [dbo].[di_cober_au_eq_esp] ([id_pv], [cod_item], [cod_ind_eq_esp]); ALTER TABLE [dbo].[di_cober_au_eq_esp_coas] CHECK CONSTRAINT [fk_di_cober_au_eq_esp_coas_di_cober_au_eq_esp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_eq_esp_deduc]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_eq_esp_deduc_di_cober_au_eq_esp] FOREIGN KEY([id_pv], [cod_item], [cod_eq_esp])
REFERENCES [dbo].[di_cober_au_eq_esp] ([id_pv], [cod_item], [cod_ind_eq_esp]); ALTER TABLE [dbo].[di_cober_au_eq_esp_deduc] CHECK CONSTRAINT [fk_di_cober_au_eq_esp_deduc_di_cober_au_eq_esp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_eq_esp_deduc_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_eq_esp_deduc_coas_di_cober_au_eq_esp_deduc] FOREIGN KEY([id_pv], [cod_item], [cod_eq_esp])
REFERENCES [dbo].[di_cober_au_eq_esp_deduc] ([id_pv], [cod_item], [cod_eq_esp]); ALTER TABLE [dbo].[di_cober_au_eq_esp_deduc_coas] CHECK CONSTRAINT [fk_di_cober_au_eq_esp_deduc_coas_di_cober_au_eq_esp_deduc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_au_prima]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_au_prima_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_cober_au_prima] CHECK CONSTRAINT [fk_di_cober_au_prima_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_deduc_causa]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_deduc_causa_di_cober_deduc] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc])
REFERENCES [dbo].[di_cober_deduc] ([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc]); ALTER TABLE [dbo].[di_cober_deduc_causa] CHECK CONSTRAINT [fk_di_cober_deduc_causa_di_cober_deduc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_deduc_causa_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_deduc_causa_coas_di_cober_deduc] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc])
REFERENCES [dbo].[di_cober_deduc] ([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc]); ALTER TABLE [dbo].[di_cober_deduc_causa_coas] CHECK CONSTRAINT [fk_di_cober_deduc_causa_coas_di_cober_deduc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_deduc_causa_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_deduc_causa_coas_di_cober_deduc_causa] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc], [cod_causa])
REFERENCES [dbo].[di_cober_deduc_causa] ([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc], [cod_causa]); ALTER TABLE [dbo].[di_cober_deduc_causa_coas] CHECK CONSTRAINT [fk_di_cober_deduc_causa_coas_di_cober_deduc_causa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_deduc_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_deduc_coas_di_cober_deduc] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc])
REFERENCES [dbo].[di_cober_deduc] ([id_pv], [cod_item], [cod_ind_cob], [cod_item_deduc]); ALTER TABLE [dbo].[di_cober_deduc_coas] CHECK CONSTRAINT [fk_di_cober_deduc_coas_di_cober_deduc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_det_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_det_coas_di_cober_det] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_detalle])
REFERENCES [dbo].[di_cober_det] ([id_pv], [cod_item], [cod_ind_cob], [cod_detalle]); ALTER TABLE [dbo].[di_cober_det_coas] CHECK CONSTRAINT [fk_di_cober_det_coas_di_cober_det];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_doble_int]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_doble_int_di_cober] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob])
REFERENCES [dbo].[di_cober] ([id_pv], [cod_item], [cod_ind_cob]); ALTER TABLE [dbo].[di_cober_doble_int] CHECK CONSTRAINT [fk_di_cober_doble_int_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_imp]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_imp_di_cober] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob])
REFERENCES [dbo].[di_cober] ([id_pv], [cod_item], [cod_ind_cob]); ALTER TABLE [dbo].[di_cober_imp] CHECK CONSTRAINT [fk_di_cober_imp_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_imp_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_imp_coas_di_cober_imp] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_moneda])
REFERENCES [dbo].[di_cober_imp] ([id_pv], [cod_item], [cod_ind_cob], [cod_moneda]); ALTER TABLE [dbo].[di_cober_imp_coas] CHECK CONSTRAINT [fk_di_cober_imp_coas_di_cober_imp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_MARS]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_MARS_di_cober] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob])
REFERENCES [dbo].[di_cober] ([id_pv], [cod_item], [cod_ind_cob]); ALTER TABLE [dbo].[di_cober_MARS] CHECK CONSTRAINT [fk_di_cober_MARS_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_min_casualty]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_min_casualty_di_cober] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob])
REFERENCES [dbo].[di_cober] ([id_pv], [cod_item], [cod_ind_cob]); ALTER TABLE [dbo].[di_cober_min_casualty] CHECK CONSTRAINT [fk_di_cober_min_casualty_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_recdesc_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_recdesc_coas_di_cober_recdesc] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_ind_recargo])
REFERENCES [dbo].[di_cober_recdesc] ([id_pv], [cod_item], [cod_ind_cob], [cod_ind_recargo]); ALTER TABLE [dbo].[di_cober_recdesc_coas] CHECK CONSTRAINT [fk_di_cober_recdesc_coas_di_cober_recdesc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_cober_tarif]  WITH CHECK ADD  CONSTRAINT [fk_di_cober_tarif_di_cober] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob])
REFERENCES [dbo].[di_cober] ([id_pv], [cod_item], [cod_ind_cob]); ALTER TABLE [dbo].[di_cober_tarif] CHECK CONSTRAINT [fk_di_cober_tarif_di_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col]  WITH CHECK ADD  CONSTRAINT [fk_di_col_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[di_col] CHECK CONSTRAINT [fk_di_col_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col]  WITH CHECK ADD  CONSTRAINT [fk_di_col_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[di_col] CHECK CONSTRAINT [fk_di_col_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col]  WITH CHECK ADD  CONSTRAINT [fk_di_col_pv_header] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_col] CHECK CONSTRAINT [fk_di_col_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col]  WITH CHECK ADD  CONSTRAINT [fk_di_col_tcondicion_vida] FOREIGN KEY([cod_condicion])
REFERENCES [dbo].[tcondicion_vida] ([cod_condicion]); ALTER TABLE [dbo].[di_col] CHECK CONSTRAINT [fk_di_col_tcondicion_vida];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col]  WITH CHECK ADD  CONSTRAINT [fk_di_col_tparentesco] FOREIGN KEY([cod_parentesco])
REFERENCES [dbo].[tparentesco] ([cod_parentesco]); ALTER TABLE [dbo].[di_col] CHECK CONSTRAINT [fk_di_col_tparentesco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_analisis]  WITH CHECK ADD  CONSTRAINT [fk_di_col_analisis_di_col] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[di_col_analisis] CHECK CONSTRAINT [fk_di_col_analisis_di_col];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_benef]  WITH CHECK ADD  CONSTRAINT [fk_di_col_benef_di_col] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[di_col_benef] CHECK CONSTRAINT [fk_di_col_benef_di_col];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_benef_historico]  WITH CHECK ADD  CONSTRAINT [FK__di_col_be__cod_e__2C2A078D] FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]); ALTER TABLE [dbo].[di_col_benef_historico] CHECK CONSTRAINT [FK__di_col_be__cod_e__2C2A078D];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_benef_historico]  WITH CHECK ADD  CONSTRAINT [fk_di_col_benef_historico_di_col] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[di_col_benef_historico] CHECK CONSTRAINT [fk_di_col_benef_historico_di_col];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_benef_historico]  WITH CHECK ADD  CONSTRAINT [fk_di_col_benef_historico_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[di_col_benef_historico] CHECK CONSTRAINT [fk_di_col_benef_historico_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_benef_historico_wkf]  WITH CHECK ADD  CONSTRAINT [fk_di_col_benef_historico_wkf_cod_usuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[di_col_benef_historico_wkf] CHECK CONSTRAINT [fk_di_col_benef_historico_wkf_cod_usuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_benef_historico_wkf]  WITH CHECK ADD  CONSTRAINT [fk_di_col_benef_historico_wkf_di_col_wkf] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col_wkf] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[di_col_benef_historico_wkf] CHECK CONSTRAINT [fk_di_col_benef_historico_wkf_di_col_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_benef_historico_wkf]  WITH CHECK ADD  CONSTRAINT [fk_di_col_benef_historico_wkf_testado_benef] FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]); ALTER TABLE [dbo].[di_col_benef_historico_wkf] CHECK CONSTRAINT [fk_di_col_benef_historico_wkf_testado_benef];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_cober]  WITH CHECK ADD  CONSTRAINT [fk_di_col_cober_di_col] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[di_col_cober] CHECK CONSTRAINT [fk_di_col_cober_di_col];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_cober_ext_des_reas]  WITH CHECK ADD  CONSTRAINT [fk_di_col_cober_ext_des_reas_pv_hea] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_col_cober_ext_des_reas] CHECK CONSTRAINT [fk_di_col_cober_ext_des_reas_pv_hea];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_cober_reas]  WITH NOCHECK ADD  CONSTRAINT [fk_di_col_cober_reas_di_col_cober] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente], [cod_ramo_tec], [cod_subramo_tec], [cod_riesgo], [ind_riesgo], [id_pv_fact])
REFERENCES [dbo].[di_col_cober] ([id_pv_cero], [nro_aseg], [nro_pariente], [cod_ramo_tec], [cod_subramo_tec], [cod_riesgo], [ind_riesgo], [id_pv_fact]); ALTER TABLE [dbo].[di_col_cober_reas] NOCHECK CONSTRAINT [fk_di_col_cober_reas_di_col_cober];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_cober_ret_reas]  WITH NOCHECK ADD  CONSTRAINT [fk_di_col_cober_ret_reas_di_col_cober_ret] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente], [cod_ramo_tec], [cod_subramo_tec], [cod_riesgo], [ind_riesgo], [id_pv_fact], [aaaammdd])
REFERENCES [dbo].[di_col_cober_ret] ([id_pv_cero], [nro_aseg], [nro_pariente], [cod_ramo_tec], [cod_subramo_tec], [cod_riesgo], [ind_riesgo], [id_pv_fact], [aaaammdd]); ALTER TABLE [dbo].[di_col_cober_ret_reas] NOCHECK CONSTRAINT [fk_di_col_cober_ret_reas_di_col_cober_ret];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_contributorio]  WITH CHECK ADD  CONSTRAINT [fk_di_col_contributorio_pv_hea] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_col_contributorio] CHECK CONSTRAINT [fk_di_col_contributorio_pv_hea];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_contributorio_wkf]  WITH CHECK ADD  CONSTRAINT [fk_di_col_contributorio_wkf_pv] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_col_contributorio_wkf] CHECK CONSTRAINT [fk_di_col_contributorio_wkf_pv];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_exclus_diag_gm]  WITH CHECK ADD  CONSTRAINT [fk_di_col_exclus_diag_gm_pv_he] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_col_exclus_diag_gm] CHECK CONSTRAINT [fk_di_col_exclus_diag_gm_pv_he];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_fact]  WITH CHECK ADD  CONSTRAINT [fk_di_col_fact_di_col] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[di_col_fact] CHECK CONSTRAINT [fk_di_col_fact_di_col];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_pagador_ramo]  WITH CHECK ADD  CONSTRAINT [fk_di_col_pagador_ramo_pv_head] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_col_pagador_ramo] CHECK CONSTRAINT [fk_di_col_pagador_ramo_pv_head];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_persona_texto]  WITH CHECK ADD  CONSTRAINT [fk_di_col_persona_texto_pv_hea] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_col_persona_texto] CHECK CONSTRAINT [fk_di_col_persona_texto_pv_hea];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_col_preexistencia]  WITH CHECK ADD  CONSTRAINT [fk_di_col_preexistencia_di_col] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[di_col_preexistencia] CHECK CONSTRAINT [fk_di_col_preexistencia_di_col];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_datos] CHECK CONSTRAINT [fk_di_datos_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_ag]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_ag_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_datos_ag] CHECK CONSTRAINT [fk_di_datos_ag_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_tcarroceria] FOREIGN KEY([cod_carroceria])
REFERENCES [dbo].[tcarroceria] ([cod_carroceria]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_tcarroceria];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_tcod_unif_au] FOREIGN KEY([cod_unif])
REFERENCES [dbo].[tcod_unif_au] ([cod_unif]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_tcod_unif_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_tcolor_au] FOREIGN KEY([cod_color])
REFERENCES [dbo].[tcolor_au] ([cod_color]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_tcolor_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_tcorrela_au] FOREIGN KEY([cod_unif], [cod_tarifa], [cod_correla])
REFERENCES [dbo].[tcorrela_au] ([cod_unif], [cod_tarifa], [cod_correla]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_tcorrela_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_tdestino_veh] FOREIGN KEY([cod_destino])
REFERENCES [dbo].[tdestino_veh] ([cod_destino]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_tdestino_veh];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_tmodelo] FOREIGN KEY([cod_marca], [cod_modelo])
REFERENCES [dbo].[tmodelo] ([cod_marca], [cod_modelo]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_tmodelo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_ttipo_veh] FOREIGN KEY([cod_tipo_veh])
REFERENCES [dbo].[ttipo_veh] ([cod_tipo_veh]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_ttipo_veh];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_au]  WITH CHECK ADD  CONSTRAINT [fk_di_datos_au_ttransmision_au] FOREIGN KEY([cod_transmision])
REFERENCES [dbo].[ttransmision_au] ([cod_transmision]); ALTER TABLE [dbo].[di_datos_au] CHECK CONSTRAINT [fk_di_datos_au_ttransmision_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_varios]  WITH NOCHECK ADD  CONSTRAINT [fk_di_datos_varios_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_datos_varios] NOCHECK CONSTRAINT [fk_di_datos_varios_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_datos_varios]  WITH NOCHECK ADD  CONSTRAINT [fk_di_datos_varios_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[di_datos_varios] NOCHECK CONSTRAINT [fk_di_datos_varios_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_header]  WITH CHECK ADD  CONSTRAINT [fk_di_header_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[di_header] CHECK CONSTRAINT [fk_di_header_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_header]  WITH CHECK ADD  CONSTRAINT [fk_di_header_maseg_header__seg] FOREIGN KEY([cod_aseg_seg_nivel])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[di_header] CHECK CONSTRAINT [fk_di_header_maseg_header__seg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_header]  WITH CHECK ADD  CONSTRAINT [fk_di_header_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[di_header] CHECK CONSTRAINT [fk_di_header_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_header_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_header_coas_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_header_coas] CHECK CONSTRAINT [fk_di_header_coas_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_iso_respuesta]  WITH NOCHECK ADD  CONSTRAINT [fk_di_iso_respuesta_di_preguntas_iso_plan] FOREIGN KEY([id_pv], [cod_item], [cod_ramo], [cod_subramo], [cod_producto], [cod_tarifa], [cod_item_pregunta])
REFERENCES [dbo].[di_preguntas_iso_plan] ([id_pv], [cod_item], [cod_ramo], [cod_subramo], [cod_producto], [cod_tarifa], [cod_pregunta]); ALTER TABLE [dbo].[di_iso_respuesta] NOCHECK CONSTRAINT [fk_di_iso_respuesta_di_preguntas_iso_plan];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_iso_respuesta_concepto]  WITH CHECK ADD  CONSTRAINT [fk_di_iso_respuesta_concepto_di_iso_respuesta] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_ramo], [cod_subramo], [cod_producto], [cod_tarifa], [cod_item_pregunta])
REFERENCES [dbo].[di_iso_respuesta] ([id_pv], [cod_item], [cod_ind_cob], [cod_ramo], [cod_subramo], [cod_producto], [cod_tarifa], [cod_item_pregunta]); ALTER TABLE [dbo].[di_iso_respuesta_concepto] CHECK CONSTRAINT [fk_di_iso_respuesta_concepto_di_iso_respuesta];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_pagador_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_pagador_coas_di_pagador] FOREIGN KEY([id_pv], [cod_item], [cod_ind_cob], [cod_ind_pagador])
REFERENCES [dbo].[di_pagador] ([id_pv], [cod_item], [cod_ind_cob], [cod_ind_pagador]); ALTER TABLE [dbo].[di_pagador_coas] CHECK CONSTRAINT [fk_di_pagador_coas_di_pagador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_reas]  WITH CHECK ADD  CONSTRAINT [fk_di_reas_tuso_inmueble] FOREIGN KEY([cod_uso])
REFERENCES [dbo].[tuso_inmueble] ([cod_uso]); ALTER TABLE [dbo].[di_reas] CHECK CONSTRAINT [fk_di_reas_tuso_inmueble];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_reas_deduc]  WITH CHECK ADD  CONSTRAINT [fk_di_reas_deduc_di_reas] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_reas] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_reas_deduc] CHECK CONSTRAINT [fk_di_reas_deduc_di_reas];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_reas_deduc_coas]  WITH CHECK ADD  CONSTRAINT [fk_di_reas_deduc_coas_di_reas_deduc] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_reas_deduc] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_reas_deduc_coas] CHECK CONSTRAINT [fk_di_reas_deduc_coas_di_reas_deduc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_reas_wkf]  WITH CHECK ADD  CONSTRAINT [fk_di_reas_wkf_tuso_inmueble] FOREIGN KEY([cod_uso])
REFERENCES [dbo].[tuso_inmueble] ([cod_uso]); ALTER TABLE [dbo].[di_reas_wkf] CHECK CONSTRAINT [fk_di_reas_wkf_tuso_inmueble];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_recdesc]  WITH CHECK ADD  CONSTRAINT [fk_di_recdesc_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_recdesc] CHECK CONSTRAINT [fk_di_recdesc_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_sumas_aseg_au]  WITH CHECK ADD  CONSTRAINT [fk_di_sumas_aseg_au_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_sumas_aseg_au] CHECK CONSTRAINT [fk_di_sumas_aseg_au_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[di_texto]  WITH CHECK ADD  CONSTRAINT [fk_di_texto_di_header] FOREIGN KEY([id_pv], [cod_item])
REFERENCES [dbo].[di_header] ([id_pv], [cod_item]); ALTER TABLE [dbo].[di_texto] CHECK CONSTRAINT [fk_di_texto_di_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[dyg_prueba_det_mvc]  WITH CHECK ADD  CONSTRAINT [fk_dyg_prueba_det_mvc_dyg_prue] FOREIGN KEY([codigo_head])
REFERENCES [dbo].[dyg_prueba_mvc] ([codigo]); ALTER TABLE [dbo].[dyg_prueba_det_mvc] CHECK CONSTRAINT [fk_dyg_prueba_det_mvc_dyg_prue];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_auto_terror]  WITH CHECK ADD  CONSTRAINT [fk_estim_auto_terror_tcarrocer] FOREIGN KEY([cod_carroceria])
REFERENCES [dbo].[tcarroceria] ([cod_carroceria]); ALTER TABLE [dbo].[estim_auto_terror] CHECK CONSTRAINT [fk_estim_auto_terror_tcarrocer];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_auto_terror]  WITH CHECK ADD  CONSTRAINT [fk_estim_auto_terror_tcolor_au] FOREIGN KEY([cod_color])
REFERENCES [dbo].[tcolor_au] ([cod_color]); ALTER TABLE [dbo].[estim_auto_terror] CHECK CONSTRAINT [fk_estim_auto_terror_tcolor_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_auto_terror]  WITH CHECK ADD  CONSTRAINT [fk_estim_auto_terror_tdestino_] FOREIGN KEY([cod_destino])
REFERENCES [dbo].[tdestino_veh] ([cod_destino]); ALTER TABLE [dbo].[estim_auto_terror] CHECK CONSTRAINT [fk_estim_auto_terror_tdestino_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_auto_terror]  WITH CHECK ADD  CONSTRAINT [fk_estim_auto_terror_ttipo_veh] FOREIGN KEY([cod_tipo_veh])
REFERENCES [dbo].[ttipo_veh] ([cod_tipo_veh]); ALTER TABLE [dbo].[estim_auto_terror] CHECK CONSTRAINT [fk_estim_auto_terror_ttipo_veh];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_header]  WITH CHECK ADD  CONSTRAINT [fk_estim_header_tpais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[estim_header] CHECK CONSTRAINT [fk_estim_header_tpais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_header]  WITH CHECK ADD  CONSTRAINT [fk_estim_header_tzona_dir] FOREIGN KEY([cod_dpto], [cod_municipio], [cod_zona_dir], [cod_pais])
REFERENCES [dbo].[tzona_dir] ([cod_dpto], [cod_municipio], [cod_zona_dir], [cod_pais]); ALTER TABLE [dbo].[estim_header] CHECK CONSTRAINT [fk_estim_header_tzona_dir];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_header_bitacora]  WITH CHECK ADD  CONSTRAINT [fk_estim_header_bitacora_tgestion_aplicada_stro] FOREIGN KEY([cod_gestion_aplicada])
REFERENCES [dbo].[tgestion_aplicada_stro] ([cod_gestion_aplicada]); ALTER TABLE [dbo].[estim_header_bitacora] CHECK CONSTRAINT [fk_estim_header_bitacora_tgestion_aplicada_stro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_header_bitacora]  WITH CHECK ADD  CONSTRAINT [fk_estim_header_bitacora_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[estim_header_bitacora] CHECK CONSTRAINT [fk_estim_header_bitacora_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_header_bitacora_wkf]  WITH CHECK ADD  CONSTRAINT [fk_estim_header_bitacora_wkf_tgestion_aplicada_stro] FOREIGN KEY([cod_gestion_aplicada])
REFERENCES [dbo].[tgestion_aplicada_stro] ([cod_gestion_aplicada]); ALTER TABLE [dbo].[estim_header_bitacora_wkf] CHECK CONSTRAINT [fk_estim_header_bitacora_wkf_tgestion_aplicada_stro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_header_bitacora_wkf]  WITH CHECK ADD  CONSTRAINT [fk_estim_header_bitacora_wkf_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[estim_header_bitacora_wkf] CHECK CONSTRAINT [fk_estim_header_bitacora_wkf_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_header_datos_ag]  WITH CHECK ADD  CONSTRAINT [fk_estim_header_datos_ag_tmuni] FOREIGN KEY([cod_pais], [cod_dpto], [cod_municipio])
REFERENCES [dbo].[tmunicipio] ([cod_pais], [cod_dpto], [cod_municipio]); ALTER TABLE [dbo].[estim_header_datos_ag] CHECK CONSTRAINT [fk_estim_header_datos_ag_tmuni];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_importe]  WITH NOCHECK ADD  CONSTRAINT [fk_estim_importe_estim_header] FOREIGN KEY([id_stro], [id_substro], [cod_item], [cod_ind_cob], [cod_tercero], [cod_moneda])
REFERENCES [dbo].[estim_header] ([id_stro], [id_substro], [cod_item], [cod_ind_cob], [cod_tercero], [cod_moneda]); ALTER TABLE [dbo].[estim_importe] NOCHECK CONSTRAINT [fk_estim_importe_estim_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[estim_importe_coas]  WITH CHECK ADD  CONSTRAINT [fk_estim_importe_coas_estim_importe] FOREIGN KEY([id_stro], [id_substro], [cod_item], [cod_ind_cob], [cod_tercero], [cod_moneda], [cod_estim], [nro_correla_estim])
REFERENCES [dbo].[estim_importe] ([id_stro], [id_substro], [cod_item], [cod_ind_cob], [cod_tercero], [cod_moneda], [cod_estim], [nro_correla_estim]); ALTER TABLE [dbo].[estim_importe_coas] CHECK CONSTRAINT [fk_estim_importe_coas_estim_importe];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[fac_elect_relacion]  WITH CHECK ADD  CONSTRAINT [fk_fac_elect_relacion_fac_electronicas] FOREIGN KEY([id_documento])
REFERENCES [dbo].[fac_electronicas] ([id_documento]); ALTER TABLE [dbo].[fac_elect_relacion] CHECK CONSTRAINT [fk_fac_elect_relacion_fac_electronicas];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[fac_elect_relacion]  WITH CHECK ADD  CONSTRAINT [fk_fac_elect_relacion_modulo_facturacion] FOREIGN KEY([cod_modulo_fact])
REFERENCES [dbo].[modulo_facturacion] ([cod_modulo]); ALTER TABLE [dbo].[fac_elect_relacion] CHECK CONSTRAINT [fk_fac_elect_relacion_modulo_facturacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[formula_asiento_act_fijo]  WITH CHECK ADD  CONSTRAINT [fk_formula_asiento_act_fijo_param_asiento_activo_fijo] FOREIGN KEY([cod_param_asiento_activo_fijo])
REFERENCES [dbo].[param_asiento_activo_fijo] ([cod_param_asiento_activo_fijo]); ALTER TABLE [dbo].[formula_asiento_act_fijo] CHECK CONSTRAINT [fk_formula_asiento_act_fijo_param_asiento_activo_fijo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_aut_incremen_01] FOREIGN KEY([cod_usuario_solic])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos] CHECK CONSTRAINT [fk_frm_sarlaft_aut_incremen_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_aut_incremen_02] FOREIGN KEY([cod_tipo_persona])
REFERENCES [dbo].[ttipo_persona] ([cod_tipo_persona]); ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos] CHECK CONSTRAINT [fk_frm_sarlaft_aut_incremen_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_aut_incremen_03] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos] CHECK CONSTRAINT [fk_frm_sarlaft_aut_incremen_03];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_aut_incrementos] FOREIGN KEY([cod_usuario_autoriza])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[frm_sarlaft_aut_incrementos] CHECK CONSTRAINT [fk_frm_sarlaft_aut_incrementos];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_autoriza]  WITH NOCHECK ADD  CONSTRAINT [fk_frm_sarlaft_autoriza_mperso] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[frm_sarlaft_autoriza] NOCHECK CONSTRAINT [fk_frm_sarlaft_autoriza_mperso];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_autoriza]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_autoriza_tlst_rg] FOREIGN KEY([cod_lista])
REFERENCES [dbo].[tlst_rg] ([cod_lista]); ALTER TABLE [dbo].[frm_sarlaft_autoriza] CHECK CONSTRAINT [fk_frm_sarlaft_autoriza_tlst_rg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_autoriza]  WITH NOCHECK ADD  CONSTRAINT [fk_frm_sarlaft_autoriza_tsarla] FOREIGN KEY([cod_motivo_autoriza])
REFERENCES [dbo].[tlst_rg_motivos_autoriza] ([cod_motivo_autoriza]); ALTER TABLE [dbo].[frm_sarlaft_autoriza] NOCHECK CONSTRAINT [fk_frm_sarlaft_autoriza_tsarla];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_autoriza]  WITH NOCHECK ADD  CONSTRAINT [fk_frm_sarlaft_autoriza_tsubmodulo_sistema] FOREIGN KEY([cod_modulo], [cod_submodulo])
REFERENCES [dbo].[tsubmodulo_sistema] ([cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[frm_sarlaft_autoriza] NOCHECK CONSTRAINT [fk_frm_sarlaft_autoriza_tsubmodulo_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_autoriza]  WITH NOCHECK ADD  CONSTRAINT [fk_frm_sarlaft_autoriza_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[frm_sarlaft_autoriza] NOCHECK CONSTRAINT [fk_frm_sarlaft_autoriza_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_autoriza]  WITH NOCHECK ADD  CONSTRAINT [fk_frm_sarlaft_autoriza_ttipo_] FOREIGN KEY([cod_tipo_doc])
REFERENCES [dbo].[ttipo_doc] ([cod_tipo_doc]); ALTER TABLE [dbo].[frm_sarlaft_autoriza] NOCHECK CONSTRAINT [fk_frm_sarlaft_autoriza_ttipo_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_autoriza]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_autoriza_tusuario__solicita] FOREIGN KEY([usuario_solicita])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[frm_sarlaft_autoriza] CHECK CONSTRAINT [fk_frm_sarlaft_autoriza_tusuario__solicita];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_detalle]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_detalle_mperson] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[frm_sarlaft_detalle] CHECK CONSTRAINT [fk_frm_sarlaft_detalle_mperson];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_detalle]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_detalle_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[frm_sarlaft_detalle] CHECK CONSTRAINT [fk_frm_sarlaft_detalle_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[frm_sarlaft_detalle]  WITH CHECK ADD  CONSTRAINT [fk_frm_sarlaft_detalle_tusuari] FOREIGN KEY([cod_usuario_sise])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[frm_sarlaft_detalle] CHECK CONSTRAINT [fk_frm_sarlaft_detalle_tusuari];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[incidents_panel_detail]  WITH CHECK ADD FOREIGN KEY([metodo])
REFERENCES [dbo].[httpmethod] ([id]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[incidents_panel_detail]  WITH CHECK ADD FOREIGN KEY([metodo])
REFERENCES [dbo].[httpmethod] ([id]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[incidents_panel_detail]  WITH CHECK ADD FOREIGN KEY([metodo])
REFERENCES [dbo].[httpmethod] ([id]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[incidents_panel_detail]  WITH CHECK ADD FOREIGN KEY([metodo])
REFERENCES [dbo].[httpmethod] ([id]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[incidents_panel_detail]  WITH CHECK ADD FOREIGN KEY([id])
REFERENCES [dbo].[incidents_panel_header] ([id]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[incidents_panel_detail]  WITH CHECK ADD FOREIGN KEY([id])
REFERENCES [dbo].[incidents_panel_header] ([id]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[incidents_panel_detail]  WITH CHECK ADD FOREIGN KEY([id])
REFERENCES [dbo].[incidents_panel_header] ([id]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[interface_mensaje]  WITH CHECK ADD  CONSTRAINT [fk_interface_mensaje_cod_usuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[interface_mensaje] CHECK CONSTRAINT [fk_interface_mensaje_cod_usuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[interface_mensaje]  WITH CHECK ADD  CONSTRAINT [fk_interface_mensaje_id_interface_header] FOREIGN KEY([id_interface_header])
REFERENCES [dbo].[interface_header] ([id]); ALTER TABLE [dbo].[interface_mensaje] CHECK CONSTRAINT [fk_interface_mensaje_id_interface_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[interface_monitor_log]  WITH CHECK ADD  CONSTRAINT [fk_interface_monitor_log_id_estado] FOREIGN KEY([id_interface_estado])
REFERENCES [dbo].[interface_estado] ([id]); ALTER TABLE [dbo].[interface_monitor_log] CHECK CONSTRAINT [fk_interface_monitor_log_id_estado];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[interface_monitor_log]  WITH CHECK ADD  CONSTRAINT [fk_interface_monitor_log_id_msje] FOREIGN KEY([id_interface_mensaje])
REFERENCES [dbo].[interface_mensaje] ([id]); ALTER TABLE [dbo].[interface_monitor_log] CHECK CONSTRAINT [fk_interface_monitor_log_id_msje];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[lst_rg_header]  WITH NOCHECK ADD  CONSTRAINT [fk_lst_rg_header_tpais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[lst_rg_header] NOCHECK CONSTRAINT [fk_lst_rg_header_tpais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[lst_rg_header]  WITH NOCHECK ADD  CONSTRAINT [fk_lst_rg_header_ttipo_doc] FOREIGN KEY([tipo_doc])
REFERENCES [dbo].[ttipo_doc] ([cod_tipo_doc]); ALTER TABLE [dbo].[lst_rg_header] NOCHECK CONSTRAINT [fk_lst_rg_header_ttipo_doc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[lst_rg_hist_personas]  WITH CHECK ADD  CONSTRAINT [fk_lst_rg_hist_personas_tlst_r] FOREIGN KEY([cod_operacion])
REFERENCES [dbo].[tlst_rg_tipo_operaciones] ([cod_operacion]); ALTER TABLE [dbo].[lst_rg_hist_personas] CHECK CONSTRAINT [fk_lst_rg_hist_personas_tlst_r];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[lst_rg_hist_personas]  WITH CHECK ADD  CONSTRAINT [fk_lst_rg_hist_personas_tsubmo] FOREIGN KEY([cod_modulo], [cod_submodulo])
REFERENCES [dbo].[tsubmodulo_sistema] ([cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[lst_rg_hist_personas] CHECK CONSTRAINT [fk_lst_rg_hist_personas_tsubmo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[lst_rg_hist_personas]  WITH CHECK ADD  CONSTRAINT [fk_lst_rg_hist_personas_ttipo_] FOREIGN KEY([cod_tipo_doc])
REFERENCES [dbo].[ttipo_doc] ([cod_tipo_doc]); ALTER TABLE [dbo].[lst_rg_hist_personas] CHECK CONSTRAINT [fk_lst_rg_hist_personas_ttipo_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[lst_rg_personas]  WITH CHECK ADD  CONSTRAINT [fk_lst_rg_personas_lst_rg_head] FOREIGN KEY([tipo_doc], [nro_doc_persona])
REFERENCES [dbo].[lst_rg_header] ([tipo_doc], [nro_doc_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[lst_rg_personas] CHECK CONSTRAINT [fk_lst_rg_personas_lst_rg_head];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[lst_rg_personas]  WITH CHECK ADD  CONSTRAINT [fk_lst_rg_personas_tlst_rg] FOREIGN KEY([cod_lista])
REFERENCES [dbo].[tlst_rg] ([cod_lista]); ALTER TABLE [dbo].[lst_rg_personas] CHECK CONSTRAINT [fk_lst_rg_personas_tlst_rg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente]  WITH CHECK ADD  CONSTRAINT [fk_magente_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[magente] CHECK CONSTRAINT [fk_magente_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente]  WITH CHECK ADD  CONSTRAINT [fk_magente_tgrupo] FOREIGN KEY([cod_tipo_grupo], [cod_grupo])
REFERENCES [dbo].[tgrupo] ([cod_tipo_grupo], [cod_grupo]); ALTER TABLE [dbo].[magente] CHECK CONSTRAINT [fk_magente_tgrupo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente]  WITH CHECK ADD  CONSTRAINT [fk_magente_tsuc] FOREIGN KEY([cod_suc_pago])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[magente] CHECK CONSTRAINT [fk_magente_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente]  WITH CHECK ADD  CONSTRAINT [fk_magente_ttipo_agente] FOREIGN KEY([cod_tipo_agente])
REFERENCES [dbo].[ttipo_agente] ([cod_tipo_agente]); ALTER TABLE [dbo].[magente] CHECK CONSTRAINT [fk_magente_ttipo_agente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_cobrador]  WITH CHECK ADD  CONSTRAINT [fk_magente_cobrador_mcobrador] FOREIGN KEY([cod_cobrador])
REFERENCES [dbo].[mcobrador] ([cod_cobrador]); ALTER TABLE [dbo].[magente_cobrador] CHECK CONSTRAINT [fk_magente_cobrador_mcobrador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_comision]  WITH CHECK ADD  CONSTRAINT [fk_magente_comision_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[magente_comision] CHECK CONSTRAINT [fk_magente_comision_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_comision]  WITH CHECK ADD  CONSTRAINT [fk_magente_comision_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[magente_comision] CHECK CONSTRAINT [fk_magente_comision_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_comision]  WITH CHECK ADD  CONSTRAINT [fk_magente_comision_ttipo_c_01] FOREIGN KEY([cod_calc_comis_extra])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[magente_comision] CHECK CONSTRAINT [fk_magente_comision_ttipo_c_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_comision]  WITH CHECK ADD  CONSTRAINT [fk_magente_comision_ttipo_c_02] FOREIGN KEY([cod_calc_comis_cob])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[magente_comision] CHECK CONSTRAINT [fk_magente_comision_ttipo_c_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_comision]  WITH CHECK ADD  CONSTRAINT [fk_magente_comision_ttipo_calc] FOREIGN KEY([cod_calc_comis_normal])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[magente_comision] CHECK CONSTRAINT [fk_magente_comision_ttipo_calc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_det_comis]  WITH CHECK ADD  CONSTRAINT [fk_magente_det_comis_magente_h] FOREIGN KEY([id_magente_comis])
REFERENCES [dbo].[magente_header_comis] ([id_magente_comis]); ALTER TABLE [dbo].[magente_det_comis] CHECK CONSTRAINT [fk_magente_det_comis_magente_h];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_organizador]  WITH CHECK ADD  CONSTRAINT [fk_magente_organizador_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[magente_organizador] CHECK CONSTRAINT [fk_magente_organizador_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_producto]  WITH CHECK ADD  CONSTRAINT [fk_magente_producto_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[magente_producto] CHECK CONSTRAINT [fk_magente_producto_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_ramo]  WITH CHECK ADD  CONSTRAINT [fk_magente_ramo_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[magente_ramo] CHECK CONSTRAINT [fk_magente_ramo_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_ramo]  WITH CHECK ADD  CONSTRAINT [fk_magente_ramo_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[magente_ramo] CHECK CONSTRAINT [fk_magente_ramo_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[magente_saldo]  WITH CHECK ADD  CONSTRAINT [fk_magente_saldo_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[magente_saldo] CHECK CONSTRAINT [fk_magente_saldo_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_conducto]  WITH CHECK ADD  CONSTRAINT [fk_maseg_conducto_cod_aseg] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[maseg_conducto] CHECK CONSTRAINT [fk_maseg_conducto_cod_aseg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_conducto]  WITH CHECK ADD  CONSTRAINT [fk_maseg_conducto_tbanco] FOREIGN KEY([cod_banco_emisor_tarj])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[maseg_conducto] CHECK CONSTRAINT [fk_maseg_conducto_tbanco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_conducto]  WITH CHECK ADD  CONSTRAINT [fk_maseg_conducto_tconducto] FOREIGN KEY([cod_conducto])
REFERENCES [dbo].[tconducto] ([cod_conducto]); ALTER TABLE [dbo].[maseg_conducto] CHECK CONSTRAINT [fk_maseg_conducto_tconducto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_deporte]  WITH CHECK ADD  CONSTRAINT [fk_maseg_deporte_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[maseg_deporte] CHECK CONSTRAINT [fk_maseg_deporte_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_deporte]  WITH CHECK ADD  CONSTRAINT [fk_maseg_deporte_tdeporte] FOREIGN KEY([cod_deporte])
REFERENCES [dbo].[tdeporte] ([cod_deporte]); ALTER TABLE [dbo].[maseg_deporte] CHECK CONSTRAINT [fk_maseg_deporte_tdeporte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_header]  WITH CHECK ADD  CONSTRAINT [fk_maseg_header_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[maseg_header] CHECK CONSTRAINT [fk_maseg_header_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_header]  WITH CHECK ADD  CONSTRAINT [fk_maseg_header_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[maseg_header] CHECK CONSTRAINT [fk_maseg_header_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_header]  WITH CHECK ADD  CONSTRAINT [fk_maseg_header_timportancia_a] FOREIGN KEY([cod_imp_aseg])
REFERENCES [dbo].[timportancia_aseg] ([cod_imp_aseg]); ALTER TABLE [dbo].[maseg_header] CHECK CONSTRAINT [fk_maseg_header_timportancia_a];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_header]  WITH NOCHECK ADD  CONSTRAINT [fk_maseg_header_ttipo_aseg] FOREIGN KEY([cod_tipo_aseg])
REFERENCES [dbo].[ttipo_aseg] ([cod_tipo_aseg]); ALTER TABLE [dbo].[maseg_header] NOCHECK CONSTRAINT [fk_maseg_header_ttipo_aseg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_header]  WITH CHECK ADD  CONSTRAINT [fk_maseg_header_ttipo_comprobante] FOREIGN KEY([cod_comprobante])
REFERENCES [dbo].[ttipo_comprobante] ([cod_comprobante]); ALTER TABLE [dbo].[maseg_header] CHECK CONSTRAINT [fk_maseg_header_ttipo_comprobante];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_junta]  WITH CHECK ADD  CONSTRAINT [maseg_junta$cons_247] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[maseg_junta] CHECK CONSTRAINT [maseg_junta$cons_247];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_prod]  WITH CHECK ADD  CONSTRAINT [fk_maseg_prod_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[maseg_prod] CHECK CONSTRAINT [fk_maseg_prod_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_prod]  WITH CHECK ADD  CONSTRAINT [fk_maseg_prod_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[maseg_prod] CHECK CONSTRAINT [fk_maseg_prod_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_prod]  WITH CHECK ADD  CONSTRAINT [fk_maseg_prod_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[maseg_prod] CHECK CONSTRAINT [fk_maseg_prod_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_vida]  WITH CHECK ADD  CONSTRAINT [fk_maseg_vida_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[maseg_vida] CHECK CONSTRAINT [fk_maseg_vida_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[maseg_vida]  WITH CHECK ADD  CONSTRAINT [fk_maseg_vida_trubro_vue] FOREIGN KEY([cod_rubro_vue])
REFERENCES [dbo].[trubro_vue] ([cod_rubro_vue]); ALTER TABLE [dbo].[maseg_vida] CHECK CONSTRAINT [fk_maseg_vida_trubro_vue];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mautoriz_pres]  WITH CHECK ADD  CONSTRAINT [fk_mautoriz_pres_mpres] FOREIGN KEY([cod_pres])
REFERENCES [dbo].[mpres] ([cod_pres]); ALTER TABLE [dbo].[mautoriz_pres] CHECK CONSTRAINT [fk_mautoriz_pres_mpres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mautoriz_pres]  WITH CHECK ADD  CONSTRAINT [fk_mautoriz_pres_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[mautoriz_pres] CHECK CONSTRAINT [fk_mautoriz_pres_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mc]  WITH CHECK ADD  CONSTRAINT [fk_mc_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mc] CHECK CONSTRAINT [fk_mc_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mc_agente]  WITH CHECK ADD  CONSTRAINT [fk_mc_agente_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[mc_agente] CHECK CONSTRAINT [fk_mc_agente_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mc_agente]  WITH CHECK ADD  CONSTRAINT [fk_mc_agente_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mc_agente] CHECK CONSTRAINT [fk_mc_agente_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD FOREIGN KEY([cod_suc_apertura_caja])
REFERENCES [dbo].[tsuc_apertura_caja] ([cod_suc_apertura_caja]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_mop] FOREIGN KEY([nro_op])
REFERENCES [dbo].[mop] ([nro_op]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_mop];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_recibo_header] FOREIGN KEY([nro_recibo])
REFERENCES [dbo].[recibo_header] ([nro_recibo]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_recibo_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tbanco] FOREIGN KEY([cod_bco_emisor])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tbanco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tbanco_egreso__emisor] FOREIGN KEY([id_bco_emisor])
REFERENCES [dbo].[tbanco_egreso] ([id_bco]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tbanco_egreso__emisor];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tbanco_egreso__receptor] FOREIGN KEY([id_bco_receptor])
REFERENCES [dbo].[tbanco_egreso] ([id_bco]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tbanco_egreso__receptor];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tcaja] FOREIGN KEY([cod_caja])
REFERENCES [dbo].[tcaja] ([cod_caja]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tcaja];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tconducto] FOREIGN KEY([cod_conducto])
REFERENCES [dbo].[tconducto] ([cod_conducto]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tconducto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tcta_cb] FOREIGN KEY([cod_cta_cb])
REFERENCES [dbo].[tcta_cb] ([cod_cta_cb]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tcta_cb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tvalor_suc] FOREIGN KEY([cod_valor], [cod_sucursal])
REFERENCES [dbo].[tvalor_suc] ([cod_valor], [cod_suc]); ALTER TABLE [dbo].[mcb] CHECK CONSTRAINT [fk_mcb_tvalor_suc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_op]  WITH CHECK ADD  CONSTRAINT [fk_mcb_op_tcta_cb] FOREIGN KEY([cod_cta_cb])
REFERENCES [dbo].[tcta_cb] ([cod_cta_cb]); ALTER TABLE [dbo].[mcb_op] CHECK CONSTRAINT [fk_mcb_op_tcta_cb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_op]  WITH CHECK ADD  CONSTRAINT [fk_mcb_op_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mcb_op] CHECK CONSTRAINT [fk_mcb_op_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_varios]  WITH CHECK ADD  CONSTRAINT [fk_mcb_varios_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[mcb_varios] CHECK CONSTRAINT [fk_mcb_varios_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_varios]  WITH CHECK ADD  CONSTRAINT [fk_mcb_varios_mcb] FOREIGN KEY([id_mcb])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[mcb_varios] CHECK CONSTRAINT [fk_mcb_varios_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_varios_wkf]  WITH CHECK ADD  CONSTRAINT [fk_mcb_varios_magente_wkf] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[mcb_varios_wkf] CHECK CONSTRAINT [fk_mcb_varios_magente_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_varios_wkf]  WITH CHECK ADD  CONSTRAINT [fk_mcb_varios_mcb_wkf] FOREIGN KEY([id_mcb])
REFERENCES [dbo].[mcb_wkf] ([id_mcb]); ALTER TABLE [dbo].[mcb_varios_wkf] CHECK CONSTRAINT [fk_mcb_varios_mcb_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_wkf]  WITH CHECK ADD  CONSTRAINT [fk_mcb_mop_wkf] FOREIGN KEY([nro_op])
REFERENCES [dbo].[mop] ([nro_op]); ALTER TABLE [dbo].[mcb_wkf] CHECK CONSTRAINT [fk_mcb_mop_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_wkf]  WITH CHECK ADD  CONSTRAINT [fk_mcb_recibo_header_wkf] FOREIGN KEY([nro_recibo])
REFERENCES [dbo].[recibo_header_wkf] ([nro_recibo]); ALTER TABLE [dbo].[mcb_wkf] CHECK CONSTRAINT [fk_mcb_recibo_header_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_wkf]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tbanco_egreso__emisor_wkf] FOREIGN KEY([id_bco_emisor])
REFERENCES [dbo].[tbanco_egreso] ([id_bco]); ALTER TABLE [dbo].[mcb_wkf] CHECK CONSTRAINT [fk_mcb_tbanco_egreso__emisor_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_wkf]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tbanco_egreso__receptor_wkf] FOREIGN KEY([id_bco_receptor])
REFERENCES [dbo].[tbanco_egreso] ([id_bco]); ALTER TABLE [dbo].[mcb_wkf] CHECK CONSTRAINT [fk_mcb_tbanco_egreso__receptor_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcb_wkf]  WITH CHECK ADD  CONSTRAINT [fk_mcb_tbanco_wkf] FOREIGN KEY([cod_bco_emisor])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[mcb_wkf] CHECK CONSTRAINT [fk_mcb_tbanco_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcia]  WITH CHECK ADD  CONSTRAINT [fk_mcia_tpais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[mcia] CHECK CONSTRAINT [fk_mcia_tpais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcia]  WITH CHECK ADD  CONSTRAINT [fk_mcia_ttipo_dir] FOREIGN KEY([cod_tipo_dir])
REFERENCES [dbo].[ttipo_dir] ([cod_tipo_dir]); ALTER TABLE [dbo].[mcia] CHECK CONSTRAINT [fk_mcia_ttipo_dir];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcia]  WITH CHECK ADD  CONSTRAINT [fk_mcia_ttipo_telef] FOREIGN KEY([cod_tipo_telef])
REFERENCES [dbo].[ttipo_telef] ([cod_tipo_telef]); ALTER TABLE [dbo].[mcia] CHECK CONSTRAINT [fk_mcia_ttipo_telef];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcias_reas]  WITH CHECK ADD  CONSTRAINT [fk_mcias_reas_tpais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[mcias_reas] CHECK CONSTRAINT [fk_mcias_reas_tpais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcias_reas]  WITH CHECK ADD  CONSTRAINT [fk_mcias_reas_tregion_reas] FOREIGN KEY([cod_region])
REFERENCES [dbo].[tregion_reas] ([cod_region]); ALTER TABLE [dbo].[mcias_reas] CHECK CONSTRAINT [fk_mcias_reas_tregion_reas];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcias_reas_calificacion]  WITH CHECK ADD FOREIGN KEY([cod_cia_reas])
REFERENCES [dbo].[mcias_reas] ([cod_cia_reas]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcobrador]  WITH CHECK ADD  CONSTRAINT [fk_mcobrador_tsuc] FOREIGN KEY([cod_suc_pago])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[mcobrador] CHECK CONSTRAINT [fk_mcobrador_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcobrador_comision]  WITH CHECK ADD  CONSTRAINT [fk_mcobrador_comision_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[mcobrador_comision] CHECK CONSTRAINT [fk_mcobrador_comision_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcobrador_comision]  WITH CHECK ADD  CONSTRAINT [fk_mcobrador_comision_ttipo_01] FOREIGN KEY([cod_calc_comis_extra])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[mcobrador_comision] CHECK CONSTRAINT [fk_mcobrador_comision_ttipo_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcobrador_comision]  WITH CHECK ADD  CONSTRAINT [fk_mcobrador_comision_ttipo_02] FOREIGN KEY([cod_calc_comis_cob])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[mcobrador_comision] CHECK CONSTRAINT [fk_mcobrador_comision_ttipo_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcobrador_comision]  WITH CHECK ADD  CONSTRAINT [fk_mcobrador_comision_ttipo_ca] FOREIGN KEY([cod_calc_comis_normal])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[mcobrador_comision] CHECK CONSTRAINT [fk_mcobrador_comision_ttipo_ca];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcobrador_ramo]  WITH CHECK ADD  CONSTRAINT [fk_mcobrador_ramo_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[mcobrador_ramo] CHECK CONSTRAINT [fk_mcobrador_ramo_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcobrador_varios]  WITH CHECK ADD  CONSTRAINT [fk_mcobrador_varios_mcobrador] FOREIGN KEY([cod_cobrador])
REFERENCES [dbo].[mcobrador] ([cod_cobrador]); ALTER TABLE [dbo].[mcobrador_varios] CHECK CONSTRAINT [fk_mcobrador_varios_mcobrador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mconforme]  WITH CHECK ADD  CONSTRAINT [fk_mconforme_mcb] FOREIGN KEY([id_mcb])
REFERENCES [dbo].[mcb] ([id_mcb]); ALTER TABLE [dbo].[mconforme] CHECK CONSTRAINT [fk_mconforme_mcb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mconforme]  WITH CHECK ADD  CONSTRAINT [fk_mconforme_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mconforme] CHECK CONSTRAINT [fk_mconforme_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mcontrato_partc_util]  WITH CHECK ADD  CONSTRAINT [fk_mcontrato_partc_util_mcontr] FOREIGN KEY([id_contrato])
REFERENCES [dbo].[mcontrato] ([id_contrato]); ALTER TABLE [dbo].[mcontrato_partc_util] CHECK CONSTRAINT [fk_mcontrato_partc_util_mcontr];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia]  WITH CHECK ADD  CONSTRAINT [fk_cod_estado] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[testado_denuncia_ssf] ([cod_estado]); ALTER TABLE [dbo].[mdenuncia] CHECK CONSTRAINT [fk_cod_estado];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia]  WITH CHECK ADD  CONSTRAINT [fk_cod_factor_riesgo] FOREIGN KEY([cod_factor_riesgo])
REFERENCES [dbo].[tfactor_riesgo_ssf] ([cod_factor_riesgo]); ALTER TABLE [dbo].[mdenuncia] CHECK CONSTRAINT [fk_cod_factor_riesgo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia]  WITH CHECK ADD  CONSTRAINT [fk_cod_motivo_denuncia] FOREIGN KEY([cod_motivo_denuncia])
REFERENCES [dbo].[tmotivo_denuncia_ssf] ([cod_motivo_denuncia]); ALTER TABLE [dbo].[mdenuncia] CHECK CONSTRAINT [fk_cod_motivo_denuncia];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia]  WITH CHECK ADD  CONSTRAINT [fk_cod_resultado_resolucion] FOREIGN KEY([cod_resultado_resolucion])
REFERENCES [dbo].[tresultado_resolucion_ssf] ([cod_resultado_resolucion]); ALTER TABLE [dbo].[mdenuncia] CHECK CONSTRAINT [fk_cod_resultado_resolucion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia]  WITH CHECK ADD  CONSTRAINT [fk_cod_unidad_responsable] FOREIGN KEY([cod_unidad_responsable])
REFERENCES [dbo].[tunidad_responsable_ssf] ([cod_unidad_responsable]); ALTER TABLE [dbo].[mdenuncia] CHECK CONSTRAINT [fk_cod_unidad_responsable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia]  WITH CHECK ADD  CONSTRAINT [FK_nacionalidad] FOREIGN KEY([cod_nacionalidad])
REFERENCES [dbo].[tabreviatura_pais] ([cod_abreviatura_pais]); ALTER TABLE [dbo].[mdenuncia] CHECK CONSTRAINT [FK_nacionalidad];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia_bk]  WITH CHECK ADD  CONSTRAINT [fk_cod_estado1] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[testado_denuncia_ssf] ([cod_estado]); ALTER TABLE [dbo].[mdenuncia_bk] CHECK CONSTRAINT [fk_cod_estado1];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia_bk]  WITH CHECK ADD  CONSTRAINT [fk_cod_factor_riesgo1] FOREIGN KEY([cod_factor_riesgo])
REFERENCES [dbo].[tfactor_riesgo_ssf] ([cod_factor_riesgo]); ALTER TABLE [dbo].[mdenuncia_bk] CHECK CONSTRAINT [fk_cod_factor_riesgo1];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia_bk]  WITH CHECK ADD  CONSTRAINT [fk_cod_motivo_denuncia1] FOREIGN KEY([cod_motivo_denuncia])
REFERENCES [dbo].[tmotivo_denuncia_ssf] ([cod_motivo_denuncia]); ALTER TABLE [dbo].[mdenuncia_bk] CHECK CONSTRAINT [fk_cod_motivo_denuncia1];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia_bk]  WITH CHECK ADD  CONSTRAINT [fk_cod_resultado_resolucion1] FOREIGN KEY([cod_resultado_resolucion])
REFERENCES [dbo].[tresultado_resolucion_ssf] ([cod_resultado_resolucion]); ALTER TABLE [dbo].[mdenuncia_bk] CHECK CONSTRAINT [fk_cod_resultado_resolucion1];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia_bk]  WITH CHECK ADD  CONSTRAINT [fk_cod_unidad_responsable1] FOREIGN KEY([cod_unidad_responsable])
REFERENCES [dbo].[tunidad_responsable_ssf] ([cod_unidad_responsable]); ALTER TABLE [dbo].[mdenuncia_bk] CHECK CONSTRAINT [fk_cod_unidad_responsable1];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mdenuncia_bk]  WITH CHECK ADD  CONSTRAINT [FK_nacionalidad1] FOREIGN KEY([cod_nacionalidad])
REFERENCES [dbo].[tabreviatura_pais] ([cod_abreviatura_pais]); ALTER TABLE [dbo].[mdenuncia_bk] CHECK CONSTRAINT [FK_nacionalidad1];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[me]  WITH CHECK ADD  CONSTRAINT [fk_me_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[me] CHECK CONSTRAINT [fk_me_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[me_coas]  WITH CHECK ADD  CONSTRAINT [fk_me_coas_mcia] FOREIGN KEY([cod_cia])
REFERENCES [dbo].[mcia] ([cod_cia]); ALTER TABLE [dbo].[me_coas] CHECK CONSTRAINT [fk_me_coas_mcia];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[me_coas]  WITH CHECK ADD  CONSTRAINT [fk_me_coas_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[me_coas] CHECK CONSTRAINT [fk_me_coas_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[me_impuesto_grupo]  WITH CHECK ADD  CONSTRAINT [fk_me_impuesto_grupo_me] FOREIGN KEY([id_me])
REFERENCES [dbo].[me] ([id_me]); ALTER TABLE [dbo].[me_impuesto_grupo] CHECK CONSTRAINT [fk_me_impuesto_grupo_me];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[me_impuesto_grupo_res]  WITH CHECK ADD  CONSTRAINT [fk_me_impuesto_grupo_res_me] FOREIGN KEY([id_me])
REFERENCES [dbo].[me] ([id_me]); ALTER TABLE [dbo].[me_impuesto_grupo_res] CHECK CONSTRAINT [fk_me_impuesto_grupo_res_me];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mejec_venta]  WITH CHECK ADD  CONSTRAINT [fk_mejec_venta_mgerente] FOREIGN KEY([cod_gerente])
REFERENCES [dbo].[mgerente] ([cod_gerente]); ALTER TABLE [dbo].[mejec_venta] CHECK CONSTRAINT [fk_mejec_venta_mgerente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mgarante_cgarantia]  WITH CHECK ADD  CONSTRAINT [fk_mgarante_cgarantia_mgarante] FOREIGN KEY([id_garante])
REFERENCES [dbo].[mgarante] ([id_garante]); ALTER TABLE [dbo].[mgarante_cgarantia] CHECK CONSTRAINT [fk_mgarante_cgarantia_mgarante];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[minsp]  WITH CHECK ADD  CONSTRAINT [fk_minsp_testado_insp] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[testado_insp] ([cod_estado]); ALTER TABLE [dbo].[minsp] CHECK CONSTRAINT [fk_minsp_testado_insp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[minsp_di_cober]  WITH CHECK ADD  CONSTRAINT [fk_minsp_di_cober_minsp] FOREIGN KEY([id_insp])
REFERENCES [dbo].[minsp] ([id_insp]); ALTER TABLE [dbo].[minsp_di_cober] CHECK CONSTRAINT [fk_minsp_di_cober_minsp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[minsp_riesgos]  WITH CHECK ADD  CONSTRAINT [fk_minsp_riesgos_minsp] FOREIGN KEY([id_insp])
REFERENCES [dbo].[minsp] ([id_insp]); ALTER TABLE [dbo].[minsp_riesgos] CHECK CONSTRAINT [fk_minsp_riesgos_minsp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[minsp_riesgos]  WITH CHECK ADD  CONSTRAINT [fk_minsp_riesgos_testado_insp_] FOREIGN KEY([cod_estado_item])
REFERENCES [dbo].[testado_insp_item] ([cod_estado_item]); ALTER TABLE [dbo].[minsp_riesgos] CHECK CONSTRAINT [fk_minsp_riesgos_testado_insp_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[minsp_riesgos_texto]  WITH CHECK ADD  CONSTRAINT [fk_minsp_riesgos_texto_minsp_r] FOREIGN KEY([id_insp], [cod_item], [ind_insp_item], [cod_tipo_insp], [id_documento])
REFERENCES [dbo].[minsp_riesgos] ([id_insp], [cod_item], [ind_insp_item], [cod_tipo_insp], [id_documento]); ALTER TABLE [dbo].[minsp_riesgos_texto] CHECK CONSTRAINT [fk_minsp_riesgos_texto_minsp_r];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mlineas_contrato]  WITH CHECK ADD  CONSTRAINT [fk_mlineas_contrato_ttipo_cumu] FOREIGN KEY([cod_tipo_cumulo])
REFERENCES [dbo].[ttipo_cumulo] ([cod_tipo_cumulo]); ALTER TABLE [dbo].[mlineas_contrato] CHECK CONSTRAINT [fk_mlineas_contrato_ttipo_cumu];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mlineas_ret]  WITH CHECK ADD  CONSTRAINT [fk_mlineas_ret_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[mlineas_ret] CHECK CONSTRAINT [fk_mlineas_ret_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mlineas_ret]  WITH CHECK ADD  CONSTRAINT [fk_mlineas_ret_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[mlineas_ret] CHECK CONSTRAINT [fk_mlineas_ret_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[modelo_activo]  WITH CHECK ADD  CONSTRAINT [fk_marca_modelo_activo] FOREIGN KEY([cod_marca])
REFERENCES [dbo].[marca_activo] ([cod_marca]); ALTER TABLE [dbo].[modelo_activo] CHECK CONSTRAINT [fk_marca_modelo_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop]  WITH CHECK ADD  CONSTRAINT [fk_mop_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[mop] CHECK CONSTRAINT [fk_mop_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop]  WITH CHECK ADD  CONSTRAINT [fk_mop_tsector] FOREIGN KEY([cod_sector])
REFERENCES [dbo].[tsector] ([cod_sector]); ALTER TABLE [dbo].[mop] CHECK CONSTRAINT [fk_mop_tsector];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop]  WITH CHECK ADD  CONSTRAINT [fk_mop_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[mop] CHECK CONSTRAINT [fk_mop_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop]  WITH CHECK ADD  CONSTRAINT [fk_mop_ttipo_agente] FOREIGN KEY([cod_tipo_agente])
REFERENCES [dbo].[ttipo_agente] ([cod_tipo_agente]); ALTER TABLE [dbo].[mop] CHECK CONSTRAINT [fk_mop_ttipo_agente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop_comisiones]  WITH CHECK ADD  CONSTRAINT [fk_mop] FOREIGN KEY([nro_op])
REFERENCES [dbo].[mop] ([nro_op]); ALTER TABLE [dbo].[mop_comisiones] CHECK CONSTRAINT [fk_mop];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop_importe]  WITH CHECK ADD  CONSTRAINT [fk_mop_importe_mop] FOREIGN KEY([nro_op])
REFERENCES [dbo].[mop] ([nro_op]); ALTER TABLE [dbo].[mop_importe] CHECK CONSTRAINT [fk_mop_importe_mop];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop_importe]  WITH CHECK ADD  CONSTRAINT [fk_mop_importe_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mop_importe] CHECK CONSTRAINT [fk_mop_importe_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mop_texto]  WITH CHECK ADD  CONSTRAINT [fk_mop_texto_mop] FOREIGN KEY([nro_op])
REFERENCES [dbo].[mop] ([nro_op]); ALTER TABLE [dbo].[mop_texto] CHECK CONSTRAINT [fk_mop_texto_mop];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mov_automatico_endoso]  WITH CHECK ADD  CONSTRAINT [fk_mov_automatico_endoso_tmov_automatico] FOREIGN KEY([cod_movimiento])
REFERENCES [dbo].[tmov_automatico] ([cod_movimiento]); ALTER TABLE [dbo].[mov_automatico_endoso] CHECK CONSTRAINT [fk_mov_automatico_endoso_tmov_automatico];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mp]  WITH CHECK ADD  CONSTRAINT [fk_mp_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mp] CHECK CONSTRAINT [fk_mp_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mp_coas]  WITH CHECK ADD  CONSTRAINT [fk_mp_coas_mcia] FOREIGN KEY([cod_cia])
REFERENCES [dbo].[mcia] ([cod_cia]); ALTER TABLE [dbo].[mp_coas] CHECK CONSTRAINT [fk_mp_coas_mcia];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mp_coas]  WITH CHECK ADD  CONSTRAINT [fk_mp_coas_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mp_coas] CHECK CONSTRAINT [fk_mp_coas_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mp_impuesto_grupo_res]  WITH CHECK ADD  CONSTRAINT [fk_mp_impuesto_grupo_res_mp] FOREIGN KEY([id_mp])
REFERENCES [dbo].[mp] ([id_mp]); ALTER TABLE [dbo].[mp_impuesto_grupo_res] CHECK CONSTRAINT [fk_mp_impuesto_grupo_res_mp];
--USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_genero] FOREIGN KEY([txt_sexo])
--REFERENCES [dbo].[tgenero_vida] ([txt_desc]); ALTER TABLE [dbo].[mpersona] CHECK CONSTRAINT [fk_mpersona_genero];
--USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_test_civil] FOREIGN KEY([cod_est_civil])
--REFERENCES [dbo].[test_civil] ([cod_est_civil]); ALTER TABLE [dbo].[mpersona] CHECK CONSTRAINT [fk_mpersona_test_civil];
--USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_ttipo_doc] FOREIGN KEY([cod_tipo_doc])
--REFERENCES [dbo].[ttipo_doc] ([cod_tipo_doc]); ALTER TABLE [dbo].[mpersona] CHECK CONSTRAINT [fk_mpersona_ttipo_doc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_ttipo_iva] FOREIGN KEY([cod_tipo_iva])
REFERENCES [dbo].[ttipo_iva] ([cod_tipo_iva]); ALTER TABLE [dbo].[mpersona] CHECK CONSTRAINT [fk_mpersona_ttipo_iva];
--USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_ttipo_persona] FOREIGN KEY([cod_tipo_persona])
--REFERENCES [dbo].[ttipo_persona] ([cod_tipo_persona]); ALTER TABLE [dbo].[mpersona] CHECK CONSTRAINT [fk_mpersona_ttipo_persona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_actividad]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_actividad_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_actividad] CHECK CONSTRAINT [fk_mpersona_actividad_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_actividad]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_actividad_tabona] FOREIGN KEY([cod_abona])
REFERENCES [dbo].[tabona] ([cod_abona]); ALTER TABLE [dbo].[mpersona_actividad] CHECK CONSTRAINT [fk_mpersona_actividad_tabona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_actividad]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_actividad_tactivid] FOREIGN KEY([cod_actividad], [cod_dpto], [cod_munic])
REFERENCES [dbo].[tactividad] ([cod_actividad], [cod_dpto], [cod_munic]); ALTER TABLE [dbo].[mpersona_actividad] CHECK CONSTRAINT [fk_mpersona_actividad_tactivid];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_bitacora]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_bitacora_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_bitacora] CHECK CONSTRAINT [fk_mpersona_bitacora_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_ciiu]  WITH CHECK ADD  CONSTRAINT [FK_mpersona_ciiu_ciiu_p] FOREIGN KEY([cod_ciiu_principal])
REFERENCES [dbo].[tciiu] ([cod_ciiu]); ALTER TABLE [dbo].[mpersona_ciiu] CHECK CONSTRAINT [FK_mpersona_ciiu_ciiu_p];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_ciiu]  WITH CHECK ADD  CONSTRAINT [FK_mpersona_ciiu_per] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_ciiu] CHECK CONSTRAINT [FK_mpersona_ciiu_per];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_conducto]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_conducto_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_conducto] CHECK CONSTRAINT [fk_mpersona_conducto_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_conducto]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_conducto_tconducto] FOREIGN KEY([cod_conducto])
REFERENCES [dbo].[tconducto] ([cod_conducto]); ALTER TABLE [dbo].[mpersona_conducto] CHECK CONSTRAINT [fk_mpersona_conducto_tconducto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_cuentas_bancarias]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_cuentas_bancarias_] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_cuentas_bancarias] CHECK CONSTRAINT [fk_mpersona_cuentas_bancarias_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_cuentas_bancarias]  WITH NOCHECK ADD  CONSTRAINT [fk_mpersona_cuentas_bancarias_tbanco] FOREIGN KEY([cod_banco])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[mpersona_cuentas_bancarias] NOCHECK CONSTRAINT [fk_mpersona_cuentas_bancarias_tbanco];
--USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_cuentas_bancarias]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_cuentas_bancarias_tmoneda] FOREIGN KEY([cod_moneda])
--REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mpersona_cuentas_bancarias] CHECK CONSTRAINT [fk_mpersona_cuentas_bancarias_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_cuentas_bancarias]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_cuentas_bancarias_ttipo_pago] FOREIGN KEY([cod_tipo_pago])
REFERENCES [dbo].[ttipo_pago] ([cod_tipo_pago]); ALTER TABLE [dbo].[mpersona_cuentas_bancarias] CHECK CONSTRAINT [fk_mpersona_cuentas_bancarias_ttipo_pago];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_det]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_det_tcond_migratoria] FOREIGN KEY([cond_migratoria])
REFERENCES [dbo].[tcond_migratoria] ([cod_cond_migratoria]); ALTER TABLE [dbo].[mpersona_det] CHECK CONSTRAINT [fk_mpersona_det_tcond_migratoria];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_det]  WITH NOCHECK ADD  CONSTRAINT [fk_mpersona_det_tpais] FOREIGN KEY([otra_nac])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[mpersona_det] NOCHECK CONSTRAINT [fk_mpersona_det_tpais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_dir]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_dir_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
--ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_dir] CHECK CONSTRAINT [fk_mpersona_dir_mpersona];
--USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_dir]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_dir_ttipo_dir] FOREIGN KEY([cod_tipo_dir])
--REFERENCES [dbo].[ttipo_dir] ([cod_tipo_dir]); ALTER TABLE [dbo].[mpersona_dir] CHECK CONSTRAINT [fk_mpersona_dir_ttipo_dir];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_dir_electronica]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_dir_electronica_tt] FOREIGN KEY([cod_tipo_dir_elec])
REFERENCES [dbo].[ttipo_dir_electronica] ([cod_tipo_dir_elec]); ALTER TABLE [dbo].[mpersona_dir_electronica] CHECK CONSTRAINT [fk_mpersona_dir_electronica_tt];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_doc]  WITH NOCHECK ADD  CONSTRAINT [fk_mpersona_doc_tmunicipio] FOREIGN KEY([cod_pais], [cod_dpto], [cod_municipio])
REFERENCES [dbo].[tmunicipio] ([cod_pais], [cod_dpto], [cod_municipio]); ALTER TABLE [dbo].[mpersona_doc] NOCHECK CONSTRAINT [fk_mpersona_doc_tmunicipio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_estado_pld]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_estado_pld_testado_persona_pld] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[testado_persona_pld] ([cod_estado]); ALTER TABLE [dbo].[mpersona_estado_pld] CHECK CONSTRAINT [fk_mpersona_estado_pld_testado_persona_pld];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_estado_pld]  WITH NOCHECK ADD  CONSTRAINT [fk_mpersona_estado_pld_tusuario_modificacion] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[mpersona_estado_pld] CHECK CONSTRAINT [fk_mpersona_estado_pld_tusuario_modificacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_estado_pld]  WITH NOCHECK ADD  CONSTRAINT [fk_mpersona_estado_pldd_tusuario_creacion] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[mpersona_estado_pld] CHECK CONSTRAINT [fk_mpersona_estado_pldd_tusuario_creacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_exencion]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_exencion_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[mpersona_exencion] CHECK CONSTRAINT [fk_mpersona_exencion_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_impuesto]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_impuesto_tabona] FOREIGN KEY([cod_abona])
REFERENCES [dbo].[tabona] ([cod_abona]); ALTER TABLE [dbo].[mpersona_impuesto] CHECK CONSTRAINT [fk_mpersona_impuesto_tabona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_impuesto]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_impuesto_tcondicion_impuesto] FOREIGN KEY([cod_impuesto], [cod_condicion])
REFERENCES [dbo].[tcondicion_impuesto] ([cod_impuesto], [cod_condicion]); ALTER TABLE [dbo].[mpersona_impuesto] CHECK CONSTRAINT [fk_mpersona_impuesto_tcondicion_impuesto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_juridica]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_juridica_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_juridica] CHECK CONSTRAINT [fk_mpersona_juridica_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_mrc]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_mrc] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_mrc] CHECK CONSTRAINT [fk_mpersona_mrc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_mrd]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_mrd] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_mrd] CHECK CONSTRAINT [fk_mpersona_mrd];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_mrg]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_mrg] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_mrg] CHECK CONSTRAINT [fk_mpersona_mrg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_mrp]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_mrp] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_mrp] CHECK CONSTRAINT [fk_mpersona_mrp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_pto_matriz]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_pto_matriz] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_pto_matriz] CHECK CONSTRAINT [fk_mpersona_pto_matriz];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_pto_mrc]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_pto_mrc] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona_mrc] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_pto_mrc] CHECK CONSTRAINT [fk_mpersona_pto_mrc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_pto_mrd]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_pto_mrd] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona_mrd] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_pto_mrd] CHECK CONSTRAINT [fk_mpersona_pto_mrd];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_pto_mrg]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_pto_mrg] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona_mrg] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_pto_mrg] CHECK CONSTRAINT [fk_mpersona_pto_mrg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_pto_mrp]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_pto_mrp] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona_mrp] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_pto_mrp] CHECK CONSTRAINT [fk_mpersona_pto_mrp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_requiere_sarlaft]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_requiere_sarlaft_m] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_requiere_sarlaft] CHECK CONSTRAINT [fk_mpersona_requiere_sarlaft_m];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_requiere_sarlaft]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_requiere_sarlaft_t] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[mpersona_requiere_sarlaft] CHECK CONSTRAINT [fk_mpersona_requiere_sarlaft_t];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_requiere_sarlaft_hist]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_requiere_sarlaf_01] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[mpersona_requiere_sarlaft_hist] CHECK CONSTRAINT [fk_mpersona_requiere_sarlaf_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_requiere_sarlaft_hist]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_requiere_sarlaf_02] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_requiere_sarlaft_hist] CHECK CONSTRAINT [fk_mpersona_requiere_sarlaf_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_requiere_sarlaft_hist]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_requiere_sarlaft_h] FOREIGN KEY([cod_motivo_exonera])
REFERENCES [dbo].[tsarlaft_motivo_exonera] ([cod_motivo_exonera]); ALTER TABLE [dbo].[mpersona_requiere_sarlaft_hist] CHECK CONSTRAINT [fk_mpersona_requiere_sarlaft_h];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_telef]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_telef_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[mpersona_telef] CHECK CONSTRAINT [fk_mpersona_telef_mpersona];
--USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpersona_telef]  WITH CHECK ADD  CONSTRAINT [fk_mpersona_telef_ttipo_telef] FOREIGN KEY([cod_tipo_telef])
--REFERENCES [dbo].[ttipo_telef] ([cod_tipo_telef]); ALTER TABLE [dbo].[mpersona_telef] CHECK CONSTRAINT [fk_mpersona_telef_ttipo_telef];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres]  WITH CHECK ADD  CONSTRAINT [fk_mpres_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[mpres] CHECK CONSTRAINT [fk_mpres_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres]  WITH CHECK ADD  CONSTRAINT [fk_mpres_tciiu] FOREIGN KEY([cod_ciiu])
REFERENCES [dbo].[tciiu] ([cod_ciiu]); ALTER TABLE [dbo].[mpres] CHECK CONSTRAINT [fk_mpres_tciiu];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres]  WITH CHECK ADD  CONSTRAINT [fk_mpres_tespecialidad] FOREIGN KEY([cod_tipo_pres], [cod_especialidad])
REFERENCES [dbo].[tespecialidad] ([cod_tipo_pres], [cod_especialidad]); ALTER TABLE [dbo].[mpres] CHECK CONSTRAINT [fk_mpres_tespecialidad];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres]  WITH CHECK ADD  CONSTRAINT [fk_mpres_tsector] FOREIGN KEY([cod_sector])
REFERENCES [dbo].[tsector] ([cod_sector]); ALTER TABLE [dbo].[mpres] CHECK CONSTRAINT [fk_mpres_tsector];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres]  WITH CHECK ADD  CONSTRAINT [fk_mpres_ttipo_comprobante] FOREIGN KEY([cod_comprobante])
REFERENCES [dbo].[ttipo_comprobante] ([cod_comprobante]); ALTER TABLE [dbo].[mpres] CHECK CONSTRAINT [fk_mpres_ttipo_comprobante];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres]  WITH CHECK ADD  CONSTRAINT [fk_mpres_ttipo_contribuyente] FOREIGN KEY([cod_tipo_contribuyente])
REFERENCES [dbo].[ttipo_contribuyente] ([cod_tipo_contribuyente]); ALTER TABLE [dbo].[mpres] CHECK CONSTRAINT [fk_mpres_ttipo_contribuyente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres]  WITH CHECK ADD  CONSTRAINT [fk_mpres_ttipo_pres] FOREIGN KEY([cod_tipo_pres])
REFERENCES [dbo].[ttipo_pres] ([cod_tipo_pres]); ALTER TABLE [dbo].[mpres] CHECK CONSTRAINT [fk_mpres_ttipo_pres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mpres_cpto]  WITH CHECK ADD  CONSTRAINT [fk_mpres_cpto_mpres] FOREIGN KEY([cod_pres])
REFERENCES [dbo].[mpres] ([cod_pres]); ALTER TABLE [dbo].[mpres_cpto] CHECK CONSTRAINT [fk_mpres_cpto_mpres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mr_prz007]  WITH CHECK ADD  CONSTRAINT [fk_mr_prz007_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[mr_prz007] CHECK CONSTRAINT [fk_mr_prz007_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mtramos_comiadic_cias]  WITH CHECK ADD  CONSTRAINT [fk_mtramos_comiadic_cias_mcias] FOREIGN KEY([cod_cia_reas_cia])
REFERENCES [dbo].[mcias_reas] ([cod_cia_reas]); ALTER TABLE [dbo].[mtramos_comiadic_cias] CHECK CONSTRAINT [fk_mtramos_comiadic_cias_mcias];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[mtramos_comiadic_cias]  WITH CHECK ADD  CONSTRAINT [fk_mtramos_comiadic_cias_tmone] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[mtramos_comiadic_cias] CHECK CONSTRAINT [fk_mtramos_comiadic_cias_tmone];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[notificacion_grupo_usuario]  WITH CHECK ADD  CONSTRAINT [fk_id_grupo] FOREIGN KEY([id_grupo])
REFERENCES [dbo].[notificacion_grupo] ([id_grupo]); ALTER TABLE [dbo].[notificacion_grupo_usuario] CHECK CONSTRAINT [fk_id_grupo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[notificaciones]  WITH CHECK ADD  CONSTRAINT [FK__notificac__cod_t__27F3F495] FOREIGN KEY([cod_tipo_notif])
REFERENCES [dbo].[ttipo_notif] ([id_notificacion]); ALTER TABLE [dbo].[notificaciones] CHECK CONSTRAINT [FK__notificac__cod_t__27F3F495];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[notificaciones]  WITH CHECK ADD  CONSTRAINT [fk_notificaciones_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[notificaciones] CHECK CONSTRAINT [fk_notificaciones_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pericia]  WITH CHECK ADD  CONSTRAINT [FK_pericia_ttipo_pericia] FOREIGN KEY([cod_tipo_pericia])
REFERENCES [dbo].[ttipo_pericia] ([cod_tipo_pericia]); ALTER TABLE [dbo].[pericia] CHECK CONSTRAINT [FK_pericia_ttipo_pericia];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[polizas_diferidas]  WITH CHECK ADD  CONSTRAINT [fk_polizas_diferidas_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[polizas_diferidas] CHECK CONSTRAINT [fk_polizas_diferidas_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[primas_deposito]  WITH CHECK ADD  CONSTRAINT [fk_primas_deposito_ttipo_prima] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[ttipo_primas_deposito_estado] ([cod_estado]); ALTER TABLE [dbo].[primas_deposito] CHECK CONSTRAINT [fk_primas_deposito_ttipo_prima];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_columna_definicion]  WITH CHECK ADD  CONSTRAINT [fk_prm_columna_definicion_prm_comando_sql] FOREIGN KEY([cmd_select])
REFERENCES [dbo].[prm_comando_sql] ([id]); ALTER TABLE [dbo].[prm_columna_definicion] CHECK CONSTRAINT [fk_prm_columna_definicion_prm_comando_sql];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_columna_definicion]  WITH CHECK ADD  CONSTRAINT [fk_prm_columna_definicion_prm_definicion_componente] FOREIGN KEY([definicion])
REFERENCES [dbo].[prm_definicion_componente] ([id]); ALTER TABLE [dbo].[prm_columna_definicion] CHECK CONSTRAINT [fk_prm_columna_definicion_prm_definicion_componente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_columna_definicion]  WITH CHECK ADD  CONSTRAINT [fk_prm_columna_definicion_prm_formatoptions] FOREIGN KEY([formatoptions])
REFERENCES [dbo].[prm_formatoptions] ([id]); ALTER TABLE [dbo].[prm_columna_definicion] CHECK CONSTRAINT [fk_prm_columna_definicion_prm_formatoptions];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_columna_definicion]  WITH CHECK ADD  CONSTRAINT [fk_prm_columna_definicion_prm_options] FOREIGN KEY([edittype])
REFERENCES [dbo].[prm_options] ([id]); ALTER TABLE [dbo].[prm_columna_definicion] CHECK CONSTRAINT [fk_prm_columna_definicion_prm_options];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_columna_definicion]  WITH CHECK ADD  CONSTRAINT [fk_prm_columna_definicion_prm_tipo_columna] FOREIGN KEY([tipo_columna])
REFERENCES [dbo].[prm_tipo_columna] ([id]); ALTER TABLE [dbo].[prm_columna_definicion] CHECK CONSTRAINT [fk_prm_columna_definicion_prm_tipo_columna];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_columna_definicion]  WITH CHECK ADD  CONSTRAINT [fk_prm_columna_definicion_prm_tipo_dato] FOREIGN KEY([tipo_dato])
REFERENCES [dbo].[prm_tipo_dato] ([id]); ALTER TABLE [dbo].[prm_columna_definicion] CHECK CONSTRAINT [fk_prm_columna_definicion_prm_tipo_dato];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_comportamiento]  WITH CHECK ADD  CONSTRAINT [fk_prm_comportamiento_prm_definicion_componente] FOREIGN KEY([definicion])
REFERENCES [dbo].[prm_definicion_componente] ([id]); ALTER TABLE [dbo].[prm_comportamiento] CHECK CONSTRAINT [fk_prm_comportamiento_prm_definicion_componente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_definicion_componente]  WITH CHECK ADD  CONSTRAINT [fk_prm_definicion_componente_cmd_delete] FOREIGN KEY([cmd_delete])
REFERENCES [dbo].[prm_comando_sql] ([id]); ALTER TABLE [dbo].[prm_definicion_componente] CHECK CONSTRAINT [fk_prm_definicion_componente_cmd_delete];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_definicion_componente]  WITH CHECK ADD  CONSTRAINT [fk_prm_definicion_componente_cmd_insert] FOREIGN KEY([cmd_insert])
REFERENCES [dbo].[prm_comando_sql] ([id]); ALTER TABLE [dbo].[prm_definicion_componente] CHECK CONSTRAINT [fk_prm_definicion_componente_cmd_insert];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_definicion_componente]  WITH CHECK ADD  CONSTRAINT [fk_prm_definicion_componente_cmd_select] FOREIGN KEY([cmd_select])
REFERENCES [dbo].[prm_comando_sql] ([id]); ALTER TABLE [dbo].[prm_definicion_componente] CHECK CONSTRAINT [fk_prm_definicion_componente_cmd_select];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_definicion_componente]  WITH CHECK ADD  CONSTRAINT [fk_prm_definicion_componente_cmd_update] FOREIGN KEY([cmd_update])
REFERENCES [dbo].[prm_comando_sql] ([id]); ALTER TABLE [dbo].[prm_definicion_componente] CHECK CONSTRAINT [fk_prm_definicion_componente_cmd_update];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_definicion_componente]  WITH CHECK ADD  CONSTRAINT [fk_prm_definicion_componente_id_padre] FOREIGN KEY([id_padre])
REFERENCES [dbo].[prm_definicion_componente] ([id]); ALTER TABLE [dbo].[prm_definicion_componente] CHECK CONSTRAINT [fk_prm_definicion_componente_id_padre];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_definicion_componente]  WITH CHECK ADD  CONSTRAINT [fk_prm_definicion_componente_prm_tipo_componente] FOREIGN KEY([tipo_componente])
REFERENCES [dbo].[prm_tipo_componente] ([id]); ALTER TABLE [dbo].[prm_definicion_componente] CHECK CONSTRAINT [fk_prm_definicion_componente_prm_tipo_componente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[prm_definicion_opcion]  WITH CHECK ADD  CONSTRAINT [fk_prm_definicion_opcion_prm_definicion_componente] FOREIGN KEY([definicion])
REFERENCES [dbo].[prm_definicion_componente] ([id]); ALTER TABLE [dbo].[prm_definicion_opcion] CHECK CONSTRAINT [fk_prm_definicion_opcion_prm_definicion_componente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[producto_vida_frac]  WITH CHECK ADD  CONSTRAINT [fk_producto_vida_frac_tperiodo] FOREIGN KEY([cod_periodo_fact])
REFERENCES [dbo].[tperiodo_facturacion] ([cod_periodo_fact]); ALTER TABLE [dbo].[producto_vida_frac] CHECK CONSTRAINT [fk_producto_vida_frac_tperiodo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_acreedor]  WITH CHECK ADD  CONSTRAINT [fk_pv_acreedor_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_acreedor] CHECK CONSTRAINT [fk_pv_acreedor_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_agente] CHECK CONSTRAINT [fk_pv_agente_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_pv_varios] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_varios] ([id_pv]); ALTER TABLE [dbo].[pv_agente] CHECK CONSTRAINT [fk_pv_agente_pv_varios];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_tacred_agente__ex] FOREIGN KEY([cod_acred_extra])
REFERENCES [dbo].[tacred_agente] ([cod_acred]); ALTER TABLE [dbo].[pv_agente] CHECK CONSTRAINT [fk_pv_agente_tacred_agente__ex];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_tacred_agente__no] FOREIGN KEY([cod_acred_normal])
REFERENCES [dbo].[tacred_agente] ([cod_acred]); ALTER TABLE [dbo].[pv_agente] CHECK CONSTRAINT [fk_pv_agente_tacred_agente__no];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_ttipo_calculo__ex] FOREIGN KEY([cod_calc_extra])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[pv_agente] CHECK CONSTRAINT [fk_pv_agente_ttipo_calculo__ex];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_ttipo_calculo__no] FOREIGN KEY([cod_calc_normal])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[pv_agente] CHECK CONSTRAINT [fk_pv_agente_ttipo_calculo__no];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente_coas]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_coas_pv_agente] FOREIGN KEY([id_pv], [ind_agente])
REFERENCES [dbo].[pv_agente] ([id_pv], [ind_agente]); ALTER TABLE [dbo].[pv_agente_coas] CHECK CONSTRAINT [fk_pv_agente_coas_pv_agente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente_comis]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_comis_pv_agente] FOREIGN KEY([id_pv], [ind_agente])
REFERENCES [dbo].[pv_agente] ([id_pv], [ind_agente]); ALTER TABLE [dbo].[pv_agente_comis] CHECK CONSTRAINT [fk_pv_agente_comis_pv_agente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente_comis]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_comis_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[pv_agente_comis] CHECK CONSTRAINT [fk_pv_agente_comis_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente_comis]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_comis_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[pv_agente_comis] CHECK CONSTRAINT [fk_pv_agente_comis_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_agente_comis_coas]  WITH CHECK ADD  CONSTRAINT [fk_pv_agente_comis_coas_pv_agente_comis] FOREIGN KEY([id_pv], [ind_agente], [ind_comis])
REFERENCES [dbo].[pv_agente_comis] ([id_pv], [ind_agente], [ind_comis]); ALTER TABLE [dbo].[pv_agente_comis_coas] CHECK CONSTRAINT [fk_pv_agente_comis_coas_pv_agente_comis];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_anexo_texto]  WITH CHECK ADD  CONSTRAINT [fk_pv_anexo_texto_pv_anexo] FOREIGN KEY([id_pv], [cod_tipo_anexo], [cod_anexo])
REFERENCES [dbo].[pv_anexo] ([id_pv], [cod_tipo_anexo], [cod_anexo]); ALTER TABLE [dbo].[pv_anexo_texto] CHECK CONSTRAINT [fk_pv_anexo_texto_pv_anexo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_anulacion]  WITH CHECK ADD  CONSTRAINT [fk_pv_anulacion_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_anulacion] CHECK CONSTRAINT [fk_pv_anulacion_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_anulacion]  WITH CHECK ADD  CONSTRAINT [fk_pv_anulacion_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_anulacion] CHECK CONSTRAINT [fk_pv_anulacion_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_anulacion_endoso]  WITH CHECK ADD  CONSTRAINT [fk_pv_anulacion_endoso_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_anulacion_endoso] CHECK CONSTRAINT [fk_pv_anulacion_endoso_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_anulacion_endoso]  WITH CHECK ADD  CONSTRAINT [fk_pv_anulacion_endoso_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_anulacion_endoso] CHECK CONSTRAINT [fk_pv_anulacion_endoso_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_benef]  WITH CHECK ADD  CONSTRAINT [fk_pv_benef_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_benef] CHECK CONSTRAINT [fk_pv_benef_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_bonif]  WITH CHECK ADD  CONSTRAINT [fk_pv_bonif_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_bonif] CHECK CONSTRAINT [fk_pv_bonif_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_bonif]  WITH CHECK ADD  CONSTRAINT [fk_pv_bonif_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[pv_bonif] CHECK CONSTRAINT [fk_pv_bonif_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_bonif]  WITH CHECK ADD  CONSTRAINT [fk_pv_bonif_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[pv_bonif] CHECK CONSTRAINT [fk_pv_bonif_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_cambio_comis_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_cambio_comis_header_pv_a] FOREIGN KEY([id_pv], [ind_agente])
REFERENCES [dbo].[pv_agente] ([id_pv], [ind_agente]); ALTER TABLE [dbo].[pv_cambio_comis_header] CHECK CONSTRAINT [fk_pv_cambio_comis_header_pv_a];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_cia_excess]  WITH CHECK ADD  CONSTRAINT [fk_pv_cia_excess_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_cia_excess] CHECK CONSTRAINT [fk_pv_cia_excess_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_col]  WITH CHECK ADD  CONSTRAINT [fk_pv_col_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_col] CHECK CONSTRAINT [fk_pv_col_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_col]  WITH CHECK ADD  CONSTRAINT [fk_pv_col_ttipo_seguro] FOREIGN KEY([cod_tipo_seguro])
REFERENCES [dbo].[ttipo_seguro] ([cod_tipo_seguro]); ALTER TABLE [dbo].[pv_col] CHECK CONSTRAINT [fk_pv_col_ttipo_seguro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_col_categ]  WITH CHECK ADD  CONSTRAINT [fk_pv_col_categ_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_col_categ] CHECK CONSTRAINT [fk_pv_col_categ_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_col_empresa]  WITH CHECK ADD  CONSTRAINT [fk_pv_col_empresa_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_col_empresa] CHECK CONSTRAINT [fk_pv_col_empresa_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_col_fact_categ]  WITH CHECK ADD  CONSTRAINT [fk_pv_col_fact_categ_pv_col_categ] FOREIGN KEY([id_pv], [cod_ind_categ])
REFERENCES [dbo].[pv_col_categ] ([id_pv], [cod_ind_categ]); ALTER TABLE [dbo].[pv_col_fact_categ] CHECK CONSTRAINT [fk_pv_col_fact_categ_pv_col_categ];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_col_fact_categ]  WITH CHECK ADD  CONSTRAINT [fk_pv_col_fact_categ_pv_col_empresa] FOREIGN KEY([id_pv], [cod_ind_empresa])
REFERENCES [dbo].[pv_col_empresa] ([id_pv], [cod_ind_empresa]); ALTER TABLE [dbo].[pv_col_fact_categ] CHECK CONSTRAINT [fk_pv_col_fact_categ_pv_col_empresa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_col_tasa]  WITH CHECK ADD  CONSTRAINT [fk_pv_col_tasa_pv_col_categ] FOREIGN KEY([id_pv], [cod_ind_categ])
REFERENCES [dbo].[pv_col_categ] ([id_pv], [cod_ind_categ]); ALTER TABLE [dbo].[pv_col_tasa] CHECK CONSTRAINT [fk_pv_col_tasa_pv_col_categ];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_cupon]  WITH CHECK ADD  CONSTRAINT [fk_pv_cupon_pv_cupon_header] FOREIGN KEY([id_envio])
REFERENCES [dbo].[pv_cupon_header] ([id_envio]); ALTER TABLE [dbo].[pv_cupon] CHECK CONSTRAINT [fk_pv_cupon_pv_cupon_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_cupon_wkf]  WITH CHECK ADD  CONSTRAINT [fk_pv_cupon_wkf_pv_cupon_header_wkf] FOREIGN KEY([id_envio])
REFERENCES [dbo].[pv_cupon_header_wkf] ([id_envio]); ALTER TABLE [dbo].[pv_cupon_wkf] CHECK CONSTRAINT [fk_pv_cupon_wkf_pv_cupon_header_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_tgrupo_endo] FOREIGN KEY([cod_grupo_endo])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_tgrupo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_toperacion] FOREIGN KEY([cod_operacion])
REFERENCES [dbo].[toperacion] ([cod_operacion]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_toperacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_tperiodo_facturac] FOREIGN KEY([cod_periodo_fact])
REFERENCES [dbo].[tperiodo_facturacion] ([cod_periodo_fact]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_tperiodo_facturac];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_header]  WITH CHECK ADD  CONSTRAINT [fk_pv_header_ttipo_endo] FOREIGN KEY([cod_grupo_endo], [cod_tipo_endo])
REFERENCES [dbo].[ttipo_endo] ([cod_grupo_endo], [cod_tipo_endo]); ALTER TABLE [dbo].[pv_header] CHECK CONSTRAINT [fk_pv_header_ttipo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_importe]  WITH CHECK ADD  CONSTRAINT [fk_pv_importe_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_importe] CHECK CONSTRAINT [fk_pv_importe_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_importe_coas_wkf]  WITH CHECK ADD  CONSTRAINT [fk_pv_importe_coas_wkf_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[pv_importe_coas_wkf] CHECK CONSTRAINT [fk_pv_importe_coas_wkf_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_laa_cober]  WITH CHECK ADD  CONSTRAINT [fk_pv_laa_cober_ttarifa] FOREIGN KEY([cod_tarifa], [cod_subramo], [cod_ramo])
REFERENCES [dbo].[ttarifa] ([cod_tarifa], [cod_subramo], [cod_ramo]); ALTER TABLE [dbo].[pv_laa_cober] CHECK CONSTRAINT [fk_pv_laa_cober_ttarifa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_laa_cober_au]  WITH CHECK ADD  CONSTRAINT [fk_pv_laa_cober_au_tcober_au] FOREIGN KEY([cod_cob_au])
REFERENCES [dbo].[tcober_au] ([cod_cob_au]); ALTER TABLE [dbo].[pv_laa_cober_au] CHECK CONSTRAINT [fk_pv_laa_cober_au_tcober_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_mars]  WITH CHECK ADD  CONSTRAINT [fk_pv_mars_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_mars] CHECK CONSTRAINT [fk_pv_mars_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_mars]  WITH CHECK ADD  CONSTRAINT [fk_pv_mars_tmars_producing_off] FOREIGN KEY([cod_producing_office])
REFERENCES [dbo].[tmars_producing_office] ([cod_cia]); ALTER TABLE [dbo].[pv_mars] CHECK CONSTRAINT [fk_pv_mars_tmars_producing_off];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_mars_wkf]  WITH CHECK ADD  CONSTRAINT [fk_pv_mars_wkf_tmars_producing] FOREIGN KEY([cod_producing_office])
REFERENCES [dbo].[tmars_producing_office] ([cod_cia]); ALTER TABLE [dbo].[pv_mars_wkf] CHECK CONSTRAINT [fk_pv_mars_wkf_tmars_producing];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_nro_endo]  WITH CHECK ADD  CONSTRAINT [fk_pv_nro_endo_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_nro_endo] CHECK CONSTRAINT [fk_pv_nro_endo_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_nro_endo]  WITH CHECK ADD  CONSTRAINT [fk_pv_nro_endo_pv_header_cont] FOREIGN KEY([id_pv_cont])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_nro_endo] CHECK CONSTRAINT [fk_pv_nro_endo_pv_header_cont];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_nro_endo]  WITH NOCHECK ADD  CONSTRAINT [fk_pv_nro_endo_pv_header_renov] FOREIGN KEY([id_pv_renov])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_nro_endo] NOCHECK CONSTRAINT [fk_pv_nro_endo_pv_header_renov];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_obs]  WITH CHECK ADD  CONSTRAINT [fk_pv_obs_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_obs] CHECK CONSTRAINT [fk_pv_obs_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[pv_pagador] CHECK CONSTRAINT [fk_pv_pagador_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_pagador] CHECK CONSTRAINT [fk_pv_pagador_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_tconducto] FOREIGN KEY([cod_conducto])
REFERENCES [dbo].[tconducto] ([cod_conducto]); ALTER TABLE [dbo].[pv_pagador] CHECK CONSTRAINT [fk_pv_pagador_tconducto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_tmedio_cobro] FOREIGN KEY([cod_medio_cobro])
REFERENCES [dbo].[tmedio_cobro] ([cod_medio_cobro]); ALTER TABLE [dbo].[pv_pagador] CHECK CONSTRAINT [fk_pv_pagador_tmedio_cobro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_tppago] FOREIGN KEY([cod_ppago])
REFERENCES [dbo].[tppago] ([cod_ppago]); ALTER TABLE [dbo].[pv_pagador] CHECK CONSTRAINT [fk_pv_pagador_tppago];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador]  WITH NOCHECK ADD  CONSTRAINT [fk_pv_pagador_ttipo_dir] FOREIGN KEY([cod_dir_envio])
REFERENCES [dbo].[ttipo_dir] ([cod_tipo_dir]); ALTER TABLE [dbo].[pv_pagador] NOCHECK CONSTRAINT [fk_pv_pagador_ttipo_dir];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_coas]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_coas_pv_pagador] FOREIGN KEY([id_pv], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador] ([id_pv], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_coas] CHECK CONSTRAINT [fk_pv_pagador_coas_pv_pagador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_concepto]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_concepto_pv_pagador] FOREIGN KEY([id_pv], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador] ([id_pv], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_concepto] CHECK CONSTRAINT [fk_pv_pagador_concepto_pv_pagador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_pv_pagador] FOREIGN KEY([id_pv], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador] ([id_pv], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_cuota] CHECK CONSTRAINT [fk_pv_pagador_cuota_pv_pagador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_testado_co] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[testado_comprobante] ([cod_estado]); ALTER TABLE [dbo].[pv_pagador_cuota] CHECK CONSTRAINT [fk_pv_pagador_cuota_testado_co];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_ttipo_comp] FOREIGN KEY([cod_comprobante])
REFERENCES [dbo].[ttipo_comprobante] ([cod_comprobante]); ALTER TABLE [dbo].[pv_pagador_cuota] CHECK CONSTRAINT [fk_pv_pagador_cuota_ttipo_comp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota_coas]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_coas_pv_pa] FOREIGN KEY([id_pv], [nro_cuota], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador_cuota] ([id_pv], [nro_cuota], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_cuota_coas] CHECK CONSTRAINT [fk_pv_pagador_cuota_coas_pv_pa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota_concepto]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_concepto_pv_pagador_cuota] FOREIGN KEY([id_pv], [nro_cuota], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador_cuota] ([id_pv], [nro_cuota], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_cuota_concepto] CHECK CONSTRAINT [fk_pv_pagador_cuota_concepto_pv_pagador_cuota];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota_concepto_rec]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_concepto_rec_pv_pagador_cuota_concepto] FOREIGN KEY([id_pv], [nro_cuota], [cod_ind_pagador], [ind_concepto])
REFERENCES [dbo].[pv_pagador_cuota_concepto] ([id_pv], [nro_cuota], [cod_ind_pagador], [ind_concepto]); ALTER TABLE [dbo].[pv_pagador_cuota_concepto_rec] CHECK CONSTRAINT [fk_pv_pagador_cuota_concepto_rec_pv_pagador_cuota_concepto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota_eli]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_eli_pv_pagador_eli] FOREIGN KEY([id_pv], [nro_eliminacion], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador_eli] ([id_pv], [nro_eliminacion], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_cuota_eli] CHECK CONSTRAINT [fk_pv_pagador_cuota_eli_pv_pagador_eli];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota_eli_coas]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_eli_coas_pv_pagador_cuota_eli] FOREIGN KEY([id_pv], [cod_ind_pagador], [nro_cuota], [nro_eliminacion])
REFERENCES [dbo].[pv_pagador_cuota_eli] ([id_pv], [cod_ind_pagador], [nro_cuota], [nro_eliminacion]); ALTER TABLE [dbo].[pv_pagador_cuota_eli_coas] CHECK CONSTRAINT [fk_pv_pagador_cuota_eli_coas_pv_pagador_cuota_eli];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota_pres]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_pres_pv_pagador_pres] FOREIGN KEY([id_pv], [cod_aseg], [cod_ind_pagador], [id_stro], [nro_prestamo])
REFERENCES [dbo].[pv_pagador_pres] ([id_pv], [cod_aseg], [cod_ind_pagador], [id_stro], [nro_prestamo]); ALTER TABLE [dbo].[pv_pagador_cuota_pres] CHECK CONSTRAINT [fk_pv_pagador_cuota_pres_pv_pagador_pres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_cuota_rec]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_cuota_rec_pv_pagador_cuota] FOREIGN KEY([id_pv], [nro_cuota], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador_cuota] ([id_pv], [nro_cuota], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_cuota_rec] CHECK CONSTRAINT [fk_pv_pagador_cuota_rec_pv_pagador_cuota];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_eli]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_eli_pv_pagador] FOREIGN KEY([id_pv], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador] ([id_pv], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_eli] CHECK CONSTRAINT [fk_pv_pagador_eli_pv_pagador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_eli_coas]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_eli_coas_pv_pagador_eli] FOREIGN KEY([id_pv], [nro_eliminacion], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador_eli] ([id_pv], [nro_eliminacion], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_eli_coas] CHECK CONSTRAINT [fk_pv_pagador_eli_coas_pv_pagador_eli];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_pres]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_pres_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[pv_pagador_pres] CHECK CONSTRAINT [fk_pv_pagador_pres_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_pres]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_pres_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_pagador_pres] CHECK CONSTRAINT [fk_pv_pagador_pres_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_pres]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_pres_stro_header] FOREIGN KEY([id_stro])
REFERENCES [dbo].[stro_header] ([id_stro]); ALTER TABLE [dbo].[pv_pagador_pres] CHECK CONSTRAINT [fk_pv_pagador_pres_stro_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_pres]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_pres_tppago] FOREIGN KEY([cod_ppago])
REFERENCES [dbo].[tppago] ([cod_ppago]); ALTER TABLE [dbo].[pv_pagador_pres] CHECK CONSTRAINT [fk_pv_pagador_pres_tppago];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_rsr_cuota_coas]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_rsr_cuota_coas_p] FOREIGN KEY([id_pv], [cod_ind_pagador], [cod_ramo], [cod_subramo], [nro_cuota])
REFERENCES [dbo].[pv_pagador_rsr_cuota] ([id_pv], [cod_ind_pagador], [cod_ramo], [cod_subramo], [nro_cuota]); ALTER TABLE [dbo].[pv_pagador_rsr_cuota_coas] CHECK CONSTRAINT [fk_pv_pagador_rsr_cuota_coas_p];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_pagador_varios]  WITH CHECK ADD  CONSTRAINT [fk_pv_pagador_varios_pv_pagador] FOREIGN KEY([id_pv], [cod_ind_pagador])
REFERENCES [dbo].[pv_pagador] ([id_pv], [cod_ind_pagador]); ALTER TABLE [dbo].[pv_pagador_varios] CHECK CONSTRAINT [fk_pv_pagador_varios_pv_pagador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_porcentaje]  WITH CHECK ADD  CONSTRAINT [fk_pv_porcentaje_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_porcentaje] CHECK CONSTRAINT [fk_pv_porcentaje_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_porcentaje_ramo]  WITH CHECK ADD  CONSTRAINT [fk_pv_porcentaje_ramo_pv_porcentaje] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_porcentaje] ([id_pv]); ALTER TABLE [dbo].[pv_porcentaje_ramo] CHECK CONSTRAINT [fk_pv_porcentaje_ramo_pv_porcentaje];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_porcentaje_ramo]  WITH CHECK ADD  CONSTRAINT [fk_pv_porcentaje_ramo_tramo] FOREIGN KEY([cod_ramo_tec])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[pv_porcentaje_ramo] CHECK CONSTRAINT [fk_pv_porcentaje_ramo_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_recdesc]  WITH CHECK ADD  CONSTRAINT [fk_pv_recdesc_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_recdesc] CHECK CONSTRAINT [fk_pv_recdesc_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_texto]  WITH CHECK ADD  CONSTRAINT [fk_pv_texto_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_texto] CHECK CONSTRAINT [fk_pv_texto_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_varios]  WITH CHECK ADD  CONSTRAINT [fk_pv_varios_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pv_varios] CHECK CONSTRAINT [fk_pv_varios_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_varios]  WITH NOCHECK ADD  CONSTRAINT [fk_pv_varios_pv_header_wkf] FOREIGN KEY([id_pv_wkf])
REFERENCES [dbo].[pv_header_wkf] ([id_pv])
ON UPDATE CASCADE
ON DELETE SET NULL; ALTER TABLE [dbo].[pv_varios] NOCHECK CONSTRAINT [fk_pv_varios_pv_header_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_varios]  WITH CHECK ADD  CONSTRAINT [fk_pv_varios_tcalidad_aseg] FOREIGN KEY([cod_calidad_aseg])
REFERENCES [dbo].[tcalidad_aseg] ([cod_calidad_aseg]); ALTER TABLE [dbo].[pv_varios] CHECK CONSTRAINT [fk_pv_varios_tcalidad_aseg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pv_varios]  WITH CHECK ADD  CONSTRAINT [fk_pv_varios_ttipo_negocio] FOREIGN KEY([cod_tipo_negocio])
REFERENCES [dbo].[ttipo_negocio] ([cod_tipo_negocio]); ALTER TABLE [dbo].[pv_varios] CHECK CONSTRAINT [fk_pv_varios_ttipo_negocio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_maseg_header] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[pvind_aseg] CHECK CONSTRAINT [fk_pvind_aseg_maseg_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_mpersona] FOREIGN KEY([id_persona])
REFERENCES [dbo].[mpersona] ([id_persona]); ALTER TABLE [dbo].[pvind_aseg] CHECK CONSTRAINT [fk_pvind_aseg_mpersona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_aseg] CHECK CONSTRAINT [fk_pvind_aseg_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_test_civil] FOREIGN KEY([cod_est_civil])
REFERENCES [dbo].[test_civil] ([cod_est_civil]); ALTER TABLE [dbo].[pvind_aseg] CHECK CONSTRAINT [fk_pvind_aseg_test_civil];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_tparentesco] FOREIGN KEY([cod_parentesco])
REFERENCES [dbo].[tparentesco] ([cod_parentesco]); ALTER TABLE [dbo].[pvind_aseg] CHECK CONSTRAINT [fk_pvind_aseg_tparentesco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_trubro_vue] FOREIGN KEY([cod_rubro_vuelo])
REFERENCES [dbo].[trubro_vue] ([cod_rubro_vue]); ALTER TABLE [dbo].[pvind_aseg] CHECK CONSTRAINT [fk_pvind_aseg_trubro_vue];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg_deporte]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_deporte_pvind_aseg] FOREIGN KEY([id_pv], [nro_aseg])
REFERENCES [dbo].[pvind_aseg] ([id_pv], [nro_aseg]); ALTER TABLE [dbo].[pvind_aseg_deporte] CHECK CONSTRAINT [fk_pvind_aseg_deporte_pvind_aseg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg_deporte]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_deporte_tdeporte] FOREIGN KEY([cod_deporte])
REFERENCES [dbo].[tdeporte] ([cod_deporte]); ALTER TABLE [dbo].[pvind_aseg_deporte] CHECK CONSTRAINT [fk_pvind_aseg_deporte_tdeporte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg_ocupacion]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_ocupacion_pvind_aseg] FOREIGN KEY([id_pv], [nro_aseg])
REFERENCES [dbo].[pvind_aseg] ([id_pv], [nro_aseg]); ALTER TABLE [dbo].[pvind_aseg_ocupacion] CHECK CONSTRAINT [fk_pvind_aseg_ocupacion_pvind_aseg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_aseg_ocupacion]  WITH CHECK ADD  CONSTRAINT [fk_pvind_aseg_ocupacion_tocupacion] FOREIGN KEY([cod_ocupacion])
REFERENCES [dbo].[tocupacion] ([cod_ocupacion]); ALTER TABLE [dbo].[pvind_aseg_ocupacion] CHECK CONSTRAINT [fk_pvind_aseg_ocupacion_tocupacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_cobros]  WITH NOCHECK ADD  CONSTRAINT [fk_pvind_base_cobros_cob_header] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header] ([id_cob]); ALTER TABLE [dbo].[pvind_base_cobros] NOCHECK CONSTRAINT [fk_pvind_base_cobros_cob_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_cobros]  WITH CHECK ADD  CONSTRAINT [fk_pvind_base_cobros_cob_header_anula] FOREIGN KEY([id_cob_anula])
REFERENCES [dbo].[cob_header] ([id_cob]); ALTER TABLE [dbo].[pvind_base_cobros] CHECK CONSTRAINT [fk_pvind_base_cobros_cob_header_anula];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_cobros]  WITH CHECK ADD  CONSTRAINT [fk_pvind_base_cobros_cob_header_anula_por] FOREIGN KEY([id_cob_anua_por])
REFERENCES [dbo].[cob_header] ([id_cob]); ALTER TABLE [dbo].[pvind_base_cobros] CHECK CONSTRAINT [fk_pvind_base_cobros_cob_header_anula_por];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_cobros]  WITH CHECK ADD  CONSTRAINT [fk_pvind_base_cobros_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_base_cobros] CHECK CONSTRAINT [fk_pvind_base_cobros_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_cobros]  WITH CHECK ADD  CONSTRAINT [fk_pvind_base_cobros_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_base_cobros] CHECK CONSTRAINT [fk_pvind_base_cobros_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_limites_comis]  WITH CHECK ADD  CONSTRAINT [fk_pvind_base_limites_comis_pv_header] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_base_limites_comis] CHECK CONSTRAINT [fk_pvind_base_limites_comis_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_limites_comis]  WITH CHECK ADD  CONSTRAINT [fk_pvind_base_limites_comis_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[pvind_base_limites_comis] CHECK CONSTRAINT [fk_pvind_base_limites_comis_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_base_limites_comis]  WITH CHECK ADD  CONSTRAINT [fk_pvind_base_limites_comis_ttipo_prima_vida] FOREIGN KEY([cod_tipo_prima])
REFERENCES [dbo].[ttipo_prima_vida] ([cod_tipo_prima]); ALTER TABLE [dbo].[pvind_base_limites_comis] CHECK CONSTRAINT [fk_pvind_base_limites_comis_ttipo_prima_vida];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_benef]  WITH CHECK ADD  CONSTRAINT [fk_pvind_benef_pvind_aseg] FOREIGN KEY([id_pv], [nro_aseg])
REFERENCES [dbo].[pvind_aseg] ([id_pv], [nro_aseg]); ALTER TABLE [dbo].[pvind_benef] CHECK CONSTRAINT [fk_pvind_benef_pvind_aseg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_benef]  WITH CHECK ADD  CONSTRAINT [fk_pvind_benef_tleyenda_benef] FOREIGN KEY([cod_leyenda])
REFERENCES [dbo].[tleyenda_benef] ([cod_leyenda]); ALTER TABLE [dbo].[pvind_benef] CHECK CONSTRAINT [fk_pvind_benef_tleyenda_benef];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_benef]  WITH CHECK ADD  CONSTRAINT [fk_pvind_benef_tparentesco] FOREIGN KEY([cod_parentesco])
REFERENCES [dbo].[tparentesco] ([cod_parentesco]); ALTER TABLE [dbo].[pvind_benef] CHECK CONSTRAINT [fk_pvind_benef_tparentesco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_benef]  WITH CHECK ADD  CONSTRAINT [fk_pvind_benef_ttipo_doc] FOREIGN KEY([cod_tipo_doc])
REFERENCES [dbo].[ttipo_doc] ([cod_tipo_doc]); ALTER TABLE [dbo].[pvind_benef] CHECK CONSTRAINT [fk_pvind_benef_ttipo_doc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_benef]  WITH CHECK ADD  CONSTRAINT [fk_pvind_benef_ttipo_tasa] FOREIGN KEY([cod_tipo_tasa])
REFERENCES [dbo].[ttipo_tasa] ([cod_tipo_tasa]); ALTER TABLE [dbo].[pvind_benef] CHECK CONSTRAINT [fk_pvind_benef_ttipo_tasa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_calculo_comis]  WITH NOCHECK ADD  CONSTRAINT [fk_pvind_calculo_comis_cob_header] FOREIGN KEY([id_cob])
REFERENCES [dbo].[cob_header] ([id_cob]); ALTER TABLE [dbo].[pvind_calculo_comis] NOCHECK CONSTRAINT [fk_pvind_calculo_comis_cob_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_calculo_comis]  WITH CHECK ADD  CONSTRAINT [fk_pvind_calculo_comis_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_calculo_comis] CHECK CONSTRAINT [fk_pvind_calculo_comis_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_calculo_comis]  WITH CHECK ADD  CONSTRAINT [fk_pvind_calculo_comis_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_calculo_comis] CHECK CONSTRAINT [fk_pvind_calculo_comis_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_calculo_comis]  WITH CHECK ADD  CONSTRAINT [fk_pvind_calculo_comis_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[pvind_calculo_comis] CHECK CONSTRAINT [fk_pvind_calculo_comis_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_calculo_comis]  WITH CHECK ADD  CONSTRAINT [fk_pvind_calculo_comis_ttipo_prima_vida] FOREIGN KEY([cod_tipo_prima])
REFERENCES [dbo].[ttipo_prima_vida] ([cod_tipo_prima]); ALTER TABLE [dbo].[pvind_calculo_comis] CHECK CONSTRAINT [fk_pvind_calculo_comis_ttipo_prima_vida];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_comisiones_basicas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_comisiones_basicas_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_comisiones_basicas] CHECK CONSTRAINT [fk_pvind_comisiones_basicas_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_comisiones_basicas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_comisiones_basicas_pv_header_cont] FOREIGN KEY([id_pv_cont])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_comisiones_basicas] CHECK CONSTRAINT [fk_pvind_comisiones_basicas_pv_header_cont];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_extraprimas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_extraprimas_pvind_aseg] FOREIGN KEY([id_pv], [nro_aseg])
REFERENCES [dbo].[pvind_aseg] ([id_pv], [nro_aseg]); ALTER TABLE [dbo].[pvind_extraprimas] CHECK CONSTRAINT [fk_pvind_extraprimas_pvind_aseg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_extraprimas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_extraprimas_tf_formulas] FOREIGN KEY([cod_formula_extraprima])
REFERENCES [dbo].[tf_formulas] ([cod_formula]); ALTER TABLE [dbo].[pvind_extraprimas] CHECK CONSTRAINT [fk_pvind_extraprimas_tf_formulas];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_extraprimas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_extraprimas_tmotivo_extraprima] FOREIGN KEY([cod_tipo_extraprima], [cod_motivo_extraprima])
REFERENCES [dbo].[tmotivo_extraprima] ([cod_tipo_extraprima], [cod_motivo_extraprima]); ALTER TABLE [dbo].[pvind_extraprimas] CHECK CONSTRAINT [fk_pvind_extraprimas_tmotivo_extraprima];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_extraprimas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_extraprimas_ttipo_calculo] FOREIGN KEY([cod_tipo_calc_extraprima])
REFERENCES [dbo].[ttipo_calculo] ([cod_tipo_calc]); ALTER TABLE [dbo].[pvind_extraprimas] CHECK CONSTRAINT [fk_pvind_extraprimas_ttipo_calculo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_extraprimas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_extraprimas_ttipo_prima_vida] FOREIGN KEY([cod_tipo_prima])
REFERENCES [dbo].[ttipo_prima_vida] ([cod_tipo_prima]); ALTER TABLE [dbo].[pvind_extraprimas] CHECK CONSTRAINT [fk_pvind_extraprimas_ttipo_prima_vida];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_extraprimas]  WITH CHECK ADD  CONSTRAINT [fk_pvind_extraprimas_ttipo_tasa] FOREIGN KEY([cod_tipo_tasa])
REFERENCES [dbo].[ttipo_tasa] ([cod_tipo_tasa]); ALTER TABLE [dbo].[pvind_extraprimas] CHECK CONSTRAINT [fk_pvind_extraprimas_ttipo_tasa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_gral]  WITH CHECK ADD  CONSTRAINT [fk_pvind_gral_pv_header] FOREIGN KEY([id_pv_fact])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_gral] CHECK CONSTRAINT [fk_pvind_gral_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_gral]  WITH CHECK ADD  CONSTRAINT [fk_pvind_gral_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_gral] CHECK CONSTRAINT [fk_pvind_gral_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_gral]  WITH CHECK ADD  CONSTRAINT [fk_pvind_gral_pv_header_cont] FOREIGN KEY([id_pv_cont])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_gral] CHECK CONSTRAINT [fk_pvind_gral_pv_header_cont];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_header]  WITH CHECK ADD  CONSTRAINT [fk_pvind_header_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_header] CHECK CONSTRAINT [fk_pvind_header_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_ids_vida]  WITH CHECK ADD  CONSTRAINT [fk_pvind_ids_vida_pv_header] FOREIGN KEY([id_pv])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_ids_vida] CHECK CONSTRAINT [fk_pvind_ids_vida_pv_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_ids_vida]  WITH CHECK ADD  CONSTRAINT [fk_pvind_ids_vida_pv_header_cero] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_ids_vida] CHECK CONSTRAINT [fk_pvind_ids_vida_pv_header_cero];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_ids_vida]  WITH CHECK ADD  CONSTRAINT [fk_pvind_ids_vida_pv_header_cont] FOREIGN KEY([id_pv_cont])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[pvind_ids_vida] CHECK CONSTRAINT [fk_pvind_ids_vida_pv_header_cont];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_requisitos]  WITH CHECK ADD  CONSTRAINT [FK_pvind_aseg_pvind_requisitos] FOREIGN KEY([id_pv], [nro_aseg])
REFERENCES [dbo].[pvind_aseg] ([id_pv], [nro_aseg]); ALTER TABLE [dbo].[pvind_requisitos] CHECK CONSTRAINT [FK_pvind_aseg_pvind_requisitos];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[pvind_requisitos]  WITH CHECK ADD  CONSTRAINT [fk_pvind_requisitos_trequisitos] FOREIGN KEY([cod_requisito])
REFERENCES [dbo].[trequisitos] ([cod_requisito]); ALTER TABLE [dbo].[pvind_requisitos] CHECK CONSTRAINT [fk_pvind_requisitos_trequisitos];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_a_contrato_nprop]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_a_contrato_n_01] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_a_contrato_nprop] CHECK CONSTRAINT [fk_reas_ajuste_a_contrato_n_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_a_contrato_nprop_det]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_a_contrato_npro] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_a_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_a_contrato_nprop_det] CHECK CONSTRAINT [fk_reas_ajuste_a_contrato_npro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_abc_contrato_auto]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_abc_contrato_02] FOREIGN KEY([id_reas_ajuste_contrato_auto])
REFERENCES [dbo].[reas_ajuste_contrato_auto] ([id_reas_ajuste_contrato_auto]); ALTER TABLE [dbo].[reas_ajuste_abc_contrato_auto] CHECK CONSTRAINT [fk_reas_ajuste_abc_contrato_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_abc_contrato_auto_det_pri]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_abc_contrato_01] FOREIGN KEY([id_reas_ajuste_contrato_auto])
REFERENCES [dbo].[reas_ajuste_abc_contrato_auto] ([id_reas_ajuste_contrato_auto]); ALTER TABLE [dbo].[reas_ajuste_abc_contrato_auto_det_pri] CHECK CONSTRAINT [fk_reas_ajuste_abc_contrato_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_abc_contrato_auto_det_stro]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_abc_contrato_au] FOREIGN KEY([id_reas_ajuste_contrato_auto])
REFERENCES [dbo].[reas_ajuste_abc_contrato_auto] ([id_reas_ajuste_contrato_auto]); ALTER TABLE [dbo].[reas_ajuste_abc_contrato_auto_det_stro] CHECK CONSTRAINT [fk_reas_ajuste_abc_contrato_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_b_contrato_nprop]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_b_contrato_npro] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_b_contrato_nprop] CHECK CONSTRAINT [fk_reas_ajuste_b_contrato_npro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_c_contrato_nprop]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_c_contrato_n_01] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_c_contrato_nprop] CHECK CONSTRAINT [fk_reas_ajuste_c_contrato_n_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_c_contrato_nprop_det]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_c_contrato_npro] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_c_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_c_contrato_nprop_det] CHECK CONSTRAINT [fk_reas_ajuste_c_contrato_npro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_d_contrato_nprop]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_d_contrato_n_02] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_d_contrato_nprop] CHECK CONSTRAINT [fk_reas_ajuste_d_contrato_n_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_d_contrato_nprop_det]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_d_contrato_n_01] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_d_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_d_contrato_nprop_det] CHECK CONSTRAINT [fk_reas_ajuste_d_contrato_n_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_d_contrato_nprop_fec_ajust]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_d_contrato_npro] FOREIGN KEY([id_reas_ajuste_contrato_nprop])
REFERENCES [dbo].[reas_ajuste_d_contrato_nprop] ([id_reas_ajuste_contrato_nprop]); ALTER TABLE [dbo].[reas_ajuste_d_contrato_nprop_fec_ajust] CHECK CONSTRAINT [fk_reas_ajuste_d_contrato_npro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_ajuste_i_contrato_auto]  WITH CHECK ADD  CONSTRAINT [fk_reas_ajuste_i_contrato_auto] FOREIGN KEY([id_reas_ajuste_contrato_auto])
REFERENCES [dbo].[reas_ajuste_contrato_auto] ([id_reas_ajuste_contrato_auto]); ALTER TABLE [dbo].[reas_ajuste_i_contrato_auto] CHECK CONSTRAINT [fk_reas_ajuste_i_contrato_auto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_det]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_det_reas_tipo_estad] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[reas_tipo_estado_traspaso] ([cod_tipo_estado]); ALTER TABLE [dbo].[reas_tr_det] CHECK CONSTRAINT [fk_reas_tr_det_reas_tipo_estad];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_header]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_header_mlineas_c_01] FOREIGN KEY([id_linea_salida])
REFERENCES [dbo].[mlineas_contrato] ([id_linea]); ALTER TABLE [dbo].[reas_tr_header] CHECK CONSTRAINT [fk_reas_tr_header_mlineas_c_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_header]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_header_mlineas_cont] FOREIGN KEY([id_linea_entrada])
REFERENCES [dbo].[mlineas_contrato] ([id_linea]); ALTER TABLE [dbo].[reas_tr_header] CHECK CONSTRAINT [fk_reas_tr_header_mlineas_cont];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_header]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_header_reas_tipo_es] FOREIGN KEY([cod_tipo_estado])
REFERENCES [dbo].[reas_tipo_estado_traspaso] ([cod_tipo_estado]); ALTER TABLE [dbo].[reas_tr_header] CHECK CONSTRAINT [fk_reas_tr_header_reas_tipo_es];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_header]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_header_reas_tipo_tr] FOREIGN KEY([cod_tipo_traspaso])
REFERENCES [dbo].[reas_tipo_traspaso] ([cod_tipo_traspaso]); ALTER TABLE [dbo].[reas_tr_header] CHECK CONSTRAINT [fk_reas_tr_header_reas_tipo_tr];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_header]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_header_reas_tr_t_01] FOREIGN KEY([cod_tipo_filtro])
REFERENCES [dbo].[reas_tr_tipo_filtro] ([cod_tipo_filtro]); ALTER TABLE [dbo].[reas_tr_header] CHECK CONSTRAINT [fk_reas_tr_header_reas_tr_t_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_header]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_header_reas_tr_tipo] FOREIGN KEY([cod_tipo_fecha_calc])
REFERENCES [dbo].[reas_tr_tipo_fecha_calc] ([cod_tipo_fecha]); ALTER TABLE [dbo].[reas_tr_header] CHECK CONSTRAINT [fk_reas_tr_header_reas_tr_tipo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reas_tr_header]  WITH CHECK ADD  CONSTRAINT [fk_reas_tr_header_ttipo_calcul] FOREIGN KEY([cod_tipo_calculo])
REFERENCES [dbo].[ttipo_calculo_reas] ([cod_tipo_calculo]); ALTER TABLE [dbo].[reas_tr_header] CHECK CONSTRAINT [fk_reas_tr_header_ttipo_calcul];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[recibo_header]  WITH CHECK ADD  CONSTRAINT [fk_recibo_header_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[recibo_header] CHECK CONSTRAINT [fk_recibo_header_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[registro_movimiento_activo]  WITH CHECK ADD  CONSTRAINT [fk_activo] FOREIGN KEY([id_activo])
REFERENCES [dbo].[activo] ([id_activo]); ALTER TABLE [dbo].[registro_movimiento_activo] CHECK CONSTRAINT [fk_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[registro_movimiento_activo]  WITH CHECK ADD  CONSTRAINT [fk_tipo_movimiento_activo] FOREIGN KEY([cod_tipo_movimiento_activo])
REFERENCES [dbo].[tipo_movimiento_activo] ([cod_tipo_movimiento_activo]); ALTER TABLE [dbo].[registro_movimiento_activo] CHECK CONSTRAINT [fk_tipo_movimiento_activo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_coa_columna_agregada]  WITH CHECK ADD  CONSTRAINT [fk_rep_coa_columna_agregada_re] FOREIGN KEY([coa_codplf])
REFERENCES [dbo].[rep_plf_plantilla_filtros] ([plf_codigo]); ALTER TABLE [dbo].[rep_coa_columna_agregada] CHECK CONSTRAINT [fk_rep_coa_columna_agregada_re];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_col_columna_ord]  WITH CHECK ADD  CONSTRAINT [fk_rep_col_columna_ord_prm_com] FOREIGN KEY([col_codcom])
REFERENCES [dbo].[prm_comando_sql] ([id]); ALTER TABLE [dbo].[rep_col_columna_ord] CHECK CONSTRAINT [fk_rep_col_columna_ord_prm_com];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_col_columna_ord]  WITH CHECK ADD  CONSTRAINT [fk_rep_col_columna_ord_rep_tco] FOREIGN KEY([col_codtco])
REFERENCES [dbo].[rep_tco_tipo_columna] ([tco_codigo]); ALTER TABLE [dbo].[rep_col_columna_ord] CHECK CONSTRAINT [fk_rep_col_columna_ord_rep_tco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_fil_filtro]  WITH CHECK ADD  CONSTRAINT [fk_rep_fil_filtro_rep_col_colu] FOREIGN KEY([fil_codcol])
REFERENCES [dbo].[rep_col_columna_ord] ([col_codigo]); ALTER TABLE [dbo].[rep_fil_filtro] CHECK CONSTRAINT [fk_rep_fil_filtro_rep_col_colu];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_fil_filtro]  WITH CHECK ADD  CONSTRAINT [fk_rep_fil_filtro_rep_rex_repo] FOREIGN KEY([fil_codrex])
REFERENCES [dbo].[rep_rex_reporte_excel] ([rex_codigo]); ALTER TABLE [dbo].[rep_fil_filtro] CHECK CONSTRAINT [fk_rep_fil_filtro_rep_rex_repo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_fxp_filtro_x_plantilla]  WITH CHECK ADD  CONSTRAINT [fk_rep_fxp_filtro_x_plantil_02] FOREIGN KEY([fxp_codrex])
REFERENCES [dbo].[rep_rex_reporte_excel] ([rex_codigo]); ALTER TABLE [dbo].[rep_fxp_filtro_x_plantilla] CHECK CONSTRAINT [fk_rep_fxp_filtro_x_plantil_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_fxp_filtro_x_plantilla]  WITH CHECK ADD  CONSTRAINT [fk_rep_fxp_filtro_x_plantil_03] FOREIGN KEY([fxp_codcol])
REFERENCES [dbo].[rep_col_columna_ord] ([col_codigo]); ALTER TABLE [dbo].[rep_fxp_filtro_x_plantilla] CHECK CONSTRAINT [fk_rep_fxp_filtro_x_plantil_03];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_fxp_filtro_x_plantilla]  WITH CHECK ADD  CONSTRAINT [fk_rep_fxp_filtro_x_plantilla_] FOREIGN KEY([fxp_codplf])
REFERENCES [dbo].[rep_plf_plantilla_filtros] ([plf_codigo]); ALTER TABLE [dbo].[rep_fxp_filtro_x_plantilla] CHECK CONSTRAINT [fk_rep_fxp_filtro_x_plantilla_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_ocf_ope_col_filtro]  WITH CHECK ADD  CONSTRAINT [fk_rep_ocf_ope_col_filtro_r_01] FOREIGN KEY([ocf_codcol])
REFERENCES [dbo].[rep_col_columna_ord] ([col_codigo]); ALTER TABLE [dbo].[rep_ocf_ope_col_filtro] CHECK CONSTRAINT [fk_rep_ocf_ope_col_filtro_r_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_ocf_ope_col_filtro]  WITH CHECK ADD  CONSTRAINT [fk_rep_ocf_ope_col_filtro_rep_] FOREIGN KEY([ocf_codplf])
REFERENCES [dbo].[rep_plf_plantilla_filtros] ([plf_codigo]); ALTER TABLE [dbo].[rep_ocf_ope_col_filtro] CHECK CONSTRAINT [fk_rep_ocf_ope_col_filtro_rep_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_oxc_operador_x_tcol]  WITH CHECK ADD  CONSTRAINT [fk_rep_oxc_operador_x_tcol_rep] FOREIGN KEY([oxc_codtco])
REFERENCES [dbo].[rep_tco_tipo_columna] ([tco_codigo]); ALTER TABLE [dbo].[rep_oxc_operador_x_tcol] CHECK CONSTRAINT [fk_rep_oxc_operador_x_tcol_rep];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_plf_plantilla_filtros]  WITH CHECK ADD  CONSTRAINT [fk_rep_plf_plantilla_filtros_r] FOREIGN KEY([plf_codrex])
REFERENCES [dbo].[rep_rex_reporte_excel] ([rex_codigo]); ALTER TABLE [dbo].[rep_plf_plantilla_filtros] CHECK CONSTRAINT [fk_rep_plf_plantilla_filtros_r];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_proceso_reporte]  WITH CHECK ADD  CONSTRAINT [FK__rep_proce__cod_r__6B91C46F] FOREIGN KEY([cod_reporte])
REFERENCES [dbo].[rep_rex_reporte_excel] ([rex_codigo]); ALTER TABLE [dbo].[rep_proceso_reporte] CHECK CONSTRAINT [FK__rep_proce__cod_r__6B91C46F];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_pxu_plantilla_x_usuario]  WITH CHECK ADD  CONSTRAINT [fk_rep_pxu_plantilla_x_usuario] FOREIGN KEY([pxu_codplf])
REFERENCES [dbo].[rep_plf_plantilla_filtros] ([plf_codigo]); ALTER TABLE [dbo].[rep_pxu_plantilla_x_usuario] CHECK CONSTRAINT [fk_rep_pxu_plantilla_x_usuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_reporte_x_rol]  WITH CHECK ADD  CONSTRAINT [fk_rep_reporte_x_rex] FOREIGN KEY([rex_codigo])
REFERENCES [dbo].[rep_rex_reporte_excel] ([rex_codigo]); ALTER TABLE [dbo].[rep_reporte_x_rol] CHECK CONSTRAINT [fk_rep_reporte_x_rex];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_reporte_x_rol]  WITH CHECK ADD  CONSTRAINT [fk_rep_reporte_x_rol] FOREIGN KEY([rex_cod_rol])
REFERENCES [dbo].[trol] ([cod_rol]); ALTER TABLE [dbo].[rep_reporte_x_rol] CHECK CONSTRAINT [fk_rep_reporte_x_rol];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_rex_reporte_excel]  WITH CHECK ADD  CONSTRAINT [fk_rep_rex_reporte_excel_tsubm] FOREIGN KEY([rex_codmod], [rex_codsubmod])
REFERENCES [dbo].[tsubmodulo_sistema] ([cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[rep_rex_reporte_excel] CHECK CONSTRAINT [fk_rep_rex_reporte_excel_tsubm];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rep_vxf_valor_x_filtro]  WITH CHECK ADD  CONSTRAINT [fk_rep_vxf_valor_x_filtro_rep_] FOREIGN KEY([vxf_codfxp])
REFERENCES [dbo].[rep_fxp_filtro_x_plantilla] ([fxp_codigo]); ALTER TABLE [dbo].[rep_vxf_valor_x_filtro] CHECK CONSTRAINT [fk_rep_vxf_valor_x_filtro_rep_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reporte_ramo_emi]  WITH CHECK ADD  CONSTRAINT [fk_reporte_ramo_emi_reporte] FOREIGN KEY([id_reporte], [cod_modulo], [cod_submodulo])
REFERENCES [dbo].[reporte] ([id_reporte], [cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[reporte_ramo_emi] CHECK CONSTRAINT [fk_reporte_ramo_emi_reporte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reporte_ramo_emi]  WITH CHECK ADD  CONSTRAINT [fk_reporte_ramo_emi_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[reporte_ramo_emi] CHECK CONSTRAINT [fk_reporte_ramo_emi_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reporte_xml_config]  WITH CHECK ADD  CONSTRAINT [fk_reporte_xml_config_reporte] FOREIGN KEY([id_reporte], [cod_modulo], [cod_submodulo])
REFERENCES [dbo].[reporte] ([id_reporte], [cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[reporte_xml_config] CHECK CONSTRAINT [fk_reporte_xml_config_reporte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reserva_pol_folio]  WITH CHECK ADD  CONSTRAINT [fk_treserva_pol_folio_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[reserva_pol_folio] CHECK CONSTRAINT [fk_treserva_pol_folio_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[reserva_retenida_personas]  WITH CHECK ADD  CONSTRAINT [fk_reserva_retenida_personas_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[reserva_retenida_personas] CHECK CONSTRAINT [fk_reserva_retenida_personas_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[rpte_detalle_reaseguros]  WITH CHECK ADD  CONSTRAINT [fk_rpte_detalle_reaseguros_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[rpte_detalle_reaseguros] CHECK CONSTRAINT [fk_rpte_detalle_reaseguros_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_axr_acc_x_rol]  WITH CHECK ADD  CONSTRAINT [fk_seg_axr_acc_x_rol_seg_acc_a] FOREIGN KEY([axr_codacc])
REFERENCES [dbo].[seg_acc_accion] ([acc_codigo]); ALTER TABLE [dbo].[seg_axr_acc_x_rol] CHECK CONSTRAINT [fk_seg_axr_acc_x_rol_seg_acc_a];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_axu_acc_x_usu]  WITH CHECK ADD  CONSTRAINT [fk_seg_axu_acc_x_usu_seg_acc_a] FOREIGN KEY([axu_codacc])
REFERENCES [dbo].[seg_acc_accion] ([acc_codigo]); ALTER TABLE [dbo].[seg_axu_acc_x_usu] CHECK CONSTRAINT [fk_seg_axu_acc_x_usu_seg_acc_a];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_axu_acc_x_usu]  WITH CHECK ADD  CONSTRAINT [fk_seg_axu_acc_x_usu_tusuario] FOREIGN KEY([axu_codusu])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[seg_axu_acc_x_usu] CHECK CONSTRAINT [fk_seg_axu_acc_x_usu_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_axu_acc_x_usu_excp]  WITH CHECK ADD  CONSTRAINT [fk_seg_axu_acc_x_usu_excp_seg_] FOREIGN KEY([acc_codigo])
REFERENCES [dbo].[seg_acc_accion] ([acc_codigo]); ALTER TABLE [dbo].[seg_axu_acc_x_usu_excp] CHECK CONSTRAINT [fk_seg_axu_acc_x_usu_excp_seg_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_ctr_control]  WITH CHECK ADD  CONSTRAINT [fk_seg_ctr_control_seg_vis_vis] FOREIGN KEY([ctr_codvis])
REFERENCES [dbo].[seg_vis_vista] ([vis_codigo]); ALTER TABLE [dbo].[seg_ctr_control] CHECK CONSTRAINT [fk_seg_ctr_control_seg_vis_vis];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_cxr_control_x_rol]  WITH CHECK ADD  CONSTRAINT [fk_seg_cxr_control_x_rol_seg_c] FOREIGN KEY([cxr_codctr])
REFERENCES [dbo].[seg_ctr_control] ([ctr_codigo]); ALTER TABLE [dbo].[seg_cxr_control_x_rol] CHECK CONSTRAINT [fk_seg_cxr_control_x_rol_seg_c];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_detalle_auditoria]  WITH CHECK ADD  CONSTRAINT [fk_seg_detalle_auditoria_seg_auditoria] FOREIGN KEY([id_auditoria])
REFERENCES [dbo].[seg_auditoria] ([cod_auditoria]); ALTER TABLE [dbo].[seg_detalle_auditoria] CHECK CONSTRAINT [fk_seg_detalle_auditoria_seg_auditoria];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_doc_x_usuario]  WITH CHECK ADD  CONSTRAINT [fk_seg_doc_x_usuario_tmodulo_s] FOREIGN KEY([cod_modulo])
REFERENCES [dbo].[tmodulo_sistema] ([cod_modulo]); ALTER TABLE [dbo].[seg_doc_x_usuario] CHECK CONSTRAINT [fk_seg_doc_x_usuario_tmodulo_s];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_doc_x_usuario]  WITH CHECK ADD  CONSTRAINT [fk_seg_doc_x_usuario_tsubmodul] FOREIGN KEY([cod_modulo], [cod_submodulo])
REFERENCES [dbo].[tsubmodulo_sistema] ([cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[seg_doc_x_usuario] CHECK CONSTRAINT [fk_seg_doc_x_usuario_tsubmodul];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_usuario_perfil]  WITH CHECK ADD  CONSTRAINT [fk_seg_usuario_perfil_seg_perf] FOREIGN KEY([id_perfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]); ALTER TABLE [dbo].[seg_usuario_perfil] CHECK CONSTRAINT [fk_seg_usuario_perfil_seg_perf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_usuario_perfil]  WITH NOCHECK ADD  CONSTRAINT [fk_seg_usuario_perfil_tusuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[seg_usuario_perfil] CHECK CONSTRAINT [fk_seg_usuario_perfil_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_usuario_persona]  WITH NOCHECK ADD  CONSTRAINT [fk_seg_usuario_persona_tusuari] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[seg_usuario_persona] CHECK CONSTRAINT [fk_seg_usuario_persona_tusuari];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[seg_usuario_sucursal]  WITH NOCHECK ADD  CONSTRAINT [fk_seg_usuario_sucursal_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[seg_usuario_sucursal] CHECK CONSTRAINT [fk_seg_usuario_sucursal_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[sise_bitacora_eventos]  WITH CHECK ADD  CONSTRAINT [FK_sise_tipo_bitacora] FOREIGN KEY([cod_tipo_bitacora])
REFERENCES [dbo].[ttipo_bitacora] ([cod_tipo_bitacora]); ALTER TABLE [dbo].[sise_bitacora_eventos] CHECK CONSTRAINT [FK_sise_tipo_bitacora];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[solicitud_grupo]  WITH CHECK ADD  CONSTRAINT [fk_solicitud_grupo_magente] FOREIGN KEY([cod_agente], [cod_tipo_agente])
REFERENCES [dbo].[magente] ([cod_agente], [cod_tipo_agente]); ALTER TABLE [dbo].[solicitud_grupo] CHECK CONSTRAINT [fk_solicitud_grupo_magente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[solicitud_grupo]  WITH CHECK ADD  CONSTRAINT [fk_solicitud_grupo_maseg_heade] FOREIGN KEY([cod_aseg])
REFERENCES [dbo].[maseg_header] ([cod_aseg]); ALTER TABLE [dbo].[solicitud_grupo] CHECK CONSTRAINT [fk_solicitud_grupo_maseg_heade];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[solicitud_grupo]  WITH CHECK ADD  CONSTRAINT [fk_solicitud_grupo_tinstitucio] FOREIGN KEY([cod_institucion])
REFERENCES [dbo].[tinstituciones_financieras] ([cod_institucion]); ALTER TABLE [dbo].[solicitud_grupo] CHECK CONSTRAINT [fk_solicitud_grupo_tinstitucio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[solicitud_grupo]  WITH CHECK ADD  CONSTRAINT [fk_solicitud_grupo_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[solicitud_grupo] CHECK CONSTRAINT [fk_solicitud_grupo_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_actividad_sise]  WITH CHECK ADD  CONSTRAINT [fk_stro_actividad_sise_tusuari] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario]); ALTER TABLE [dbo].[stro_actividad_sise] CHECK CONSTRAINT [fk_stro_actividad_sise_tusuari];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_desemp_cuota_deta]  WITH CHECK ADD  CONSTRAINT [fk_id_stro_op] FOREIGN KEY([id_stro_op])
REFERENCES [dbo].[stro_op_header] ([id_stro_op]); ALTER TABLE [dbo].[stro_desemp_cuota_deta] CHECK CONSTRAINT [fk_id_stro_op];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_det_orden_compra]  WITH CHECK ADD  CONSTRAINT [fk_stro_det_orden_compra_stro_] FOREIGN KEY([id_stro], [nro_oc])
REFERENCES [dbo].[stro_orden_compra] ([id_stro], [nro_oc]); ALTER TABLE [dbo].[stro_det_orden_compra] CHECK CONSTRAINT [fk_stro_det_orden_compra_stro_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_documents]  WITH CHECK ADD  CONSTRAINT [fk_stro_documents_stro_header] FOREIGN KEY([id_stro])
REFERENCES [dbo].[stro_header] ([id_stro]); ALTER TABLE [dbo].[stro_documents] CHECK CONSTRAINT [fk_stro_documents_stro_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_estado_company]  WITH CHECK ADD  CONSTRAINT [fk_estado_sin_abierto] FOREIGN KEY([cod_abierto])
REFERENCES [dbo].[testado_sin] ([cod_estado]); ALTER TABLE [dbo].[stro_estado_company] CHECK CONSTRAINT [fk_estado_sin_abierto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_estado_company]  WITH CHECK ADD  CONSTRAINT [fk_estado_sin_cerrado] FOREIGN KEY([cod_cerrado])
REFERENCES [dbo].[testado_sin] ([cod_estado]); ALTER TABLE [dbo].[stro_estado_company] CHECK CONSTRAINT [fk_estado_sin_cerrado];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_estado_company]  WITH CHECK ADD  CONSTRAINT [fk_estado_sin_pagado] FOREIGN KEY([cod_pagado])
REFERENCES [dbo].[testado_sin] ([cod_estado]); ALTER TABLE [dbo].[stro_estado_company] CHECK CONSTRAINT [fk_estado_sin_pagado];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_estado_company]  WITH CHECK ADD  CONSTRAINT [fk_estado_sin_pago] FOREIGN KEY([cod_sin_pagado])
REFERENCES [dbo].[testado_sin] ([cod_estado]); ALTER TABLE [dbo].[stro_estado_company] CHECK CONSTRAINT [fk_estado_sin_pago];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_estado_company]  WITH CHECK ADD  CONSTRAINT [fk_estado_sin_reabierto] FOREIGN KEY([cod_reabierto])
REFERENCES [dbo].[testado_sin] ([cod_estado]); ALTER TABLE [dbo].[stro_estado_company] CHECK CONSTRAINT [fk_estado_sin_reabierto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_header_mpres] FOREIGN KEY([cod_ajustador])
REFERENCES [dbo].[mpres] ([cod_pres]); ALTER TABLE [dbo].[stro_header] CHECK CONSTRAINT [fk_stro_header_mpres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_header_mpres__inicial] FOREIGN KEY([cod_ajustador_inicial])
REFERENCES [dbo].[mpres] ([cod_pres]); ALTER TABLE [dbo].[stro_header] CHECK CONSTRAINT [fk_stro_header_mpres__inicial];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_header_tcausa_stro] FOREIGN KEY([cod_ramo], [cod_causa])
REFERENCES [dbo].[tcausa_stro] ([cod_ramo], [cod_causa]); ALTER TABLE [dbo].[stro_header] CHECK CONSTRAINT [fk_stro_header_tcausa_stro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_header_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[stro_header] CHECK CONSTRAINT [fk_stro_header_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_header_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[stro_header] CHECK CONSTRAINT [fk_stro_header_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_header_tabona] FOREIGN KEY([cod_quien_abona])
REFERENCES [dbo].[tabona] ([cod_abona]); ALTER TABLE [dbo].[stro_op_header] CHECK CONSTRAINT [fk_stro_op_header_tabona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_header_tautoriz_mov] FOREIGN KEY([cod_movimiento])
REFERENCES [dbo].[tautoriz_movimiento] ([cod_movimiento]); ALTER TABLE [dbo].[stro_op_header] CHECK CONSTRAINT [fk_stro_op_header_tautoriz_mov];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_header_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[stro_op_header] CHECK CONSTRAINT [fk_stro_op_header_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_header]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_header_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[stro_op_header] CHECK CONSTRAINT [fk_stro_op_header_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_pagos]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_pagos_stro_op_heade] FOREIGN KEY([id_stro_op])
REFERENCES [dbo].[stro_op_header] ([id_stro_op]); ALTER TABLE [dbo].[stro_op_pagos] CHECK CONSTRAINT [fk_stro_op_pagos_stro_op_heade];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_pagos_cpto]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_pagos_cpto_tclase_p] FOREIGN KEY([cod_clase_pago])
REFERENCES [dbo].[tclase_pago] ([cod_clase_pago]); ALTER TABLE [dbo].[stro_op_pagos_cpto] CHECK CONSTRAINT [fk_stro_op_pagos_cpto_tclase_p];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_pagos_cpto]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_pagos_cpto_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[stro_op_pagos_cpto] CHECK CONSTRAINT [fk_stro_op_pagos_cpto_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_pagos_impuesto_grupo]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_pagos_impuesto_g_01] FOREIGN KEY([cod_impuesto], [cod_grupo])
REFERENCES [dbo].[timpuesto_grupo] ([cod_impuesto], [cod_grupo]); ALTER TABLE [dbo].[stro_op_pagos_impuesto_grupo] CHECK CONSTRAINT [fk_stro_op_pagos_impuesto_g_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[stro_op_pagos_impuesto_grupo_wkf]  WITH CHECK ADD  CONSTRAINT [fk_stro_op_pagos_impuesto_grup] FOREIGN KEY([cod_impuesto], [cod_grupo])
REFERENCES [dbo].[timpuesto_grupo] ([cod_impuesto], [cod_grupo]); ALTER TABLE [dbo].[stro_op_pagos_impuesto_grupo_wkf] CHECK CONSTRAINT [fk_stro_op_pagos_impuesto_grup];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tactividad_sise_det]  WITH CHECK ADD  CONSTRAINT [fk_tactividad_sise_det_tactivi] FOREIGN KEY([cod_actividad])
REFERENCES [dbo].[tactividad_sise] ([cod_actividad]); ALTER TABLE [dbo].[tactividad_sise_det] CHECK CONSTRAINT [fk_tactividad_sise_det_tactivi];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tactividad_sise_x_rol]  WITH CHECK ADD  CONSTRAINT [fk_tactividad_sise_x_rol_ta_01] FOREIGN KEY([cod_actividad])
REFERENCES [dbo].[tactividad_sise] ([cod_actividad]); ALTER TABLE [dbo].[tactividad_sise_x_rol] CHECK CONSTRAINT [fk_tactividad_sise_x_rol_ta_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tactividad_sise_x_rol]  WITH CHECK ADD  CONSTRAINT [fk_tactividad_sise_x_rol_tacti] FOREIGN KEY([cod_detalle])
REFERENCES [dbo].[tactividad_sise_det] ([cod_detalle]); ALTER TABLE [dbo].[tactividad_sise_x_rol] CHECK CONSTRAINT [fk_tactividad_sise_x_rol_tacti];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tactividad_x_proceso]  WITH CHECK ADD  CONSTRAINT [fk_tactividad_x_proceso_tactiv] FOREIGN KEY([cod_actividad])
REFERENCES [dbo].[tactividad_sise] ([cod_actividad]); ALTER TABLE [dbo].[tactividad_x_proceso] CHECK CONSTRAINT [fk_tactividad_x_proceso_tactiv];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tactividad_x_proceso]  WITH CHECK ADD  CONSTRAINT [fk_tactividad_x_proceso_tproce] FOREIGN KEY([cod_proceso])
REFERENCES [dbo].[tproceso_sise] ([cod_proceso]); ALTER TABLE [dbo].[tactividad_x_proceso] CHECK CONSTRAINT [fk_tactividad_x_proceso_tproce];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tactividades_sise_rol]  WITH CHECK ADD  CONSTRAINT [fk_tactividades_sise_rol_tmodu] FOREIGN KEY([cod_modulo])
REFERENCES [dbo].[tmodulo_sistema] ([cod_modulo]); ALTER TABLE [dbo].[tactividades_sise_rol] CHECK CONSTRAINT [fk_tactividades_sise_rol_tmodu];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tanexo_mi_y_mf]  WITH CHECK ADD  CONSTRAINT [fk_tanexo_mi_y_mf_tperiodo_fac] FOREIGN KEY([cod_periodo_fact])
REFERENCES [dbo].[tperiodo_facturacion] ([cod_periodo_fact]); ALTER TABLE [dbo].[tanexo_mi_y_mf] CHECK CONSTRAINT [fk_tanexo_mi_y_mf_tperiodo_fac];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tarqueo_caja_detalle]  WITH CHECK ADD  CONSTRAINT [fk_tarqueo_caja_detalle_tarque] FOREIGN KEY([cod_arqueo])
REFERENCES [dbo].[tarqueo_caja_header] ([cod_arqueo]); ALTER TABLE [dbo].[tarqueo_caja_detalle] CHECK CONSTRAINT [fk_tarqueo_caja_detalle_tarque];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tarqueo_caja_header]  WITH CHECK ADD FOREIGN KEY([cod_suc_apertura_caja])
REFERENCES [dbo].[tsuc_apertura_caja] ([cod_suc_apertura_caja]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tbanco]  WITH CHECK ADD  CONSTRAINT [fk_tbanco_tbanco_plaza] FOREIGN KEY([cod_plaza])
REFERENCES [dbo].[tbanco_plaza] ([cod_plaza]); ALTER TABLE [dbo].[tbanco] CHECK CONSTRAINT [fk_tbanco_tbanco_plaza];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tbanco_egreso]  WITH CHECK ADD  CONSTRAINT [fk_tbanco_egreso_tbanco] FOREIGN KEY([cod_banco])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[tbanco_egreso] CHECK CONSTRAINT [fk_tbanco_egreso_tbanco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tbanco_egreso]  WITH CHECK ADD  CONSTRAINT [fk_tbanco_egreso_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tbanco_egreso] CHECK CONSTRAINT [fk_tbanco_egreso_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tbanco_egreso]  WITH CHECK ADD  CONSTRAINT [fk_tbanco_egreso_ttipo_cta_bco] FOREIGN KEY([cod_tipo_cta_bco])
REFERENCES [dbo].[ttipo_cta_bco] ([cod_tipo_cta_bco]); ALTER TABLE [dbo].[tbanco_egreso] CHECK CONSTRAINT [fk_tbanco_egreso_ttipo_cta_bco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tbanco_mov]  WITH CHECK ADD  CONSTRAINT [fk_tbanco_mov_tbanco] FOREIGN KEY([cod_banco])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[tbanco_mov] CHECK CONSTRAINT [fk_tbanco_mov_tbanco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tbanco_mov]  WITH CHECK ADD  CONSTRAINT [fk_tbanco_mov_tmov_bancario] FOREIGN KEY([cod_mov_sise])
REFERENCES [dbo].[tmov_bancario] ([cod_mov_sise]); ALTER TABLE [dbo].[tbanco_mov] CHECK CONSTRAINT [fk_tbanco_mov_tmov_bancario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tbeneficio_gm]  WITH CHECK ADD  CONSTRAINT [fk_tbeneficio_gm_tunidad_gm] FOREIGN KEY([cod_unidad])
REFERENCES [dbo].[tunidad_gm] ([cod_unidad]); ALTER TABLE [dbo].[tbeneficio_gm] CHECK CONSTRAINT [fk_tbeneficio_gm_tunidad_gm];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcambio]  WITH CHECK ADD  CONSTRAINT [fk_tcambio_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[tcambio] CHECK CONSTRAINT [fk_tcambio_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcampos_impresion]  WITH CHECK ADD  CONSTRAINT [fk_tcampos_impresion_taccion_i] FOREIGN KEY([cod_accion])
REFERENCES [dbo].[taccion_impresion] ([cod_accion]); ALTER TABLE [dbo].[tcampos_impresion] CHECK CONSTRAINT [fk_tcampos_impresion_taccion_i];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcargo_empleado]  WITH CHECK ADD  CONSTRAINT [fk_tcargo_emp_tdepto_emp] FOREIGN KEY([cod_dpto_empleado])
REFERENCES [dbo].[tdepartamento_empleado] ([cod_depto_empleado]); ALTER TABLE [dbo].[tcargo_empleado] CHECK CONSTRAINT [fk_tcargo_emp_tdepto_emp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcategoria_det]  WITH CHECK ADD  CONSTRAINT [fk_tcategoria_det_tcategoria] FOREIGN KEY([cod_ramo], [cod_categ])
REFERENCES [dbo].[tcategoria] ([cod_ramo], [cod_categ]); ALTER TABLE [dbo].[tcategoria_det] CHECK CONSTRAINT [fk_tcategoria_det_tcategoria];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcausa_stro_amparo]  WITH CHECK ADD  CONSTRAINT [fk_tcausa_stro_amparo_tcausa_s] FOREIGN KEY([cod_ramo], [cod_causa])
REFERENCES [dbo].[tcausa_stro] ([cod_ramo], [cod_causa]); ALTER TABLE [dbo].[tcausa_stro_amparo] CHECK CONSTRAINT [fk_tcausa_stro_amparo_tcausa_s];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tccosto]  WITH CHECK ADD  CONSTRAINT [fk_tccosto_tccosto_tipo] FOREIGN KEY([cod_tipo_ccosto])
REFERENCES [dbo].[tccosto_tipo] ([cod_tipo_ccosto]); ALTER TABLE [dbo].[tccosto] CHECK CONSTRAINT [fk_tccosto_tccosto_tipo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tccosto_asociado]  WITH CHECK ADD  CONSTRAINT [fk_tccosto_asociado_tccosto] FOREIGN KEY([cod_ccosto])
REFERENCES [dbo].[tccosto] ([cod_ccosto]); ALTER TABLE [dbo].[tccosto_asociado] CHECK CONSTRAINT [fk_tccosto_asociado_tccosto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tccosto_cta_cb_distr]  WITH CHECK ADD  CONSTRAINT [fk_tccosto_cta_cb_distr_tccost] FOREIGN KEY([cod_tipo_distr])
REFERENCES [dbo].[tccosto_tipo_distr] ([cod_tipo_distr]); ALTER TABLE [dbo].[tccosto_cta_cb_distr] CHECK CONSTRAINT [fk_tccosto_cta_cb_distr_tccost];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tccosto_tipo_distr_total]  WITH CHECK ADD  CONSTRAINT [fk_tccosto_tipo_distr_total_tc] FOREIGN KEY([cod_tipo_distr])
REFERENCES [dbo].[tccosto_tipo_distr] ([cod_tipo_distr]); ALTER TABLE [dbo].[tccosto_tipo_distr_total] CHECK CONSTRAINT [fk_tccosto_tipo_distr_total_tc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tccosto_tipo_distr_unidades]  WITH CHECK ADD  CONSTRAINT [fk_tccosto_tipo_distr_unida_01] FOREIGN KEY([cod_ccosto])
REFERENCES [dbo].[tccosto] ([cod_ccosto]); ALTER TABLE [dbo].[tccosto_tipo_distr_unidades] CHECK CONSTRAINT [fk_tccosto_tipo_distr_unida_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tccosto_tipo_distr_unidades]  WITH CHECK ADD  CONSTRAINT [fk_tccosto_tipo_distr_unidades] FOREIGN KEY([cod_tipo_distr])
REFERENCES [dbo].[tccosto_tipo_distr] ([cod_tipo_distr]); ALTER TABLE [dbo].[tccosto_tipo_distr_unidades] CHECK CONSTRAINT [fk_tccosto_tipo_distr_unidades];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcgarantia_despliegue]  WITH CHECK ADD  CONSTRAINT [fk_tcgarantia_despliegue_ttipo] FOREIGN KEY([cod_tipo_cgarantia])
REFERENCES [dbo].[ttipo_cgarantia] ([cod_tipo_cgarantia]); ALTER TABLE [dbo].[tcgarantia_despliegue] CHECK CONSTRAINT [fk_tcgarantia_despliegue_ttipo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tclase_movimiento_estim]  WITH CHECK ADD  CONSTRAINT [fk_tclase_movimiento_estim_tau] FOREIGN KEY([cod_movimiento])
REFERENCES [dbo].[tautoriz_movimiento] ([cod_movimiento]); ALTER TABLE [dbo].[tclase_movimiento_estim] CHECK CONSTRAINT [fk_tclase_movimiento_estim_tau];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tclase_movimiento_estim]  WITH CHECK ADD  CONSTRAINT [fk_tclase_movimiento_estim_tcl] FOREIGN KEY([cod_clase_pago])
REFERENCES [dbo].[tclase_pago] ([cod_clase_pago]); ALTER TABLE [dbo].[tclase_movimiento_estim] CHECK CONSTRAINT [fk_tclase_movimiento_estim_tcl];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tclase_movimiento_estim]  WITH CHECK ADD  CONSTRAINT [fk_tclase_movimiento_estim_tco] FOREIGN KEY([cod_estim])
REFERENCES [dbo].[tcod_estim] ([cod_estim]); ALTER TABLE [dbo].[tclase_movimiento_estim] CHECK CONSTRAINT [fk_tclase_movimiento_estim_tco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcob_formato_det]  WITH CHECK ADD  CONSTRAINT [fk_tcob_formato_det_tcob_formato] FOREIGN KEY([cod_formato], [cod_tipo_formato])
REFERENCES [dbo].[tcob_formato] ([cod_formato], [cod_tipo_formato]); ALTER TABLE [dbo].[tcob_formato_det] CHECK CONSTRAINT [fk_tcob_formato_det_tcob_formato];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcobertura_vida]  WITH CHECK ADD  CONSTRAINT [fk_tcobertura_vida_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tcobertura_vida] CHECK CONSTRAINT [fk_tcobertura_vida_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcobertura_vida]  WITH CHECK ADD  CONSTRAINT [fk_tcobertura_vida_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[tcobertura_vida] CHECK CONSTRAINT [fk_tcobertura_vida_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcobertura_vida]  WITH CHECK ADD  CONSTRAINT [fk_tcobertura_vida_tsubramo] FOREIGN KEY([cod_ramo_tecnico], [cod_subramo_tecnico])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[tcobertura_vida] CHECK CONSTRAINT [fk_tcobertura_vida_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcol_lineas_varios]  WITH CHECK ADD  CONSTRAINT [fk_tcol_lineas_varios_prm_coma] FOREIGN KEY([id_comando_sql])
REFERENCES [dbo].[prm_comando_sql] ([id]); ALTER TABLE [dbo].[tcol_lineas_varios] CHECK CONSTRAINT [fk_tcol_lineas_varios_prm_coma];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcolonia]  WITH CHECK ADD  CONSTRAINT [fk_tcolonia_tciudad] FOREIGN KEY([cod_pais], [cod_dpto], [cod_ciudad])
REFERENCES [dbo].[tciudad] ([cod_pais], [cod_dpto], [cod_ciudad]); ALTER TABLE [dbo].[tcolonia] CHECK CONSTRAINT [fk_tcolonia_tciudad];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcolonia]  WITH CHECK ADD  CONSTRAINT [fk_tcolonia_tmunicipio] FOREIGN KEY([cod_pais], [cod_dpto], [cod_municipio])
REFERENCES [dbo].[tmunicipio] ([cod_pais], [cod_dpto], [cod_municipio]); ALTER TABLE [dbo].[tcolonia] CHECK CONSTRAINT [fk_tcolonia_tmunicipio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcon_busqueda]  WITH NOCHECK ADD  CONSTRAINT [fk_tcon_busqueda_tsubmodulo_sistema] FOREIGN KEY([id_modulo], [id_submodulo])
REFERENCES [dbo].[tsubmodulo_sistema] ([cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[tcon_busqueda] CHECK CONSTRAINT [fk_tcon_busqueda_tsubmodulo_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcon_busqueda_criterio]  WITH CHECK ADD  CONSTRAINT [fk_tcon_busqueda_criterio_tcon] FOREIGN KEY([cod_busqueda], [cod_tipo_criterio])
REFERENCES [dbo].[tcon_busqueda_tipo_criterio] ([cod_busqueda], [cod_tipo_criterio]); ALTER TABLE [dbo].[tcon_busqueda_criterio] CHECK CONSTRAINT [fk_tcon_busqueda_criterio_tcon];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcon_busqueda_tipo_crit_join]  WITH CHECK ADD  CONSTRAINT [fk_tcon_busqueda_tipo_crit__01] FOREIGN KEY([id_join])
REFERENCES [dbo].[tcon_busqueda_join] ([id_join]); ALTER TABLE [dbo].[tcon_busqueda_tipo_crit_join] CHECK CONSTRAINT [fk_tcon_busqueda_tipo_crit__01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcon_busqueda_tipo_crit_join]  WITH CHECK ADD  CONSTRAINT [fk_tcon_busqueda_tipo_crit_joi] FOREIGN KEY([cod_busqueda], [cod_tipo_criterio])
REFERENCES [dbo].[tcon_busqueda_tipo_criterio] ([cod_busqueda], [cod_tipo_criterio]); ALTER TABLE [dbo].[tcon_busqueda_tipo_crit_join] CHECK CONSTRAINT [fk_tcon_busqueda_tipo_crit_joi];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcon_busqueda_tipo_criterio]  WITH CHECK ADD  CONSTRAINT [fk_tcon_busqueda_tipo_criterio] FOREIGN KEY([cod_busqueda])
REFERENCES [dbo].[tcon_busqueda_modulo] ([cod_busqueda]); ALTER TABLE [dbo].[tcon_busqueda_tipo_criterio] CHECK CONSTRAINT [fk_tcon_busqueda_tipo_criterio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcondicion_impuesto]  WITH CHECK ADD  CONSTRAINT [fk_tcondicion_impuesto_timpues] FOREIGN KEY([cod_impuesto])
REFERENCES [dbo].[timpuesto] ([cod_impuesto]); ALTER TABLE [dbo].[tcondicion_impuesto] CHECK CONSTRAINT [fk_tcondicion_impuesto_timpues];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tconfig_comisiones]  WITH CHECK ADD  CONSTRAINT [fk_tconfig_comisiones_tvar_comis] FOREIGN KEY([cod_variacion_comision])
REFERENCES [dbo].[tvariacion_comision] ([cod_variacion_comision]); ALTER TABLE [dbo].[tconfig_comisiones] CHECK CONSTRAINT [fk_tconfig_comisiones_tvar_comis];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrol_ingresos]  WITH CHECK ADD  CONSTRAINT [fk_tcontrol_ingresos_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tcontrol_ingresos] CHECK CONSTRAINT [fk_tcontrol_ingresos_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrol_metas]  WITH NOCHECK ADD  CONSTRAINT [fk_tcontrol_metas_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tcontrol_metas] CHECK CONSTRAINT [fk_tcontrol_metas_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrol_metas_grupo]  WITH NOCHECK ADD  CONSTRAINT [fk_tcontrol_metas_grupo_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tcontrol_metas_grupo] CHECK CONSTRAINT [fk_tcontrol_metas_grupo_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrolexp]  WITH CHECK ADD  CONSTRAINT [FK_tcontrolexp_testatusexp] FOREIGN KEY([estatus])
REFERENCES [dbo].[testatusexp] ([id_estatus])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tcontrolexp] CHECK CONSTRAINT [FK_tcontrolexp_testatusexp];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrolexp]  WITH CHECK ADD  CONSTRAINT [fk_tcontrolexp_tformulario_ive] FOREIGN KEY([cod_formulario])
REFERENCES [dbo].[tformulario_ive] ([cod_Formulario]); ALTER TABLE [dbo].[tcontrolexp] CHECK CONSTRAINT [fk_tcontrolexp_tformulario_ive];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrolexp]  WITH CHECK ADD  CONSTRAINT [fk_tcontrolexp_tsu_recibe] FOREIGN KEY([cod_suc_recibe])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tcontrolexp] CHECK CONSTRAINT [fk_tcontrolexp_tsu_recibe];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrolexp]  WITH CHECK ADD  CONSTRAINT [fk_tcontrolexp_tsu_remite] FOREIGN KEY([cod_suc_remite])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tcontrolexp] CHECK CONSTRAINT [fk_tcontrolexp_tsu_remite];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcontrolexp]  WITH CHECK ADD  CONSTRAINT [FK_tcontrolexp_ttipoformulario] FOREIGN KEY([tipoformulario])
REFERENCES [dbo].[ttipoformulario] ([id_tipoformulario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tcontrolexp] CHECK CONSTRAINT [FK_tcontrolexp_ttipoformulario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcorrela_au_adic]  WITH CHECK ADD  CONSTRAINT [fk_tcorrela_au_adic_tcorrela_a] FOREIGN KEY([cod_unif], [cod_tarifa], [cod_correla])
REFERENCES [dbo].[tcorrela_au] ([cod_unif], [cod_tarifa], [cod_correla]); ALTER TABLE [dbo].[tcorrela_au_adic] CHECK CONSTRAINT [fk_tcorrela_au_adic_tcorrela_a];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcorrela_au_adic]  WITH CHECK ADD  CONSTRAINT [fk_tcorrela_au_adic_textrc] FOREIGN KEY([cod_textrc])
REFERENCES [dbo].[textrc] ([cod_textrc]); ALTER TABLE [dbo].[tcorrela_au_adic] CHECK CONSTRAINT [fk_tcorrela_au_adic_textrc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcorrela_au_adic]  WITH CHECK ADD  CONSTRAINT [fk_tcorrela_au_adic_textrc_det] FOREIGN KEY([cod_textrc], [cod_ind_textrc])
REFERENCES [dbo].[textrc_det] ([cod_textrc], [cod_ind_textrc]); ALTER TABLE [dbo].[tcorrela_au_adic] CHECK CONSTRAINT [fk_tcorrela_au_adic_textrc_det];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcorto_plazo_val]  WITH CHECK ADD  CONSTRAINT [fk_tcorto_plazo_val_tcorto_pla] FOREIGN KEY([cod_ramo], [cod_cto_plazo])
REFERENCES [dbo].[tcorto_plazo] ([cod_ramo], [cod_cto_plazo]); ALTER TABLE [dbo].[tcorto_plazo_val] CHECK CONSTRAINT [fk_tcorto_plazo_val_tcorto_pla];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcpto_pago_ctacte_suc]  WITH CHECK ADD  CONSTRAINT [fk_tcpto_pago_ctacte_suc_tcpto_pago_egreso_suc] FOREIGN KEY([cod_cpto_egreso], [cod_suc])
REFERENCES [dbo].[tcpto_pago_egreso_suc] ([cod_cpto], [cod_suc]); ALTER TABLE [dbo].[tcpto_pago_ctacte_suc] CHECK CONSTRAINT [fk_tcpto_pago_ctacte_suc_tcpto_pago_egreso_suc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcpto_pago_egreso_suc]  WITH CHECK ADD  CONSTRAINT [fk_tcpto_pago_egreso_suc_tclas] FOREIGN KEY([cod_clase_pago])
REFERENCES [dbo].[tclase_pago] ([cod_clase_pago]); ALTER TABLE [dbo].[tcpto_pago_egreso_suc] CHECK CONSTRAINT [fk_tcpto_pago_egreso_suc_tclas];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcpto_pago_egreso_suc]  WITH CHECK ADD  CONSTRAINT [fk_tcpto_pago_egreso_suc_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tcpto_pago_egreso_suc] CHECK CONSTRAINT [fk_tcpto_pago_egreso_suc_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcrystal_reporte]  WITH CHECK ADD  CONSTRAINT [fk_tcrystal_reporte_tcrystal_funcionalidad] FOREIGN KEY([cod_funcionalidad])
REFERENCES [dbo].[tcrystal_funcionalidad] ([cod_funcionalidad]); ALTER TABLE [dbo].[tcrystal_reporte] CHECK CONSTRAINT [fk_tcrystal_reporte_tcrystal_funcionalidad];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcrystal_reporte_filtro]  WITH CHECK ADD  CONSTRAINT [fk_tcrystal_reporte_filtro_tcrystal_reporte] FOREIGN KEY([cod_reporte])
REFERENCES [dbo].[tcrystal_reporte] ([cod_reporte]); ALTER TABLE [dbo].[tcrystal_reporte_filtro] CHECK CONSTRAINT [fk_tcrystal_reporte_filtro_tcrystal_reporte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcrystal_reporte_formula]  WITH CHECK ADD  CONSTRAINT [fk_tcrystal_reporte_formula_tcrystal_reporte] FOREIGN KEY([cod_reporte])
REFERENCES [dbo].[tcrystal_reporte] ([cod_reporte]); ALTER TABLE [dbo].[tcrystal_reporte_formula] CHECK CONSTRAINT [fk_tcrystal_reporte_formula_tcrystal_reporte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcrystal_reporte_sp_param]  WITH CHECK ADD  CONSTRAINT [fk_tcrystal_reporte_sp_param_tcrystal_reporte] FOREIGN KEY([cod_reporte])
REFERENCES [dbo].[tcrystal_reporte] ([cod_reporte]); ALTER TABLE [dbo].[tcrystal_reporte_sp_param] CHECK CONSTRAINT [fk_tcrystal_reporte_sp_param_tcrystal_reporte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcta_cb]  WITH CHECK ADD  CONSTRAINT [fk_tcta_cb_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[tcta_cb] CHECK CONSTRAINT [fk_tcta_cb_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcta_cb]  WITH CHECK ADD  CONSTRAINT [fk_tcta_cb_tsub_cuadro_res] FOREIGN KEY([cod_cuadro_res], [cod_sub_cuadro_res])
REFERENCES [dbo].[tsub_cuadro_res] ([cod_cuadro_res], [cod_sub_cuadro_res]); ALTER TABLE [dbo].[tcta_cb] CHECK CONSTRAINT [fk_tcta_cb_tsub_cuadro_res];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcta_cb]  WITH CHECK ADD  CONSTRAINT [fk_tcta_cb_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tcta_cb] CHECK CONSTRAINT [fk_tcta_cb_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcta_cb_rsr]  WITH CHECK ADD  CONSTRAINT [fk_tcta_cb_rsr_tcta_cb] FOREIGN KEY([cod_cta_cb])
REFERENCES [dbo].[tcta_cb] ([cod_cta_cb])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tcta_cb_rsr] CHECK CONSTRAINT [fk_tcta_cb_rsr_tcta_cb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tcta_cb_rsr]  WITH CHECK ADD  CONSTRAINT [fk_tcta_cb_rsr_tsubramo] FOREIGN KEY([cod_ramo], [cod_subramo])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[tcta_cb_rsr] CHECK CONSTRAINT [fk_tcta_cb_rsr_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdeducible]  WITH CHECK ADD  CONSTRAINT [fk_tdeducible_tdeducible_aplic] FOREIGN KEY([cod_deduc_aplica])
REFERENCES [dbo].[tdeducible_aplica] ([cod_deduc_aplica]); ALTER TABLE [dbo].[tdeducible] CHECK CONSTRAINT [fk_tdeducible_tdeducible_aplic];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdeducible_plan]  WITH CHECK ADD  CONSTRAINT [fk_tdeducible_plan_tdeducible_aplic] FOREIGN KEY([cod_deduc_aplica])
REFERENCES [dbo].[tdeducible_aplica] ([cod_deduc_aplica]); ALTER TABLE [dbo].[tdeducible_plan] CHECK CONSTRAINT [fk_tdeducible_plan_tdeducible_aplic];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdeducible_plan]  WITH CHECK ADD  CONSTRAINT [fk_tdeducible_plan_tunidad_deduc] FOREIGN KEY([cod_unidad_deduc])
REFERENCES [dbo].[tunidad_deduc] ([cod_unidad_deduc]); ALTER TABLE [dbo].[tdeducible_plan] CHECK CONSTRAINT [fk_tdeducible_plan_tunidad_deduc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdot_firma]  WITH CHECK ADD  CONSTRAINT [fk_tdot_firma_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tdot_firma] CHECK CONSTRAINT [fk_tdot_firma_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdot_firma_bitacora]  WITH CHECK ADD  CONSTRAINT [fk_tdot_firma__bitacoratusuario1] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tdot_firma_bitacora] CHECK CONSTRAINT [fk_tdot_firma__bitacoratusuario1];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdot_firma_bitacora]  WITH CHECK ADD  CONSTRAINT [fk_tdot_firma_bitacora_tdot_firma] FOREIGN KEY([cod_dot_firma])
REFERENCES [dbo].[tdot_firma] ([cod_dot_firma]); ALTER TABLE [dbo].[tdot_firma_bitacora] CHECK CONSTRAINT [fk_tdot_firma_bitacora_tdot_firma];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdot_firma_bitacora]  WITH CHECK ADD  CONSTRAINT [fk_tdot_firma_bitacora_tusuario] FOREIGN KEY([cod_usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tdot_firma_bitacora] CHECK CONSTRAINT [fk_tdot_firma_bitacora_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdot_firma_usuario]  WITH CHECK ADD  CONSTRAINT [fk_tdot_firma_usuario_tdot_firma] FOREIGN KEY([cod_dot_firma])
REFERENCES [dbo].[tdot_firma] ([cod_dot_firma]); ALTER TABLE [dbo].[tdot_firma_usuario] CHECK CONSTRAINT [fk_tdot_firma_usuario_tdot_firma];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdpto]  WITH CHECK ADD  CONSTRAINT [fk_tdpto_tpais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[tdpto] CHECK CONSTRAINT [fk_tdpto_tpais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdynamicview_parameters]  WITH CHECK ADD  CONSTRAINT [fk_condicion] FOREIGN KEY([condicion])
REFERENCES [dbo].[conditional_operators] ([id]); ALTER TABLE [dbo].[tdynamicview_parameters] CHECK CONSTRAINT [fk_condicion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdynamicview_parameters]  WITH CHECK ADD  CONSTRAINT [fk_id_view] FOREIGN KEY([id_view])
REFERENCES [dbo].[tdynamicview] ([idDynamicView]); ALTER TABLE [dbo].[tdynamicview_parameters] CHECK CONSTRAINT [fk_id_view];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdynamicview_validaciones]  WITH CHECK ADD  CONSTRAINT [FK_tdynamicview_validaciones] FOREIGN KEY([idDynamicView])
REFERENCES [dbo].[tdynamicview] ([idDynamicView]); ALTER TABLE [dbo].[tdynamicview_validaciones] CHECK CONSTRAINT [FK_tdynamicview_validaciones];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tdynamicview_validaciones_det]  WITH CHECK ADD  CONSTRAINT [FK_tdynamicview_validaciones_det] FOREIGN KEY([idDynamicView], [id_detail_value])
REFERENCES [dbo].[tdynamicview_detail] ([idDynamicView], [idDetail]); ALTER TABLE [dbo].[tdynamicview_validaciones_det] CHECK CONSTRAINT [FK_tdynamicview_validaciones_det];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_conceptos_afectados]  WITH CHECK ADD  CONSTRAINT [fk_te_conceptos_afectados_tiso] FOREIGN KEY([cod_source])
REFERENCES [dbo].[tiso_source] ([cod_source]); ALTER TABLE [dbo].[te_conceptos_afectados] CHECK CONSTRAINT [fk_te_conceptos_afectados_tiso];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_pregunta]  WITH CHECK ADD  CONSTRAINT [fk_te_pregunta_te_tipo_pregunt] FOREIGN KEY([cod_tipo_pregunta])
REFERENCES [dbo].[te_tipo_preguntas] ([cod_tipo_pregunta]); ALTER TABLE [dbo].[te_pregunta] CHECK CONSTRAINT [fk_te_pregunta_te_tipo_pregunt];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_amparo_adic]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_amparo_adic_te_] FOREIGN KEY([cod_ramo_cial], [cod_producto], [cod_ramo_ppal], [cod_subramo_ppal], [cod_amparo_ppal])
REFERENCES [dbo].[te_producto_amparo_ppal] ([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo]); ALTER TABLE [dbo].[te_producto_amparo_adic] CHECK CONSTRAINT [fk_te_producto_amparo_adic_te_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_amparo_ppal]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_amparo_ppal_te_] FOREIGN KEY([cod_ramo_cial], [cod_producto])
REFERENCES [dbo].[te_producto] ([cod_ramo], [cod_producto]); ALTER TABLE [dbo].[te_producto_amparo_ppal] CHECK CONSTRAINT [fk_te_producto_amparo_ppal_te_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_categ_ppal_rango]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_categ_ppal_rang] FOREIGN KEY([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo], [cod_objeto], [cod_categ])
REFERENCES [dbo].[te_producto_categoria_ppal] ([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo], [cod_objeto], [cod_categ]); ALTER TABLE [dbo].[te_producto_categ_ppal_rango] CHECK CONSTRAINT [fk_te_producto_categ_ppal_rang];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_categoria_adic]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_categoria_adic_] FOREIGN KEY([cod_ramo_cial], [cod_producto], [cod_ramo_ppal], [cod_subramo_ppal], [cod_amparo_ppal], [cod_ramo], [cod_subramo], [cod_amparo])
REFERENCES [dbo].[te_producto_amparo_adic] ([cod_ramo_cial], [cod_producto], [cod_ramo_ppal], [cod_subramo_ppal], [cod_amparo_ppal], [cod_ramo], [cod_subramo], [cod_amparo]); ALTER TABLE [dbo].[te_producto_categoria_adic] CHECK CONSTRAINT [fk_te_producto_categoria_adic_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_categoria_ppal]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_categoria_ppal_] FOREIGN KEY([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo], [cod_objeto])
REFERENCES [dbo].[te_producto_objseg_ppal] ([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo], [cod_objeto]); ALTER TABLE [dbo].[te_producto_categoria_ppal] CHECK CONSTRAINT [fk_te_producto_categoria_ppal_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_cial_comis]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_cial_comis_te_p] FOREIGN KEY([cod_producto])
REFERENCES [dbo].[te_producto_cial] ([cod_producto]); ALTER TABLE [dbo].[te_producto_cial_comis] CHECK CONSTRAINT [fk_te_producto_cial_comis_te_p];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_cial_gastoe]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_cial_gastoe_te_] FOREIGN KEY([cod_producto])
REFERENCES [dbo].[te_producto_cial] ([cod_producto]); ALTER TABLE [dbo].[te_producto_cial_gastoe] CHECK CONSTRAINT [fk_te_producto_cial_gastoe_te_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_deduc_adic]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_deduc_adic_te_p] FOREIGN KEY([cod_ramo_cial], [cod_producto], [cod_ramo_ppal], [cod_subramo_ppal], [cod_amparo_ppal], [cod_ramo], [cod_subramo], [cod_amparo])
REFERENCES [dbo].[te_producto_amparo_adic] ([cod_ramo_cial], [cod_producto], [cod_ramo_ppal], [cod_subramo_ppal], [cod_amparo_ppal], [cod_ramo], [cod_subramo], [cod_amparo]); ALTER TABLE [dbo].[te_producto_deduc_adic] CHECK CONSTRAINT [fk_te_producto_deduc_adic_te_p];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_deduc_ppal]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_deduc_ppal_te_p] FOREIGN KEY([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo])
REFERENCES [dbo].[te_producto_amparo_ppal] ([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo]); ALTER TABLE [dbo].[te_producto_deduc_ppal] CHECK CONSTRAINT [fk_te_producto_deduc_ppal_te_p];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_giro_neg]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_giro_neg_te_pro] FOREIGN KEY([cod_ramo], [cod_producto])
REFERENCES [dbo].[te_producto] ([cod_ramo], [cod_producto]); ALTER TABLE [dbo].[te_producto_giro_neg] CHECK CONSTRAINT [fk_te_producto_giro_neg_te_pro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_moneda]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_moneda_te_produ] FOREIGN KEY([cod_ramo], [cod_producto])
REFERENCES [dbo].[te_producto] ([cod_ramo], [cod_producto]); ALTER TABLE [dbo].[te_producto_moneda] CHECK CONSTRAINT [fk_te_producto_moneda_te_produ];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_objseg_ppal]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_objseg_ppal_te_] FOREIGN KEY([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo])
REFERENCES [dbo].[te_producto_amparo_ppal] ([cod_ramo_cial], [cod_producto], [cod_ramo], [cod_subramo], [cod_amparo]); ALTER TABLE [dbo].[te_producto_objseg_ppal] CHECK CONSTRAINT [fk_te_producto_objseg_ppal_te_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_producto_sucursal]  WITH CHECK ADD  CONSTRAINT [fk_te_producto_sucursal_te_pro] FOREIGN KEY([cod_ramo], [cod_producto])
REFERENCES [dbo].[te_producto] ([cod_ramo], [cod_producto]); ALTER TABLE [dbo].[te_producto_sucursal] CHECK CONSTRAINT [fk_te_producto_sucursal_te_pro];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_respuesta_accion]  WITH CHECK ADD  CONSTRAINT [fk_te_respuesta_accion_te_acci] FOREIGN KEY([cod_accion])
REFERENCES [dbo].[te_acciones] ([cod_accion]); ALTER TABLE [dbo].[te_respuesta_accion] CHECK CONSTRAINT [fk_te_respuesta_accion_te_acci];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_respuesta_accion]  WITH CHECK ADD  CONSTRAINT [fk_te_respuesta_accion_te_preg] FOREIGN KEY([cod_tarifa], [cod_pregunta], [cod_producto], [cod_subramo], [cod_ramo])
REFERENCES [dbo].[te_pregunta] ([cod_tarifa], [cod_pregunta], [cod_producto], [cod_subramo], [cod_ramo]); ALTER TABLE [dbo].[te_respuesta_accion] CHECK CONSTRAINT [fk_te_respuesta_accion_te_preg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_respuesta_conc_afectado]  WITH CHECK ADD  CONSTRAINT [fk_te_respuesta_conc_afecta_01] FOREIGN KEY([cod_tipo_afectacion])
REFERENCES [dbo].[te_tipo_afectaciones] ([cod_tipo_afectacion]); ALTER TABLE [dbo].[te_respuesta_conc_afectado] CHECK CONSTRAINT [fk_te_respuesta_conc_afecta_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_respuesta_conc_afectado]  WITH CHECK ADD  CONSTRAINT [fk_te_respuesta_conc_afecta_02] FOREIGN KEY([cod_tarifa], [cod_pregunta], [cod_producto], [cod_subramo], [cod_ramo], [cod_respuesta])
REFERENCES [dbo].[te_respuesta_accion] ([cod_tarifa], [cod_pregunta], [cod_producto], [cod_subramo], [cod_ramo], [cod_item_respuesta]); ALTER TABLE [dbo].[te_respuesta_conc_afectado] CHECK CONSTRAINT [fk_te_respuesta_conc_afecta_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[te_respuesta_conc_afectado]  WITH CHECK ADD  CONSTRAINT [fk_te_respuesta_conc_afectado_] FOREIGN KEY([cod_concepto_afectado])
REFERENCES [dbo].[te_conceptos_afectados] ([cod_concepto_afectado]); ALTER TABLE [dbo].[te_respuesta_conc_afectado] CHECK CONSTRAINT [fk_te_respuesta_conc_afectado_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tenvio_correo_usuario]  WITH CHECK ADD  CONSTRAINT [fk_tenvio_correo_usuario_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tenvio_correo_usuario] CHECK CONSTRAINT [fk_tenvio_correo_usuario_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tespecialidad]  WITH CHECK ADD  CONSTRAINT [fk_tespecialidad_tespecialidad] FOREIGN KEY([cod_tipo_pres], [cod_especialidad])
REFERENCES [dbo].[tespecialidad] ([cod_tipo_pres], [cod_especialidad]); ALTER TABLE [dbo].[tespecialidad] CHECK CONSTRAINT [fk_tespecialidad_tespecialidad];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tespecialidad]  WITH CHECK ADD  CONSTRAINT [fk_tespecialidad_ttipo_pres] FOREIGN KEY([cod_tipo_pres])
REFERENCES [dbo].[ttipo_pres] ([cod_tipo_pres]); ALTER TABLE [dbo].[tespecialidad] CHECK CONSTRAINT [fk_tespecialidad_ttipo_pres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tespecialidad]  WITH CHECK ADD  CONSTRAINT [fk_tespecialidad_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tespecialidad] CHECK CONSTRAINT [fk_tespecialidad_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[testado_historico_cgarantia]  WITH CHECK ADD  CONSTRAINT [fk_testado_historico_cgaran_01] FOREIGN KEY([cod_aseg], [id_cgarantia])
REFERENCES [dbo].[contra_garantia] ([cod_aseg], [id_cgarantia]); ALTER TABLE [dbo].[testado_historico_cgarantia] CHECK CONSTRAINT [fk_testado_historico_cgaran_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[testado_historico_cgarantia]  WITH CHECK ADD  CONSTRAINT [fk_testado_historico_cgarantia] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[testado_cgarantia] ([cod_estado]); ALTER TABLE [dbo].[testado_historico_cgarantia] CHECK CONSTRAINT [fk_testado_historico_cgarantia];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[testado_ingreso_stro_gm]  WITH CHECK ADD  CONSTRAINT [fk_testado_ingreso_stro_gm_tus] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[testado_ingreso_stro_gm] CHECK CONSTRAINT [fk_testado_ingreso_stro_gm_tus];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[testado_persona_pld]  WITH NOCHECK ADD  CONSTRAINT [fk_testado_persona_pld_tusuario_creacion] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[testado_persona_pld] CHECK CONSTRAINT [fk_testado_persona_pld_tusuario_creacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[testado_persona_pld]  WITH NOCHECK ADD  CONSTRAINT [fk_testado_persona_pld_tusuario_modificacion] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[testado_persona_pld] CHECK CONSTRAINT [fk_testado_persona_pld_tusuario_modificacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[testado_sub_estim]  WITH CHECK ADD  CONSTRAINT [FK_testado_sub_est_tst_est] FOREIGN KEY([cod_estado])
REFERENCES [dbo].[testado_estim] ([cod_estado]); ALTER TABLE [dbo].[testado_sub_estim] CHECK CONSTRAINT [FK_testado_sub_est_tst_est];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[teventos_activ_sise]  WITH CHECK ADD  CONSTRAINT [fk_teventos_activ_sise_tevento] FOREIGN KEY([cod_modulo], [cod_evento])
REFERENCES [dbo].[teventos_sise] ([cod_modulo], [cod_evento]); ALTER TABLE [dbo].[teventos_activ_sise] CHECK CONSTRAINT [fk_teventos_activ_sise_tevento];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[textrc_det]  WITH CHECK ADD  CONSTRAINT [fk_textrc_det_textrc] FOREIGN KEY([cod_textrc])
REFERENCES [dbo].[textrc] ([cod_textrc]); ALTER TABLE [dbo].[textrc_det] CHECK CONSTRAINT [fk_textrc_det_textrc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tf_formulas]  WITH CHECK ADD  CONSTRAINT [fk_tf_formulas_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tf_formulas] CHECK CONSTRAINT [fk_tf_formulas_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tf_operador_funciones]  WITH CHECK ADD  CONSTRAINT [fk_tf_operador_funciones_tf_tipo_operador] FOREIGN KEY([cod_tipo_operador])
REFERENCES [dbo].[tf_tipo_operador] ([cod_tipo_operador]); ALTER TABLE [dbo].[tf_operador_funciones] CHECK CONSTRAINT [fk_tf_operador_funciones_tf_tipo_operador];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tf_operador_funciones]  WITH NOCHECK ADD  CONSTRAINT [fk_tf_operador_funciones_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tf_operador_funciones] CHECK CONSTRAINT [fk_tf_operador_funciones_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tf_variables]  WITH CHECK ADD  CONSTRAINT [fk_tf_variables_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tf_variables] CHECK CONSTRAINT [fk_tf_variables_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tferiados_sucursal]  WITH NOCHECK ADD  CONSTRAINT [fk_tferiados_sucursal_tsuc] FOREIGN KEY([cod_sucursal])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tferiados_sucursal] NOCHECK CONSTRAINT [fk_tferiados_sucursal_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tformato_debito]  WITH CHECK ADD  CONSTRAINT [fk_tformato_debito_tcomponente_debito] FOREIGN KEY([cod_componente])
REFERENCES [dbo].[tcomponente_debito] ([cod_componente]); ALTER TABLE [dbo].[tformato_debito] CHECK CONSTRAINT [fk_tformato_debito_tcomponente_debito];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tformato_debito]  WITH CHECK ADD  CONSTRAINT [fk_tformato_debito_tredes] FOREIGN KEY([cod_red])
REFERENCES [dbo].[tredes] ([cod_red]); ALTER TABLE [dbo].[tformato_debito] CHECK CONSTRAINT [fk_tformato_debito_tredes];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tformato_debito_header]  WITH CHECK ADD  CONSTRAINT [fk_tformato_debito_header_tredes] FOREIGN KEY([cod_red])
REFERENCES [dbo].[tredes] ([cod_red]); ALTER TABLE [dbo].[tformato_debito_header] CHECK CONSTRAINT [fk_tformato_debito_header_tredes];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tgrupo_endo_ttiporamo]  WITH CHECK ADD  CONSTRAINT [fk_tgrupo_endo_ttiporamo_tgrupo_endo] FOREIGN KEY([cod_grupo_endo])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[tgrupo_endo_ttiporamo] CHECK CONSTRAINT [fk_tgrupo_endo_ttiporamo_tgrupo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tgrupo_endo_ttiporamo]  WITH CHECK ADD  CONSTRAINT [fk_tgrupo_endo_ttiporamo_ttipo_ramo] FOREIGN KEY([cod_tipo_ramo])
REFERENCES [dbo].[ttipo_ramo] ([cod_ttipo_ramo]); ALTER TABLE [dbo].[tgrupo_endo_ttiporamo] CHECK CONSTRAINT [fk_tgrupo_endo_ttiporamo_ttipo_ramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tgtos_emision]  WITH CHECK ADD  CONSTRAINT [fk_tgtos_emision_tgrupo_endo] FOREIGN KEY([cod_tipo_mov])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[tgtos_emision] CHECK CONSTRAINT [fk_tgtos_emision_tgrupo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timportacion_formato]  WITH CHECK ADD  CONSTRAINT [fk_timportacion_formato_timportacion_tipo_archivo] FOREIGN KEY([cod_tipo_archivo])
REFERENCES [dbo].[timportacion_tipo_archivo] ([cod_tipo_archivo]); ALTER TABLE [dbo].[timportacion_formato] CHECK CONSTRAINT [fk_timportacion_formato_timportacion_tipo_archivo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timportacion_formato]  WITH CHECK ADD  CONSTRAINT [FK_timportacion_formato_timportacion_ttipo_archivo] FOREIGN KEY([cod_tipo_archivo])
REFERENCES [dbo].[timportacion_tipo_archivo] ([cod_tipo_archivo]); ALTER TABLE [dbo].[timportacion_formato] CHECK CONSTRAINT [FK_timportacion_formato_timportacion_ttipo_archivo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timportacion_formato_det]  WITH CHECK ADD  CONSTRAINT [FK__timportac__cod_t__53253E01] FOREIGN KEY([cod_tipo_dato_det])
REFERENCES [dbo].[timportacion_tipo_dato_det] ([cod_tipo_dato_det]); ALTER TABLE [dbo].[timportacion_formato_det] CHECK CONSTRAINT [FK__timportac__cod_t__53253E01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timportacion_formato_det]  WITH CHECK ADD  CONSTRAINT [fk_timportacion_formato] FOREIGN KEY([cod_formato])
REFERENCES [dbo].[timportacion_formato] ([cod_formato]); ALTER TABLE [dbo].[timportacion_formato_det] CHECK CONSTRAINT [fk_timportacion_formato];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timportacion_formato_det]  WITH CHECK ADD  CONSTRAINT [FK_timportacion_formato_det_timportacion_formato] FOREIGN KEY([cod_formato])
REFERENCES [dbo].[timportacion_formato] ([cod_formato]); ALTER TABLE [dbo].[timportacion_formato_det] CHECK CONSTRAINT [FK_timportacion_formato_det_timportacion_formato];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_grupo]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_grupo_timpuesto] FOREIGN KEY([cod_impuesto])
REFERENCES [dbo].[timpuesto] ([cod_impuesto]); ALTER TABLE [dbo].[timpuesto_grupo] CHECK CONSTRAINT [fk_timpuesto_grupo_timpuesto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_grupo_condicion]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_grupo_condicio_01] FOREIGN KEY([cod_impuesto], [cod_grupo])
REFERENCES [dbo].[timpuesto_grupo] ([cod_impuesto], [cod_grupo]); ALTER TABLE [dbo].[timpuesto_grupo_condicion] CHECK CONSTRAINT [fk_timpuesto_grupo_condicio_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_grupo_condicion]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_grupo_condicio_02] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[timpuesto_grupo_condicion] CHECK CONSTRAINT [fk_timpuesto_grupo_condicio_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_grupo_condicion]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_grupo_condicion_t] FOREIGN KEY([cod_impuesto], [cod_condicion])
REFERENCES [dbo].[tcondicion_impuesto] ([cod_impuesto], [cod_condicion]); ALTER TABLE [dbo].[timpuesto_grupo_condicion] CHECK CONSTRAINT [fk_timpuesto_grupo_condicion_t];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_mpres]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_mpres_ttipo_contribuyente] FOREIGN KEY([cod_tipo_contribuyente])
REFERENCES [dbo].[ttipo_contribuyente] ([cod_tipo_contribuyente]); ALTER TABLE [dbo].[timpuesto_mpres] CHECK CONSTRAINT [fk_timpuesto_mpres_ttipo_contribuyente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_mpres]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_mpres_ttipo_trabajo_mpres] FOREIGN KEY([cod_tipo_trabajo])
REFERENCES [dbo].[ttipo_trabajo_mpres] ([cod_tipo_trabajo]); ALTER TABLE [dbo].[timpuesto_mpres] CHECK CONSTRAINT [fk_timpuesto_mpres_ttipo_trabajo_mpres];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_ubicacion]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_ubicacion_tcondic] FOREIGN KEY([cod_impuesto], [cod_condicion])
REFERENCES [dbo].[tcondicion_impuesto] ([cod_impuesto], [cod_condicion]); ALTER TABLE [dbo].[timpuesto_ubicacion] CHECK CONSTRAINT [fk_timpuesto_ubicacion_tcondic];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[timpuesto_ubicacion]  WITH CHECK ADD  CONSTRAINT [fk_timpuesto_ubicacion_timpues] FOREIGN KEY([cod_impuesto])
REFERENCES [dbo].[timpuesto] ([cod_impuesto]); ALTER TABLE [dbo].[timpuesto_ubicacion] CHECK CONSTRAINT [fk_timpuesto_ubicacion_timpues];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tjerarquia_agente]  WITH CHECK ADD  CONSTRAINT [fk_tjerarquia_agente_tmercadeo] FOREIGN KEY([cod_mercadeo])
REFERENCES [dbo].[tmercadeo] ([cod_mercadeo]); ALTER TABLE [dbo].[tjerarquia_agente] CHECK CONSTRAINT [fk_tjerarquia_agente_tmercadeo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tjerarquia_agente]  WITH CHECK ADD  CONSTRAINT [fk_tjerarquia_agente_tsitio] FOREIGN KEY([cod_sitio])
REFERENCES [dbo].[tsitio] ([cod_sitio]); ALTER TABLE [dbo].[tjerarquia_agente] CHECK CONSTRAINT [fk_tjerarquia_agente_tsitio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tlista_libre_vida]  WITH CHECK ADD  CONSTRAINT [fk_tlista_libre_vida_tusuario] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tlista_libre_vida] CHECK CONSTRAINT [fk_tlista_libre_vida_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tminor_line]  WITH CHECK ADD  CONSTRAINT [fk_tminor_line_tmajor_line] FOREIGN KEY([cod_major])
REFERENCES [dbo].[tmajor_line] ([cod_major]); ALTER TABLE [dbo].[tminor_line] CHECK CONSTRAINT [fk_tminor_line_tmajor_line];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmodelo]  WITH CHECK ADD  CONSTRAINT [fk_tmodelo_tcarroceria] FOREIGN KEY([cod_carroceria])
REFERENCES [dbo].[tcarroceria] ([cod_carroceria]); ALTER TABLE [dbo].[tmodelo] CHECK CONSTRAINT [fk_tmodelo_tcarroceria];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmodelo]  WITH CHECK ADD  CONSTRAINT [fk_tmodelo_tmarca] FOREIGN KEY([cod_marca])
REFERENCES [dbo].[tmarca] ([cod_marca]); ALTER TABLE [dbo].[tmodelo] CHECK CONSTRAINT [fk_tmodelo_tmarca];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmodelo]  WITH CHECK ADD  CONSTRAINT [fk_tmodelo_ttipo_veh] FOREIGN KEY([cod_tipo_veh])
REFERENCES [dbo].[ttipo_veh] ([cod_tipo_veh]); ALTER TABLE [dbo].[tmodelo] CHECK CONSTRAINT [fk_tmodelo_ttipo_veh];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmodelo]  WITH CHECK ADD  CONSTRAINT [fk_tmodelo_ttransmision_au] FOREIGN KEY([cod_transmision])
REFERENCES [dbo].[ttransmision_au] ([cod_transmision]); ALTER TABLE [dbo].[tmodelo] CHECK CONSTRAINT [fk_tmodelo_ttransmision_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmodulo_detalle]  WITH CHECK ADD  CONSTRAINT [fk_tmodulo_detalle_cod_modulo] FOREIGN KEY([cod_modulo])
REFERENCES [dbo].[tmodulo_sistema] ([cod_modulo]); ALTER TABLE [dbo].[tmodulo_detalle] CHECK CONSTRAINT [fk_tmodulo_detalle_cod_modulo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmotivo_egreso]  WITH CHECK ADD  CONSTRAINT [fk_tmotivo_egreso_tusuario] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tmotivo_egreso] CHECK CONSTRAINT [fk_tmotivo_egreso_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmotivo_extraprima]  WITH CHECK ADD  CONSTRAINT [fk_tmotivo_extraprima_tipo_extraprima] FOREIGN KEY([cod_tipo_extraprima])
REFERENCES [dbo].[tipo_extraprima] ([cod_tipo_extraprima]); ALTER TABLE [dbo].[tmotivo_extraprima] CHECK CONSTRAINT [fk_tmotivo_extraprima_tipo_extraprima];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmp_tfactura]  WITH CHECK ADD  CONSTRAINT [fk_tmp_tfactura_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tmp_tfactura] CHECK CONSTRAINT [fk_tmp_tfactura_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmp_ttabla_actuarial_det]  WITH CHECK ADD  CONSTRAINT [fk_tmp_ttabla_actuarial_det_tt] FOREIGN KEY([id_proceso], [cod_tabla_actuarial], [cod_tipo_tabla_actuarial])
REFERENCES [dbo].[tmp_ttabla_actuarial_header] ([id_proceso], [cod_tabla_actuarial], [cod_tipo_tabla_actuarial]); ALTER TABLE [dbo].[tmp_ttabla_actuarial_det] CHECK CONSTRAINT [fk_tmp_ttabla_actuarial_det_tt];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmunicipio]  WITH CHECK ADD  CONSTRAINT [fk_tmunicipio_tdpto] FOREIGN KEY([cod_pais], [cod_dpto])
REFERENCES [dbo].[tdpto] ([cod_pais], [cod_dpto]); ALTER TABLE [dbo].[tmunicipio] CHECK CONSTRAINT [fk_tmunicipio_tdpto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tmunicipio_dte]  WITH CHECK ADD  CONSTRAINT [fk_tmunicipio_dte_tdepartamento_dte] FOREIGN KEY([cod_depto])
REFERENCES [dbo].[tdepartamento_dte] ([codigo]); ALTER TABLE [dbo].[tmunicipio_dte] CHECK CONSTRAINT [fk_tmunicipio_dte_tdepartamento_dte];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tparam_comis_tpa_det]  WITH NOCHECK ADD  CONSTRAINT [FK_tparam_comis_tpa_det_tparam] FOREIGN KEY([cod_tabla])
REFERENCES [dbo].[tparam_comis_tpa_header] ([cod_tabla]); ALTER TABLE [dbo].[tparam_comis_tpa_det] CHECK CONSTRAINT [FK_tparam_comis_tpa_det_tparam];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tparam_msolvencia_det]  WITH CHECK ADD  CONSTRAINT [fk_tparam_msolvencia_det] FOREIGN KEY([cod_reporte])
REFERENCES [dbo].[tparam_msolvencia_header] ([cod_reporte]); ALTER TABLE [dbo].[tparam_msolvencia_det] CHECK CONSTRAINT [fk_tparam_msolvencia_det];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tparam_vigencia]  WITH CHECK ADD  CONSTRAINT [fk_tparam_vigencia_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tparam_vigencia] CHECK CONSTRAINT [fk_tparam_vigencia_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tparentesco]  WITH CHECK ADD  CONSTRAINT [fk_tparentesco_tusuario] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tparentesco] CHECK CONSTRAINT [fk_tparentesco_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tparentesco_cumplimiento]  WITH CHECK ADD  CONSTRAINT [fk_tparentescocump_tusuario] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tparentesco_cumplimiento] CHECK CONSTRAINT [fk_tparentescocump_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tparentesco_vida]  WITH CHECK ADD  CONSTRAINT [fk_tparentesco_vida_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tparentesco_vida] CHECK CONSTRAINT [fk_tparentesco_vida_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tparentesco_vida]  WITH CHECK ADD  CONSTRAINT [fk_tparentesco_vida_tusuario] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tparentesco_vida] CHECK CONSTRAINT [fk_tparentesco_vida_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpermiso_modulo]  WITH CHECK ADD  CONSTRAINT [fk_tpermiso_modulo_tmodulo_sistema] FOREIGN KEY([cod_modulo])
REFERENCES [dbo].[tmodulo_sistema] ([cod_modulo])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tpermiso_modulo] CHECK CONSTRAINT [fk_tpermiso_modulo_tmodulo_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpermiso_submodulo]  WITH NOCHECK ADD  CONSTRAINT [fk_tpermiso_submodulo_tpermiso_modulo] FOREIGN KEY([cod_modulo], [cod_rol])
REFERENCES [dbo].[tpermiso_modulo] ([cod_modulo], [cod_rol])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tpermiso_submodulo] CHECK CONSTRAINT [fk_tpermiso_submodulo_tpermiso_modulo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpermiso_submodulo]  WITH CHECK ADD  CONSTRAINT [fk_tpermiso_submodulo_tsubmodulo_sistema] FOREIGN KEY([cod_modulo], [cod_submodulo])
REFERENCES [dbo].[tsubmodulo_sistema] ([cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[tpermiso_submodulo] CHECK CONSTRAINT [fk_tpermiso_submodulo_tsubmodulo_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpermiso_submodulo_excepcion]  WITH CHECK ADD  CONSTRAINT [fk_tpermiso_submodulo_excepcion_tsubmodulo_sistema] FOREIGN KEY([cod_modulo], [cod_submodulo])
REFERENCES [dbo].[tsubmodulo_sistema] ([cod_modulo], [cod_submodulo]); ALTER TABLE [dbo].[tpermiso_submodulo_excepcion] CHECK CONSTRAINT [fk_tpermiso_submodulo_excepcion_tsubmodulo_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpermiso_submodulo_excepcion]  WITH CHECK ADD  CONSTRAINT [fk_tpermiso_submodulo_excepcion_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario]); ALTER TABLE [dbo].[tpermiso_submodulo_excepcion] CHECK CONSTRAINT [fk_tpermiso_submodulo_excepcion_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpersona_anulacion]  WITH CHECK ADD  CONSTRAINT [fk_tpersona_anulacion_ttipo_co] FOREIGN KEY([cod_tipo_codigo])
REFERENCES [dbo].[ttipo_codigo] ([cod_tipo_codigo]); ALTER TABLE [dbo].[tpersona_anulacion] CHECK CONSTRAINT [fk_tpersona_anulacion_ttipo_co];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tplan_perfil]  WITH CHECK ADD FOREIGN KEY([idPerfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpleno_giro_tarifa_incendio]  WITH CHECK ADD  CONSTRAINT [fk_tpleno_giro_tarifa_incendio_clase] FOREIGN KEY([cod_clase])
REFERENCES [dbo].[tpleno_clase] ([cod_clase]); ALTER TABLE [dbo].[tpleno_giro_tarifa_incendio] CHECK CONSTRAINT [fk_tpleno_giro_tarifa_incendio_clase];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpleno_tarifa_zona_riesgo]  WITH CHECK ADD  CONSTRAINT [fk_tpleno_tarifa_zona_riesgo_clase] FOREIGN KEY([cod_clase])
REFERENCES [dbo].[tpleno_clase] ([cod_clase]); ALTER TABLE [dbo].[tpleno_tarifa_zona_riesgo] CHECK CONSTRAINT [fk_tpleno_tarifa_zona_riesgo_clase];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpleno_tarifa_zona_riesgo]  WITH CHECK ADD  CONSTRAINT [fk_tpleno_tarifa_zona_riesgo_zona] FOREIGN KEY([cod_zona_pais])
REFERENCES [dbo].[tzona_pais_header] ([cod_zona_pais]); ALTER TABLE [dbo].[tpleno_tarifa_zona_riesgo] CHECK CONSTRAINT [fk_tpleno_tarifa_zona_riesgo_zona];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpmin]  WITH CHECK ADD  CONSTRAINT [fk_tpmin_tgrupo_endo] FOREIGN KEY([cod_grupo_endo])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[tpmin] CHECK CONSTRAINT [fk_tpmin_tgrupo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpmin]  WITH CHECK ADD  CONSTRAINT [fk_tpmin_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[tpmin] CHECK CONSTRAINT [fk_tpmin_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpmin_cober]  WITH CHECK ADD  CONSTRAINT [fk_tpmin_cober_tgrupo_endo] FOREIGN KEY([cod_grupo_endo])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[tpmin_cober] CHECK CONSTRAINT [fk_tpmin_cober_tgrupo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpmin_cober]  WITH CHECK ADD  CONSTRAINT [fk_tpmin_cober_ttarifa] FOREIGN KEY([cod_tarifa], [cod_subramo], [cod_ramo])
REFERENCES [dbo].[ttarifa] ([cod_tarifa], [cod_subramo], [cod_ramo]); ALTER TABLE [dbo].[tpmin_cober] CHECK CONSTRAINT [fk_tpmin_cober_ttarifa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpmin_cober_plan]  WITH CHECK ADD  CONSTRAINT [fk_tpmin_cober_plan_tgrupo_endo] FOREIGN KEY([cod_grupo_endo])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[tpmin_cober_plan] CHECK CONSTRAINT [fk_tpmin_cober_plan_tgrupo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tppago_cuota]  WITH CHECK ADD  CONSTRAINT [fk_tppago_cuota_tppago] FOREIGN KEY([cod_ppago])
REFERENCES [dbo].[tppago] ([cod_ppago]); ALTER TABLE [dbo].[tppago_cuota] CHECK CONSTRAINT [fk_tppago_cuota_tppago];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tppago_ramo_mon]  WITH CHECK ADD  CONSTRAINT [fk_tppago_ramo_mon_tppago] FOREIGN KEY([cod_ppago])
REFERENCES [dbo].[tppago] ([cod_ppago]); ALTER TABLE [dbo].[tppago_ramo_mon] CHECK CONSTRAINT [fk_tppago_ramo_mon_tppago];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tppago_ramo_mon]  WITH CHECK ADD  CONSTRAINT [fk_tppago_ramo_mon_tramo_grupo] FOREIGN KEY([cod_grupo_ramo])
REFERENCES [dbo].[tramo_grupo_ramo] ([cod_grupo_ramo]); ALTER TABLE [dbo].[tppago_ramo_mon] CHECK CONSTRAINT [fk_tppago_ramo_mon_tramo_grupo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tppago_vida]  WITH CHECK ADD  CONSTRAINT [fk_tppago_vida_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tppago_vida] CHECK CONSTRAINT [fk_tppago_vida_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tprocesados_debito]  WITH CHECK ADD  CONSTRAINT [fk_tprocesados_debito_tredes_b] FOREIGN KEY([cod_red])
REFERENCES [dbo].[tredes_banco] ([cod_red]); ALTER TABLE [dbo].[tprocesados_debito] CHECK CONSTRAINT [fk_tprocesados_debito_tredes_b];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproceso_correo]  WITH CHECK ADD  CONSTRAINT [fk_tproceso_correo_tparam_envio_correo] FOREIGN KEY([id_parametro_envio])
REFERENCES [dbo].[tparametros_envio_correo] ([id_parametro_envio]); ALTER TABLE [dbo].[tproceso_correo] CHECK CONSTRAINT [fk_tproceso_correo_tparam_envio_correo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproceso_sise]  WITH CHECK ADD  CONSTRAINT [fk_tproceso_sise_cod_modulo] FOREIGN KEY([cod_modulo])
REFERENCES [dbo].[tmodulo_sistema] ([cod_modulo]); ALTER TABLE [dbo].[tproceso_sise] CHECK CONSTRAINT [fk_tproceso_sise_cod_modulo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproceso_sise_det]  WITH CHECK ADD  CONSTRAINT [fk_tproceso_sise_det_cod_proce] FOREIGN KEY([cod_proceso])
REFERENCES [dbo].[tproceso_sise] ([cod_proceso]); ALTER TABLE [dbo].[tproceso_sise_det] CHECK CONSTRAINT [fk_tproceso_sise_det_cod_proce];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproceso_sise_x_rol]  WITH CHECK ADD  CONSTRAINT [fk_tproceso_sise_x_rol_tproces] FOREIGN KEY([cod_proceso])
REFERENCES [dbo].[tproceso_sise] ([cod_proceso]); ALTER TABLE [dbo].[tproceso_sise_x_rol] CHECK CONSTRAINT [fk_tproceso_sise_x_rol_tproces];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproceso_sise_x_usuario]  WITH CHECK ADD  CONSTRAINT [fk_tproceso_sise_x_usuario_tpr] FOREIGN KEY([cod_proceso])
REFERENCES [dbo].[tproceso_sise] ([cod_proceso])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tproceso_sise_x_usuario] CHECK CONSTRAINT [fk_tproceso_sise_x_usuario_tpr];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproceso_sise_x_usuario]  WITH NOCHECK ADD  CONSTRAINT [fk_tproceso_sise_x_usuario_tus] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tproceso_sise_x_usuario] CHECK CONSTRAINT [fk_tproceso_sise_x_usuario_tus];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tprod_usuario]  WITH NOCHECK ADD  CONSTRAINT [fk_tprod_usuario_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tprod_usuario] CHECK CONSTRAINT [fk_tprod_usuario_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproducto_comis]  WITH CHECK ADD  CONSTRAINT [fk_tproducto_comis_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tproducto_comis] CHECK CONSTRAINT [fk_tproducto_comis_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproducto_deremi]  WITH CHECK ADD  CONSTRAINT [fk_tproducto_deremi_tgrupo_end] FOREIGN KEY([cod_tipo_mov])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[tproducto_deremi] CHECK CONSTRAINT [fk_tproducto_deremi_tgrupo_end];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tproducto_rec]  WITH CHECK ADD  CONSTRAINT [fk_tproducto_rec_tproducto] FOREIGN KEY([cod_producto])
REFERENCES [dbo].[tproducto] ([cod_producto]); ALTER TABLE [dbo].[tproducto_rec] CHECK CONSTRAINT [fk_tproducto_rec_tproducto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpto_vta_suc_asoc]  WITH CHECK ADD  CONSTRAINT [fk_tpto_vta_suc_asoc_tpto_vta] FOREIGN KEY([cod_pto_vta])
REFERENCES [dbo].[tpto_vta] ([cod_pto_vta])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tpto_vta_suc_asoc] CHECK CONSTRAINT [fk_tpto_vta_suc_asoc_tpto_vta];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tpto_vta_usuario]  WITH NOCHECK ADD  CONSTRAINT [fk_tpto_vta_usuario_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tpto_vta_usuario] CHECK CONSTRAINT [fk_tpto_vta_usuario_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tqry_area_parametros]  WITH CHECK ADD  CONSTRAINT [qry_area_parametros_fk] FOREIGN KEY([cod_area])
REFERENCES [dbo].[tqry_area] ([cod_area]); ALTER TABLE [dbo].[tqry_area_parametros] CHECK CONSTRAINT [qry_area_parametros_fk];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tramo]  WITH CHECK ADD  CONSTRAINT [fk_tramo_ttipo_ramo] FOREIGN KEY([cod_ttipo_ramo])
REFERENCES [dbo].[ttipo_ramo] ([cod_ttipo_ramo]); ALTER TABLE [dbo].[tramo] CHECK CONSTRAINT [fk_tramo_ttipo_ramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tramo_asoc]  WITH CHECK ADD  CONSTRAINT [fk_tramo_asoc_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tramo_asoc] CHECK CONSTRAINT [fk_tramo_asoc_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tramo_bomberos]  WITH CHECK ADD  CONSTRAINT [fk_tramo_bomberos_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tramo_bomberos] CHECK CONSTRAINT [fk_tramo_bomberos_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tramo_bomberos]  WITH CHECK ADD  CONSTRAINT [fk_tramo_bomberos_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tramo_bomberos] CHECK CONSTRAINT [fk_tramo_bomberos_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tramo_suc]  WITH CHECK ADD  CONSTRAINT [fk_tramo_suc_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tramo_suc] CHECK CONSTRAINT [fk_tramo_suc_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tramo_suc]  WITH CHECK ADD  CONSTRAINT [fk_tramo_suc_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tramo_suc] CHECK CONSTRAINT [fk_tramo_suc_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tramo_suc_endo]  WITH CHECK ADD  CONSTRAINT [fk_tramo_suc_endo_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tramo_suc_endo] CHECK CONSTRAINT [fk_tramo_suc_endo_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tredes_conducto]  WITH CHECK ADD  CONSTRAINT [fk_tredes_conducto_tredes] FOREIGN KEY([cod_red])
REFERENCES [dbo].[tredes] ([cod_red]); ALTER TABLE [dbo].[tredes_conducto] CHECK CONSTRAINT [fk_tredes_conducto_tredes];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tredes_prov_gm]  WITH CHECK ADD  CONSTRAINT [fk_tredes_prov_gm_tusuario__cr] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tredes_prov_gm] CHECK CONSTRAINT [fk_tredes_prov_gm_tusuario__cr];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tredes_prov_gm]  WITH CHECK ADD  CONSTRAINT [fk_tredes_prov_gm_tusuario__mo] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tredes_prov_gm] CHECK CONSTRAINT [fk_tredes_prov_gm_tusuario__mo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tredes_secuencia]  WITH CHECK ADD  CONSTRAINT [fk_tredes_secuencia_tredes_ban] FOREIGN KEY([cod_red])
REFERENCES [dbo].[tredes_banco] ([cod_red]); ALTER TABLE [dbo].[tredes_secuencia] CHECK CONSTRAINT [fk_tredes_secuencia_tredes_ban];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tregiones_gm]  WITH CHECK ADD  CONSTRAINT [fk_tregiones_gm_tusuario] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tregiones_gm] CHECK CONSTRAINT [fk_tregiones_gm_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[treglas_anticipo_det]  WITH CHECK ADD  CONSTRAINT [fk_treglas_anticipo_det_tperio] FOREIGN KEY([cod_periodo_fact])
REFERENCES [dbo].[tperiodo_facturacion] ([cod_periodo_fact]); ALTER TABLE [dbo].[treglas_anticipo_det] CHECK CONSTRAINT [fk_treglas_anticipo_det_tperio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_ttipo_requisitos] FOREIGN KEY([cod_tipo_requisito])
REFERENCES [dbo].[ttipo_requisitos] ([cod_tipo_requisito]); ALTER TABLE [dbo].[trequisitos] CHECK CONSTRAINT [fk_trequisitos_ttipo_requisitos];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[trequisitos] CHECK CONSTRAINT [fk_trequisitos_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_tusuario__creac] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[trequisitos] CHECK CONSTRAINT [fk_trequisitos_tusuario__creac];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_tusuario__modif] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[trequisitos] CHECK CONSTRAINT [fk_trequisitos_tusuario__modif];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos_det]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_det_ttipo_requi] FOREIGN KEY([cod_tipo_requisito])
REFERENCES [dbo].[ttipo_requisitos] ([cod_tipo_requisito]); ALTER TABLE [dbo].[trequisitos_det] CHECK CONSTRAINT [fk_trequisitos_det_ttipo_requi];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos_det]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_det_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[trequisitos_det] CHECK CONSTRAINT [fk_trequisitos_det_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos_det]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_det_tusuario__c] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[trequisitos_det] CHECK CONSTRAINT [fk_trequisitos_det_tusuario__c];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[trequisitos_det]  WITH CHECK ADD  CONSTRAINT [fk_trequisitos_det_tusuario__m] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[trequisitos_det] CHECK CONSTRAINT [fk_trequisitos_det_tusuario__m];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[triesgo_depreciacion]  WITH CHECK ADD  CONSTRAINT [fk_triesgo_depreciacion_triesg] FOREIGN KEY([cod_riesgo], [cod_ramo])
REFERENCES [dbo].[triesgo] ([cod_riesgo], [cod_ramo]); ALTER TABLE [dbo].[triesgo_depreciacion] CHECK CONSTRAINT [fk_triesgo_depreciacion_triesg];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsarlaft_motivo_exonera]  WITH CHECK ADD  CONSTRAINT [fk_tsarlaft_motivo_exonera_tus] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tsarlaft_motivo_exonera] CHECK CONSTRAINT [fk_tsarlaft_motivo_exonera_tus];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsector_suc]  WITH CHECK ADD  CONSTRAINT [fk_tsector_suc_tsector] FOREIGN KEY([cod_sector])
REFERENCES [dbo].[tsector] ([cod_sector]); ALTER TABLE [dbo].[tsector_suc] CHECK CONSTRAINT [fk_tsector_suc_tsector];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsector_suc]  WITH CHECK ADD  CONSTRAINT [fk_tsector_suc_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tsector_suc] CHECK CONSTRAINT [fk_tsector_suc_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsecuencia_debito]  WITH CHECK ADD  CONSTRAINT [fk_tsecuencia_debito_tredes_ba] FOREIGN KEY([cod_red])
REFERENCES [dbo].[tredes_banco] ([cod_red]); ALTER TABLE [dbo].[tsecuencia_debito] CHECK CONSTRAINT [fk_tsecuencia_debito_tredes_ba];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsecuencia_debito]  WITH CHECK ADD  CONSTRAINT [fk_tsecuencia_debito_tredes_se] FOREIGN KEY([cod_red], [nro_secuencia])
REFERENCES [dbo].[tredes_secuencia] ([cod_red], [nro_secuencia]); ALTER TABLE [dbo].[tsecuencia_debito] CHECK CONSTRAINT [fk_tsecuencia_debito_tredes_se];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsub_cuadro_res]  WITH CHECK ADD  CONSTRAINT [fk_tsub_cuadro_res_tcuadro_res] FOREIGN KEY([cod_cuadro_res])
REFERENCES [dbo].[tcuadro_res] ([cod_cuadro_res]); ALTER TABLE [dbo].[tsub_cuadro_res] CHECK CONSTRAINT [fk_tsub_cuadro_res_tcuadro_res];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsubmodulo_sistema]  WITH CHECK ADD  CONSTRAINT [fk_tsubmodulo_sistema_tmodulo_sistema] FOREIGN KEY([cod_modulo])
REFERENCES [dbo].[tmodulo_sistema] ([cod_modulo])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tsubmodulo_sistema] CHECK CONSTRAINT [fk_tsubmodulo_sistema_tmodulo_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsubprofit_center]  WITH CHECK ADD  CONSTRAINT [fk_tsubprofit_center_tprofit_c] FOREIGN KEY([cod_profit_center])
REFERENCES [dbo].[tprofit_center] ([cod_profit_center]); ALTER TABLE [dbo].[tsubprofit_center] CHECK CONSTRAINT [fk_tsubprofit_center_tprofit_c];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsubprofit_center_local]  WITH CHECK ADD  CONSTRAINT [fk_tsubprofit_center_local_tpr] FOREIGN KEY([cod_profit_center])
REFERENCES [dbo].[tprofit_center] ([cod_profit_center]); ALTER TABLE [dbo].[tsubprofit_center_local] CHECK CONSTRAINT [fk_tsubprofit_center_local_tpr];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsubramo]  WITH CHECK ADD  CONSTRAINT [fk_tsubramo_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tsubramo] CHECK CONSTRAINT [fk_tsubramo_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_tpais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[tsuc] CHECK CONSTRAINT [fk_tsuc_tpais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_tsuc] FOREIGN KEY([cod_suc_reg])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tsuc] CHECK CONSTRAINT [fk_tsuc_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_ttipo_dir] FOREIGN KEY([cod_tipo_dir])
REFERENCES [dbo].[ttipo_dir] ([cod_tipo_dir]); ALTER TABLE [dbo].[tsuc] CHECK CONSTRAINT [fk_tsuc_ttipo_dir];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_ttipo_telef] FOREIGN KEY([cod_tipo_telef])
REFERENCES [dbo].[ttipo_telef] ([cod_tipo_telef]); ALTER TABLE [dbo].[tsuc] CHECK CONSTRAINT [fk_tsuc_ttipo_telef];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc_apertura_caja]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_apertura_caja_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tsuc_apertura_caja] CHECK CONSTRAINT [fk_tsuc_apertura_caja_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc_apertura_caja]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_apertura_caja_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tsuc_apertura_caja] CHECK CONSTRAINT [fk_tsuc_apertura_caja_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc_cierre_diario]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_cierre_diario_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tsuc_cierre_diario] CHECK CONSTRAINT [fk_tsuc_cierre_diario_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tsuc_ramo]  WITH CHECK ADD  CONSTRAINT [fk_tsuc_ramo_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tsuc_ramo] CHECK CONSTRAINT [fk_tsuc_ramo_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttabla_actuarial_det]  WITH CHECK ADD  CONSTRAINT [fk_ttabla_actuarial_det_ttabla] FOREIGN KEY([cod_tabla_actuarial], [cod_tipo_tabla_actuarial])
REFERENCES [dbo].[ttabla_actuarial_header] ([cod_tabla_actuarial], [cod_tipo_tabla_actuarial]); ALTER TABLE [dbo].[ttabla_actuarial_det] CHECK CONSTRAINT [fk_ttabla_actuarial_det_ttabla];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttabla_actuarial_header]  WITH CHECK ADD  CONSTRAINT [fk_ttabla_actuarial_header_tti] FOREIGN KEY([cod_tipo_tabla_actuarial])
REFERENCES [dbo].[ttipo_tabla_actuarial] ([cod_tipo_tabla_actuarial]); ALTER TABLE [dbo].[ttabla_actuarial_header] CHECK CONSTRAINT [fk_ttabla_actuarial_header_tti];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttabla_sise_super_detalle]  WITH CHECK ADD  CONSTRAINT [fk_ttabla_sise_super_detalle_t] FOREIGN KEY([cod_tabla_super])
REFERENCES [dbo].[ttabla_sise_super_header] ([cod_tabla_super]); ALTER TABLE [dbo].[ttabla_sise_super_detalle] CHECK CONSTRAINT [fk_ttabla_sise_super_detalle_t];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttabulador_medico]  WITH CHECK ADD  CONSTRAINT [fk_ttabulador_medico_ttipo_ser] FOREIGN KEY([cod_tipo_servicio])
REFERENCES [dbo].[ttipo_servicio] ([cod_tipo_servicio]); ALTER TABLE [dbo].[ttabulador_medico] CHECK CONSTRAINT [fk_ttabulador_medico_ttipo_ser];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_adicional]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_adicional_ttarifa] FOREIGN KEY([cod_tarifa], [cod_subramo], [cod_ramo])
REFERENCES [dbo].[ttarifa] ([cod_tarifa], [cod_subramo], [cod_ramo]); ALTER TABLE [dbo].[ttarifa_adicional] CHECK CONSTRAINT [fk_ttarifa_adicional_ttarifa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_imc]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_imc_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttarifa_imc] CHECK CONSTRAINT [fk_ttarifa_imc_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_imc]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_imc_tusuario__creac] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttarifa_imc] CHECK CONSTRAINT [fk_ttarifa_imc_tusuario__creac];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_imc]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_imc_tusuario__modif] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttarifa_imc] CHECK CONSTRAINT [fk_ttarifa_imc_tusuario__modif];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_iso]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_iso_tlines] FOREIGN KEY([cod_line])
REFERENCES [dbo].[tlines] ([cod_line]); ALTER TABLE [dbo].[ttarifa_iso] CHECK CONSTRAINT [fk_ttarifa_iso_tlines];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_iso]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_iso_tramo] FOREIGN KEY([cod_ramo_com])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[ttarifa_iso] CHECK CONSTRAINT [fk_ttarifa_iso_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_iso]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_iso_ttarifa] FOREIGN KEY([cod_tarifa], [cod_subramo_tec], [cod_ramo_tec])
REFERENCES [dbo].[ttarifa] ([cod_tarifa], [cod_subramo], [cod_ramo]); ALTER TABLE [dbo].[ttarifa_iso] CHECK CONSTRAINT [fk_ttarifa_iso_ttarifa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_ogis]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_ogis_tramo] FOREIGN KEY([cod_ramo_com])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[ttarifa_ogis] CHECK CONSTRAINT [fk_ttarifa_ogis_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_ogis]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_ogis_ttarifa] FOREIGN KEY([cod_tarifa], [cod_subramo_tec], [cod_ramo_tec])
REFERENCES [dbo].[ttarifa] ([cod_tarifa], [cod_subramo], [cod_ramo]); ALTER TABLE [dbo].[ttarifa_ogis] CHECK CONSTRAINT [fk_ttarifa_ogis_ttarifa];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_producto]  WITH CHECK ADD  CONSTRAINT [fk_ttarifa_producto_tiso_produ] FOREIGN KEY([cod_producto], [cod_subramo], [cod_ramo])
REFERENCES [dbo].[tiso_producto] ([cod_producto], [cod_subramo], [cod_ramo]); ALTER TABLE [dbo].[ttarifa_producto] CHECK CONSTRAINT [fk_ttarifa_producto_tiso_produ];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttarifa_ramo_contable]  WITH NOCHECK ADD  CONSTRAINT [fk_ttarifa_ramo_contable_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[ttarifa_ramo_contable] CHECK CONSTRAINT [fk_ttarifa_ramo_contable_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_beneficio]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_benef_tvgrupob_gm] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tvgrupobeneficio_gm] ([cod_grupo_beneficio]); ALTER TABLE [dbo].[ttipo_beneficio] CHECK CONSTRAINT [fk_ttipo_benef_tvgrupob_gm];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_calculo]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_calculo_tf_formulas] FOREIGN KEY([cod_formula])
REFERENCES [dbo].[tf_formulas] ([cod_formula]); ALTER TABLE [dbo].[ttipo_calculo] CHECK CONSTRAINT [fk_ttipo_calculo_tf_formulas];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_canal]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_canal_ttipo_agente] FOREIGN KEY([cod_tipo_agente])
REFERENCES [dbo].[ttipo_agente] ([cod_tipo_agente]); ALTER TABLE [dbo].[ttipo_canal] CHECK CONSTRAINT [fk_ttipo_canal_ttipo_agente];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_controlador_search]  WITH CHECK ADD  CONSTRAINT [FK_ttipo_controlador_search_tmodulo_sistema] FOREIGN KEY([cod_modulo])
REFERENCES [dbo].[tmodulo_sistema] ([cod_modulo]); ALTER TABLE [dbo].[ttipo_controlador_search] CHECK CONSTRAINT [FK_ttipo_controlador_search_tmodulo_sistema];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_doc]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_doc_cod_pais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[ttipo_doc] CHECK CONSTRAINT [fk_ttipo_doc_cod_pais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_endo]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_endo_tgrupo_endo] FOREIGN KEY([cod_grupo_endo])
REFERENCES [dbo].[tgrupo_endo] ([cod_grupo_endo]); ALTER TABLE [dbo].[ttipo_endo] CHECK CONSTRAINT [fk_ttipo_endo_tgrupo_endo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_facturacion]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_facturacion_tusuar_01] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_facturacion] CHECK CONSTRAINT [fk_ttipo_facturacion_tusuar_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_facturacion]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_facturacion_tusuario_] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_facturacion] CHECK CONSTRAINT [fk_ttipo_facturacion_tusuario_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_ingreso_stro_gm]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_ingreso_stro_gm_tusua] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_ingreso_stro_gm] CHECK CONSTRAINT [fk_ttipo_ingreso_stro_gm_tusua];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_planes_vida]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_planes_vida_tplanes_v] FOREIGN KEY([cod_plan])
REFERENCES [dbo].[tplanes_vida] ([cod_plan]); ALTER TABLE [dbo].[ttipo_planes_vida] CHECK CONSTRAINT [fk_ttipo_planes_vida_tplanes_v];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_reporte_super_detalle]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_reporte_super_detalle] FOREIGN KEY([cod_reporte])
REFERENCES [dbo].[ttipo_reporte_super_header] ([cod_reporte]); ALTER TABLE [dbo].[ttipo_reporte_super_detalle] CHECK CONSTRAINT [fk_ttipo_reporte_super_detalle];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_requisitos]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_requisitos_tusuari_01] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_requisitos] CHECK CONSTRAINT [fk_ttipo_requisitos_tusuari_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_requisitos]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_requisitos_tusuario__] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_requisitos] CHECK CONSTRAINT [fk_ttipo_requisitos_tusuario__];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_tasa]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_tasa_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_tasa] CHECK CONSTRAINT [fk_ttipo_tasa_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_tasa]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_tasa_tusuario__creaci] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_tasa] CHECK CONSTRAINT [fk_ttipo_tasa_tusuario__creaci];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_tasa]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_tasa_tusuario__modifi] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[ttipo_tasa] CHECK CONSTRAINT [fk_ttipo_tasa_tusuario__modifi];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttipo_veh]  WITH CHECK ADD  CONSTRAINT [fk_ttipo_veh_tcod_unif_au] FOREIGN KEY([cod_unif])
REFERENCES [dbo].[tcod_unif_au] ([cod_unif]); ALTER TABLE [dbo].[ttipo_veh] CHECK CONSTRAINT [fk_ttipo_veh_tcod_unif_au];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttransferencias_bancarias]  WITH CHECK ADD  CONSTRAINT [fk_tbanco_egreso] FOREIGN KEY([id_bco_egreso])
REFERENCES [dbo].[tbanco_egreso] ([id_bco]); ALTER TABLE [dbo].[ttransferencias_bancarias] CHECK CONSTRAINT [fk_tbanco_egreso];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttransferencias_bancarias]  WITH CHECK ADD  CONSTRAINT [fk_tipo_cta] FOREIGN KEY([cod_tipo_cta_transferencia])
REFERENCES [dbo].[ttipo_cta_transferencia] ([cod_tipo_cta_transferencia]); ALTER TABLE [dbo].[ttransferencias_bancarias] CHECK CONSTRAINT [fk_tipo_cta];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[ttransferencias_bancarias]  WITH CHECK ADD  CONSTRAINT [fk_trans_banco] FOREIGN KEY([cod_banco])
REFERENCES [dbo].[tbanco] ([cod_banco]); ALTER TABLE [dbo].[ttransferencias_bancarias] CHECK CONSTRAINT [fk_trans_banco];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tult_aviso_cobro_suc_ramo]  WITH NOCHECK ADD  CONSTRAINT [fk_tult_aviso_cobro_suc_ramo_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tult_aviso_cobro_suc_ramo] NOCHECK CONSTRAINT [fk_tult_aviso_cobro_suc_ramo_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tult_aviso_cobro_suc_ramo]  WITH NOCHECK ADD  CONSTRAINT [fk_tult_aviso_cobro_suc_ramo_tramo_suc] FOREIGN KEY([cod_ramo], [cod_suc])
REFERENCES [dbo].[tramo_suc] ([cod_ramo], [cod_suc]); ALTER TABLE [dbo].[tult_aviso_cobro_suc_ramo] NOCHECK CONSTRAINT [fk_tult_aviso_cobro_suc_ramo_tramo_suc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tult_aviso_cobro_suc_ramo]  WITH CHECK ADD  CONSTRAINT [fk_tult_aviso_cobro_suc_ramo_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tult_aviso_cobro_suc_ramo] CHECK CONSTRAINT [fk_tult_aviso_cobro_suc_ramo_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tult_id_pv_suc]  WITH CHECK ADD  CONSTRAINT [fk_tult_id_pv_suc_tsuc] FOREIGN KEY([cod_suc])
REFERENCES [dbo].[tsuc] ([cod_suc]); ALTER TABLE [dbo].[tult_id_pv_suc] CHECK CONSTRAINT [fk_tult_id_pv_suc_tsuc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tunidad_responsable_ssf]  WITH CHECK ADD  CONSTRAINT [fk_tunidad_responsable_ssf_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE SET NULL; ALTER TABLE [dbo].[tunidad_responsable_ssf] CHECK CONSTRAINT [fk_tunidad_responsable_ssf_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tuser_pass_ant]  WITH CHECK ADD  CONSTRAINT [fk_tuser_pass_ant_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tuser_pass_ant] CHECK CONSTRAINT [fk_tuser_pass_ant_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_tgrupo_usuario] FOREIGN KEY([cod_grupo_usuario])
REFERENCES [dbo].[tgrupo_usuario] ([cod_grupo_usuario]); ALTER TABLE [dbo].[tusuario] CHECK CONSTRAINT [fk_tusuario_tgrupo_usuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_actividades_sise]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_actividades_sise_t] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_actividades_sise] CHECK CONSTRAINT [fk_tusuario_actividades_sise_t];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_asignacion]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_asignacion_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_asignacion] CHECK CONSTRAINT [fk_tusuario_asignacion_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_banco_egreso]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_banco_egreso_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_banco_egreso] CHECK CONSTRAINT [fk_tusuario_banco_egreso_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_concepto]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_concepto_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_concepto] CHECK CONSTRAINT [fk_tusuario_concepto_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_concepto]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_concepto_usr_creacion] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tusuario_concepto] CHECK CONSTRAINT [fk_tusuario_concepto_usr_creacion];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_concepto]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_concepto_usr_modif] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tusuario_concepto] CHECK CONSTRAINT [fk_tusuario_concepto_usr_modif];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_cta_cb]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_cta_cb_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_cta_cb] CHECK CONSTRAINT [fk_tusuario_cta_cb_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_gm]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_gm_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_gm] CHECK CONSTRAINT [fk_tusuario_gm_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_id]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_id_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_id] CHECK CONSTRAINT [fk_tusuario_id_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_limites]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_limites_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_limites] CHECK CONSTRAINT [fk_tusuario_limites_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_limites_op]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_limites_op_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_limites_op] CHECK CONSTRAINT [fk_tusuario_limites_op_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_limites_op_cambio_vit]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_limites_op_cambio_vit_tusuario_ramo] FOREIGN KEY([cod_usuario], [cod_ramo])
REFERENCES [dbo].[tusuario_ramo] ([cod_usuario], [cod_ramo])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_limites_op_cambio_vit] CHECK CONSTRAINT [fk_tusuario_limites_op_cambio_vit_tusuario_ramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_log]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_log_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_log] CHECK CONSTRAINT [fk_tusuario_log_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_log]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_log_usr_modifica] FOREIGN KEY([usuario_modifica])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tusuario_log] CHECK CONSTRAINT [fk_tusuario_log_usr_modifica];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_modulo_imputacion]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_modulo_imputaci_01] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_modulo_imputacion] CHECK CONSTRAINT [fk_tusuario_modulo_imputaci_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_modulo_imputacion]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_modulo_imputacion_] FOREIGN KEY([cod_imputacion])
REFERENCES [dbo].[tmodulo_imputacion] ([cod_imputacion]); ALTER TABLE [dbo].[tusuario_modulo_imputacion] CHECK CONSTRAINT [fk_tusuario_modulo_imputacion_];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_printer]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_printer_tusuario] FOREIGN KEY([cod_usr])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_printer] CHECK CONSTRAINT [fk_tusuario_printer_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_ramo]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_ramo_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_ramo] CHECK CONSTRAINT [fk_tusuario_ramo_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_ramo_asignacion]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_ramo_asignacion_tusuario_ramo] FOREIGN KEY([cod_usuario], [cod_ramo])
REFERENCES [dbo].[tusuario_ramo] ([cod_usuario], [cod_ramo])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_ramo_asignacion] CHECK CONSTRAINT [fk_tusuario_ramo_asignacion_tusuario_ramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_ramo_det]  WITH NOCHECK ADD  CONSTRAINT [fk_tusuario_ramo_det_tusuario_ramo] FOREIGN KEY([cod_usuario], [cod_ramo])
REFERENCES [dbo].[tusuario_ramo] ([cod_usuario], [cod_ramo])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_ramo_det] CHECK CONSTRAINT [fk_tusuario_ramo_det_tusuario_ramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_rol]  WITH CHECK ADD  CONSTRAINT [fk_tusuario_rol_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_rol] CHECK CONSTRAINT [fk_tusuario_rol_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tusuario_token]  WITH NOCHECK ADD  CONSTRAINT [fk_tusuario_token_tusuario_id] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[tusuario_id] ([id_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tusuario_token] CHECK CONSTRAINT [fk_tusuario_token_tusuario_id];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[TUSUARIO_ULT_INTENTO]  WITH NOCHECK ADD  CONSTRAINT [FK_TUSUARIO_ULT_INTENTO_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[TUSUARIO_ULT_INTENTO] CHECK CONSTRAINT [FK_TUSUARIO_ULT_INTENTO_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_deduc_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_deduc_desc_gm_tusuari_01] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_deduc_desc_gm] CHECK CONSTRAINT [fk_tv_deduc_desc_gm_tusuari_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_deduc_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_deduc_desc_gm_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_deduc_desc_gm] CHECK CONSTRAINT [fk_tv_deduc_desc_gm_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_deduc_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_deduc_desc_gm_tusuario__] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_deduc_desc_gm] CHECK CONSTRAINT [fk_tv_deduc_desc_gm_tusuario__];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_deduc_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_deduc_desc_gm_tv_deduc_h] FOREIGN KEY([cod_tabla], [cod_ramo])
REFERENCES [dbo].[tv_deduc_header_gm] ([cod_tabla], [cod_ramo]); ALTER TABLE [dbo].[tv_deduc_desc_gm] CHECK CONSTRAINT [fk_tv_deduc_desc_gm_tv_deduc_h];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_deduc_header_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_deduc_header_gm_tusua_01] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_deduc_header_gm] CHECK CONSTRAINT [fk_tv_deduc_header_gm_tusua_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_deduc_header_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_deduc_header_gm_tusua_02] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_deduc_header_gm] CHECK CONSTRAINT [fk_tv_deduc_header_gm_tusua_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_deduc_header_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_deduc_header_gm_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_deduc_header_gm] CHECK CONSTRAINT [fk_tv_deduc_header_gm_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_limites_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_limites_desc_gm_tusua_01] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_limites_desc_gm] CHECK CONSTRAINT [fk_tv_limites_desc_gm_tusua_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_limites_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_limites_desc_gm_tusua_02] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_limites_desc_gm] CHECK CONSTRAINT [fk_tv_limites_desc_gm_tusua_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_limites_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_limites_desc_gm_tusuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_limites_desc_gm] CHECK CONSTRAINT [fk_tv_limites_desc_gm_tusuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_limites_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_limites_desc_gm_tv_limit] FOREIGN KEY([cod_tabla], [cod_ramo])
REFERENCES [dbo].[tv_limites_header_gm] ([cod_tabla], [cod_ramo]); ALTER TABLE [dbo].[tv_limites_desc_gm] CHECK CONSTRAINT [fk_tv_limites_desc_gm_tv_limit];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_limites_header_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_limites_header_gm_tus_01] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_limites_header_gm] CHECK CONSTRAINT [fk_tv_limites_header_gm_tus_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_limites_header_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_limites_header_gm_tus_02] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_limites_header_gm] CHECK CONSTRAINT [fk_tv_limites_header_gm_tus_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_limites_header_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_limites_header_gm_tusuar] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_limites_header_gm] CHECK CONSTRAINT [fk_tv_limites_header_gm_tusuar];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_stoploss_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_stoploss_desc_gm_tusu_01] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_stoploss_desc_gm] CHECK CONSTRAINT [fk_tv_stoploss_desc_gm_tusu_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_stoploss_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_stoploss_desc_gm_tusu_02] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_stoploss_desc_gm] CHECK CONSTRAINT [fk_tv_stoploss_desc_gm_tusu_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_stoploss_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_stoploss_desc_gm_tusuari] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tv_stoploss_desc_gm] CHECK CONSTRAINT [fk_tv_stoploss_desc_gm_tusuari];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tv_stoploss_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tv_stoploss_desc_gm_tv_stop] FOREIGN KEY([cod_ramo], [cod_tabla])
REFERENCES [dbo].[tv_stoploss_header_gm] ([cod_ramo], [cod_tabla]); ALTER TABLE [dbo].[tv_stoploss_desc_gm] CHECK CONSTRAINT [fk_tv_stoploss_desc_gm_tv_stop];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvalor_asistencia_reas]  WITH CHECK ADD  CONSTRAINT [fk_tvalor_asistencia_reas_tram] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tvalor_asistencia_reas] CHECK CONSTRAINT [fk_tvalor_asistencia_reas_tram];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvariaciones_actuariales]  WITH CHECK ADD  CONSTRAINT [fk_tvariaciones_actuariales_tv] FOREIGN KEY([cod_tabla])
REFERENCES [dbo].[tvariaciones_header] ([cod_tabla]); ALTER TABLE [dbo].[tvariaciones_actuariales] CHECK CONSTRAINT [fk_tvariaciones_actuariales_tv];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvarias_cta_cble]  WITH NOCHECK ADD  CONSTRAINT [fk_tvarias_cta_cble_tcta_cb] FOREIGN KEY([cod_cta_cb])
REFERENCES [dbo].[tcta_cb] ([cod_cta_cb])
ON UPDATE CASCADE
ON DELETE CASCADE; ALTER TABLE [dbo].[tvarias_cta_cble] CHECK CONSTRAINT [fk_tvarias_cta_cble_tcta_cb];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvbeneficio_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tvbeneficio_desc_gm_tusu_01] FOREIGN KEY([usuario_creacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tvbeneficio_desc_gm] CHECK CONSTRAINT [fk_tvbeneficio_desc_gm_tusu_01];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvbeneficio_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tvbeneficio_desc_gm_tusu_02] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tvbeneficio_desc_gm] CHECK CONSTRAINT [fk_tvbeneficio_desc_gm_tusu_02];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvbeneficio_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tvbeneficio_desc_gm_tusuari] FOREIGN KEY([usuario_modificacion])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[tvbeneficio_desc_gm] CHECK CONSTRAINT [fk_tvbeneficio_desc_gm_tusuari];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvbeneficio_desc_gm]  WITH CHECK ADD  CONSTRAINT [fk_tvbeneficio_desc_gm_tvgrupo] FOREIGN KEY([cod_grupo_beneficio])
REFERENCES [dbo].[tvgrupobeneficio_gm] ([cod_grupo_beneficio]); ALTER TABLE [dbo].[tvbeneficio_desc_gm] CHECK CONSTRAINT [fk_tvbeneficio_desc_gm_tvgrupo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvdetca_suma_det]  WITH CHECK ADD  CONSTRAINT [fk_tvdetca_suma_det_tvdetcasum] FOREIGN KEY([cod_det_calc])
REFERENCES [dbo].[tvdetcasuma] ([cod_det_calc]); ALTER TABLE [dbo].[tvdetca_suma_det] CHECK CONSTRAINT [fk_tvdetca_suma_det_tvdetcasum];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvdetca_suma_header]  WITH CHECK ADD  CONSTRAINT [fk_tvdetca_suma_header_tvdetca] FOREIGN KEY([cod_calculo_suma])
REFERENCES [dbo].[tvdetcasuma] ([cod_det_calc]); ALTER TABLE [dbo].[tvdetca_suma_header] CHECK CONSTRAINT [fk_tvdetca_suma_header_tvdetca];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvprod_edad_header]  WITH CHECK ADD  CONSTRAINT [fk_tvprod_edad_header_tramo] FOREIGN KEY([cod_ramo])
REFERENCES [dbo].[tramo] ([cod_ramo]); ALTER TABLE [dbo].[tvprod_edad_header] CHECK CONSTRAINT [fk_tvprod_edad_header_tramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvtries_header]  WITH CHECK ADD  CONSTRAINT [fk_tvtries_header_tsubramo] FOREIGN KEY([cod_ramo_tec], [cod_subramo_tec])
REFERENCES [dbo].[tsubramo] ([cod_ramo], [cod_subramo]); ALTER TABLE [dbo].[tvtries_header] CHECK CONSTRAINT [fk_tvtries_header_tsubramo];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvtries_ramo]  WITH CHECK ADD  CONSTRAINT [fk_tvtries_ramo_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[tvtries_ramo] CHECK CONSTRAINT [fk_tvtries_ramo_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tvtries_ramo]  WITH NOCHECK ADD  CONSTRAINT [fk_tvtries_ramo_tvtries_header] FOREIGN KEY([cod_ramo_tec], [cod_subramo_tec], [cod_riesgo])
REFERENCES [dbo].[tvtries_header] ([cod_ramo_tec], [cod_subramo_tec], [cod_riesgo]); ALTER TABLE [dbo].[tvtries_ramo] CHECK CONSTRAINT [fk_tvtries_ramo_tvtries_header];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tworkflow_sin_movimiento]  WITH CHECK ADD  CONSTRAINT [fk_perfil] FOREIGN KEY([Perfil])
REFERENCES [dbo].[seg_perfil] ([idPerfil]); ALTER TABLE [dbo].[tworkflow_sin_movimiento] CHECK CONSTRAINT [fk_perfil];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[tzona_pais_header]  WITH CHECK ADD  CONSTRAINT [fk_tzona_pais_header_pais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[tzona_pais_header] CHECK CONSTRAINT [fk_tzona_pais_header_pais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[varios_op]  WITH CHECK ADD  CONSTRAINT [fk_varios_op_tautoriz_movimien] FOREIGN KEY([cod_movimiento])
REFERENCES [dbo].[tautoriz_movimiento] ([cod_movimiento]); ALTER TABLE [dbo].[varios_op] CHECK CONSTRAINT [fk_varios_op_tautoriz_movimien];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[varios_op]  WITH CHECK ADD  CONSTRAINT [fk_varios_op_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[varios_op] CHECK CONSTRAINT [fk_varios_op_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[varios_op]  WITH CHECK ADD  CONSTRAINT [fk_varios_op_tsector_suc] FOREIGN KEY([cod_suc], [cod_sector])
REFERENCES [dbo].[tsector_suc] ([cod_suc], [cod_sector]); ALTER TABLE [dbo].[varios_op] CHECK CONSTRAINT [fk_varios_op_tsector_suc];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[varios_op_cpto]  WITH CHECK ADD  CONSTRAINT [fk_varios_op_cpto_tclase_pago] FOREIGN KEY([cod_clase_pago])
REFERENCES [dbo].[tclase_pago] ([cod_clase_pago]); ALTER TABLE [dbo].[varios_op_cpto] CHECK CONSTRAINT [fk_varios_op_cpto_tclase_pago];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[varios_op_cpto]  WITH CHECK ADD  CONSTRAINT [fk_varios_op_cpto_varios_op_do] FOREIGN KEY([id_varios_op], [id_subvarios_op])
REFERENCES [dbo].[varios_op_docs] ([id_varios_op], [id_subvarios_op]); ALTER TABLE [dbo].[varios_op_cpto] CHECK CONSTRAINT [fk_varios_op_cpto_varios_op_do];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[varios_op_impuesto]  WITH CHECK ADD  CONSTRAINT [fk_varios_op_impuesto_timpuest] FOREIGN KEY([cod_impuesto])
REFERENCES [dbo].[timpuesto] ([cod_impuesto]); ALTER TABLE [dbo].[varios_op_impuesto] CHECK CONSTRAINT [fk_varios_op_impuesto_timpuest];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef]  WITH CHECK ADD FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef]  WITH CHECK ADD FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef]  WITH CHECK ADD FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef]  WITH CHECK ADD FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef]  WITH CHECK ADD FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef]  WITH CHECK ADD FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef]  WITH CHECK ADD FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_benef_wkf]  WITH CHECK ADD  CONSTRAINT [FK__vsol_bene__cod_e__4C16E8DB] FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]); ALTER TABLE [dbo].[vsol_benef_wkf] CHECK CONSTRAINT [FK__vsol_bene__cod_e__4C16E8DB];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_cober]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_cober_tramo_contable] FOREIGN KEY([cod_ramo_contable])
REFERENCES [dbo].[tramo_contable] ([cod_ramo_contable]); ALTER TABLE [dbo].[vsol_di_cober] CHECK CONSTRAINT [fk_vsol_di_cober_tramo_contable];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_col_benef_historico]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_col_benef_historico_cod_usuario] FOREIGN KEY([cod_usuario])
REFERENCES [dbo].[tusuario] ([cod_usuario]); ALTER TABLE [dbo].[vsol_di_col_benef_historico] CHECK CONSTRAINT [fk_vsol_di_col_benef_historico_cod_usuario];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_col_benef_historico]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_col_benef_historico_di_col_wkf] FOREIGN KEY([id_pv_cero], [nro_aseg], [nro_pariente])
REFERENCES [dbo].[di_col_wkf] ([id_pv_cero], [nro_aseg], [nro_pariente]); ALTER TABLE [dbo].[vsol_di_col_benef_historico] CHECK CONSTRAINT [fk_vsol_di_col_benef_historico_di_col_wkf];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_col_benef_historico]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_col_benef_historico_testado_benef] FOREIGN KEY([cod_estado_cesion])
REFERENCES [dbo].[testado_benef] ([cod_estado]); ALTER TABLE [dbo].[vsol_di_col_benef_historico] CHECK CONSTRAINT [fk_vsol_di_col_benef_historico_testado_benef];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_col_contributorio]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_col_contributorio_pv] FOREIGN KEY([id_pv_cero])
REFERENCES [dbo].[pv_header] ([id_pv]); ALTER TABLE [dbo].[vsol_di_col_contributorio] CHECK CONSTRAINT [fk_vsol_di_col_contributorio_pv];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_reas]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_reas_cod_pais] FOREIGN KEY([cod_pais])
REFERENCES [dbo].[tpais] ([cod_pais]); ALTER TABLE [dbo].[vsol_di_reas] CHECK CONSTRAINT [fk_vsol_di_reas_cod_pais];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_reas]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_reas_tdpto] FOREIGN KEY([cod_pais], [cod_dpto])
REFERENCES [dbo].[tdpto] ([cod_pais], [cod_dpto]); ALTER TABLE [dbo].[vsol_di_reas] CHECK CONSTRAINT [fk_vsol_di_reas_tdpto];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_reas]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_reas_tmunicipio] FOREIGN KEY([cod_pais], [cod_dpto], [cod_municipio])
REFERENCES [dbo].[tmunicipio] ([cod_pais], [cod_dpto], [cod_municipio]); ALTER TABLE [dbo].[vsol_di_reas] CHECK CONSTRAINT [fk_vsol_di_reas_tmunicipio];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_di_reas]  WITH CHECK ADD  CONSTRAINT [fk_vsol_di_reas_tuso_inmueble] FOREIGN KEY([cod_uso])
REFERENCES [dbo].[tuso_inmueble] ([cod_uso]); ALTER TABLE [dbo].[vsol_di_reas] CHECK CONSTRAINT [fk_vsol_di_reas_tuso_inmueble];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_header]  WITH CHECK ADD  CONSTRAINT [fk_vsol_header_tperiodo_factur] FOREIGN KEY([cod_periodo_fact])
REFERENCES [dbo].[tperiodo_facturacion] ([cod_periodo_fact]); ALTER TABLE [dbo].[vsol_header] CHECK CONSTRAINT [fk_vsol_header_tperiodo_factur];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_importe]  WITH CHECK ADD  CONSTRAINT [fk_vsol_importe_vsol_varios] FOREIGN KEY([id_pv])
REFERENCES [dbo].[vsol_varios] ([id_pv]); ALTER TABLE [dbo].[vsol_importe] CHECK CONSTRAINT [fk_vsol_importe_vsol_varios];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador_wkf]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador_wkf]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador_wkf]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador_wkf]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador_wkf]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador_wkf]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pagador_wkf]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_importe_coas]  WITH CHECK ADD  CONSTRAINT [fk_vsol_pv_importe_coas_tmoneda] FOREIGN KEY([cod_moneda])
REFERENCES [dbo].[tmoneda] ([cod_moneda]); ALTER TABLE [dbo].[vsol_pv_importe_coas] CHECK CONSTRAINT [fk_vsol_pv_importe_coas_tmoneda];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [dbo].[vsol_pv_pagador]  WITH CHECK ADD FOREIGN KEY([cod_zona_pago])
REFERENCES [dbo].[tzona_pago] ([cod_zona_pago]);
USE [sise_atlantida_hn_parametros]; ALTER TABLE [GL].[CONCEPT]  WITH CHECK ADD  CONSTRAINT [FK_CONCEPT_REFERENCE_MODULE] FOREIGN KEY([MODULE_ID])
REFERENCES [GL].[MODULE] ([MODULE_ID]); ALTER TABLE [GL].[CONCEPT] CHECK CONSTRAINT [FK_CONCEPT_REFERENCE_MODULE];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [GL].[CONCEPT_PARAMETER]  WITH CHECK ADD  CONSTRAINT [FK_CONCEPT__REFERENCE_CONCEPT] FOREIGN KEY([CONCEPT_ID])
REFERENCES [GL].[CONCEPT] ([CONCEPT_ID]); ALTER TABLE [GL].[CONCEPT_PARAMETER] CHECK CONSTRAINT [FK_CONCEPT__REFERENCE_CONCEPT];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [GL].[CONCEPT_PARAMETER]  WITH CHECK ADD  CONSTRAINT [FK_CONCEPT__REFERENCE_PARAMETE] FOREIGN KEY([PARAMETER_ID])
REFERENCES [GL].[PARAMETER] ([PARAMETER_ID]); ALTER TABLE [GL].[CONCEPT_PARAMETER] CHECK CONSTRAINT [FK_CONCEPT__REFERENCE_PARAMETE];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [GL].[CONDITION]  WITH CHECK ADD  CONSTRAINT [FK_CONDITIO_REFERENCE_CONCEPT] FOREIGN KEY([CONCEPT_ID])
REFERENCES [GL].[CONCEPT] ([CONCEPT_ID]); ALTER TABLE [GL].[CONDITION] CHECK CONSTRAINT [FK_CONDITIO_REFERENCE_CONCEPT];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [GL].[RESULT]  WITH CHECK ADD  CONSTRAINT [FK_RESULT_REFERENCE_CONCEPT] FOREIGN KEY([CONCEPT_ID])
REFERENCES [GL].[CONCEPT] ([CONCEPT_ID]); ALTER TABLE [GL].[RESULT] CHECK CONSTRAINT [FK_RESULT_REFERENCE_CONCEPT];
USE [sise_atlantida_hn_parametros]; ALTER TABLE [REPORT].[FORMAT_TYPE]  WITH CHECK ADD  CONSTRAINT [FK_RFORMAT_T_REFERENCE_FORMAT] FOREIGN KEY([FORMAT_CD])
REFERENCES [REPORT].[FORMAT] ([FORMAT_CD]); ALTER TABLE [REPORT].[FORMAT_TYPE] CHECK CONSTRAINT [FK_RFORMAT_T_REFERENCE_FORMAT];

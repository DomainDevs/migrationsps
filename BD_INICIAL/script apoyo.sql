USE [sise_atlantida_sv_parametros]
GO

/****** Object:  Index [idx_stro_op_header]    Script Date: 6/2/2024 10:08:25 ******/
DROP INDEX [idx_stro_op_header] ON [dbo].[stro_op_header]
GO


ALTER TABLE stro_op_header
ALTER COLUMN  [cod_quien_abona] [numeric](18, 2)


/****** Object:  Index [idx_stro_op_header]    Script Date: 6/2/2024 10:08:25 ******/
CREATE NONCLUSTERED INDEX [idx_stro_op_header] ON [dbo].[stro_op_header]
(
	[cod_quien_abona] ASC,
	[cod_abona] ASC,
	[fec_pago] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO



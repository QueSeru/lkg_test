/****** Object:  Table [dbo].[sup_x_mkilm_ringi_ringi_business_plan_monitoring]    Script Date: 2026/11/06 15:08:06  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sup_x_mkilm_ringi_ringi_business_plan_monitoring]') AND type in (N'U'))
DROP TABLE [dbo].[sup_x_mkilm_ringi_ringi_business_plan_monitoring]
GO

/****** Object:  Table [dbo].[sup_x_mkilm_ringi_ringi_business_plan_monitoring]    Script Date: 2026/11/06 15:08:06 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[sup_x_mkilm_ringi_ringi_business_plan_monitoring](
	[u_ringi_no] [nvarchar](48) NULL,
	[number] [nvarchar](48) NULL,
	[u_year] [nvarchar](5) NULL,
	[u_q_full_year] [nvarchar](48) NULL,
	[u_accounting_period] [nvarchar](48) NULL,
	[u_planned_revenue] [int] NULL,
	[u_actual_revenue] [int] NULL,
	[u_variance_revenue] [int] NULL,
	[u_planned_pat_of_investee] [int] NULL,
	[u_actual_pat_of_investee] [int] NULL,
	[u_variance_pat_of_investee] [int] NULL,
	[u_planned_mitsuis_consolidated_pat] [int] NULL,
	[u_actual_mitsuis_consolidated_pat] [int] NULL,
	[u_variance_mitsuis_consolidated_pat] [int] NULL,
	[u_planned_cocf] [int] NULL,
	[u_actual_cocf] [int] NULL,
	[u_variance_cocf] [int] NULL,
	[u_planned_cash_in] [int] NULL,
	[u_actual_cash_in] [int] NULL,
	[u_variance_cash_in] [int] NULL,
	[u_planned_cash_out] [int] NULL,
	[u_actual_cash_out] [int] NULL,
	[u_variance_cash_out] [int] NULL,
	[u_currency_exchanged_from] [nvarchar](48) NULL,
	[u_currency_exchanged_to] [nvarchar](48) NULL,
	[u_exchange_rate_for_ringi_business_plan] [decimal](38, 2) NULL,
	[u_actual_exchange_rate] [decimal](38, 2) NULL,
	[sys_updated_on] [nvarchar](48) NULL,
	[sys_id] [nvarchar](39) NULL
) ON [PRIMARY]
GO


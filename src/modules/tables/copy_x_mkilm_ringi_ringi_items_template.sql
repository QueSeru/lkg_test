/****** Object:  Table [dbo].[copy_x_mkilm_ringi_ringi_items_template]    Script Date: 2026/11/06 15:05:27  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[copy_x_mkilm_ringi_ringi_items_template]') AND type in (N'U'))
DROP TABLE [dbo].[copy_x_mkilm_ringi_ringi_items_template]
GO

/****** Object:  Table [dbo].[copy_x_mkilm_ringi_ringi_items_template]    Script Date: 2026/11/06 15:05:27 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[copy_x_mkilm_ringi_ringi_items_template](
	[u_ringi_no] [nvarchar](48) NULL,
	[u_ringi_items] [nvarchar](39) NULL,
	[number] [nvarchar](48) NULL,
	[u_policy_or_execution] [nvarchar](48) NULL,
	[u_applying_amount_jpy_mil] [decimal](20, 2) NULL,
	[u_accumulative_aggregate_sum_of_investments_loans_and_guarantees_jpy_mil] [decimal](20, 2) NULL,
	[u_amount_of_loss_jpy_mil] [decimal](20, 2) NULL,
	[u_currency_exchanged_from] [nvarchar](48) NULL,
	[u_currency_exchanged_to] [nvarchar](48) NULL,
	[u_exchange_rate_as_of_the_application_to_from] [float] NULL,
	[u_customer_code] [nvarchar](120) NULL,
	[u_customer_code_not_registered] [bit] NULL,
	[u_company_name] [nvarchar](600) NULL,
	[u_note] [nvarchar](240) NULL,
	[sys_updated_on] [nvarchar](48) NULL,
	[sys_id] [nvarchar](39) NULL
) ON [PRIMARY]
GO


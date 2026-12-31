/****** Object:  Table [dbo].[imp_x_mkilm_ringi_ringi_items_master]    Script Date: 2026/11/06 15:09:01  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[imp_x_mkilm_ringi_ringi_items_master]') AND type in (N'U'))
DROP TABLE [dbo].[imp_x_mkilm_ringi_ringi_items_master]
GO

/****** Object:  Table [dbo].[imp_x_mkilm_ringi_ringi_items_master]    Script Date: 2026/11/06 15:09:01 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[imp_x_mkilm_ringi_ringi_items_master](
	[number] [nvarchar](48) NULL,
	[u_ringi_item_code] [nvarchar](18) NULL,
	[u_category] [nvarchar](96) NULL,
	[u_contents] [nvarchar](48) NULL,
	[u_second_contents] [nvarchar](48) NULL,
	[u_name_of_ringi_item_jp] [nvarchar](120) NULL,
	[u_name_of_ringi_item_en] [nvarchar](240) NULL,
	[active] [bit] NULL,
	[u_merger_filing] [bit] NULL,
	[u_large_shareholding_reporting_system] [bit] NULL,
	[u_effective_ringi_approval_period] [bit] NULL,
	[u_effective_ringi_approval_period_from] [bit] NULL,
	[u_effective_ringi_approval_period_to] [bit] NULL,
	[u_evergreen_clause] [bit] NULL,
	[u_notification_deadline] [bit] NULL,
	[u_legacy_project] [bit] NULL,
	[sys_id] [nvarchar](39) NULL
) ON [PRIMARY]
GO


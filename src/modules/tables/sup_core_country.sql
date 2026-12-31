/****** Object:  Table [dbo].[sup_core_country]    Script Date: 2026/12/07 16:18:26  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sup_core_country]') AND type in (N'U'))
DROP TABLE [dbo].[sup_core_country]
GO

/****** Object:  Table [dbo].[sup_core_country]    Script Date: 2026/12/07 16:18:26 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[sup_core_country](
	[active] [bit] NULL,
	[analytics_consent_policy] [nvarchar](600) NULL,
	[iana] [nvarchar](600) NULL,
	[iso3166_2] [nvarchar](600) NULL,
	[iso3166_3] [nvarchar](600) NULL,
	[name] [nvarchar](600) NULL,
	[order] [int] NULL,
	[population] [int] NULL,
	[sys_created_by] [nvarchar](600) NULL,
	[sys_created_on] [nvarchar](600) NULL,
	[sys_id] [nvarchar](600) NULL,
	[sys_mod_count] [int] NULL,
	[sys_updated_by] [nvarchar](600) NULL,
	[sys_updated_on] [nvarchar](600) NULL,
	[un_numeric] [int] NULL
) ON [PRIMARY]
GO


/****** Object:  Table [dbo].[imp_fx_currency]    Script Date: 2026/11/06 15:10:55  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[imp_fx_currency]') AND type in (N'U'))
DROP TABLE [dbo].[imp_fx_currency]
GO

/****** Object:  Table [dbo].[imp_fx_currency]    Script Date: 2026/11/06 15:10:55 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[imp_fx_currency](
	[active] [bit] NULL,
	[code] [nvarchar](48) NULL,
	[description] [nvarchar](1200) NULL,
	[name] [nvarchar](48) NULL,
	[numeric_code] [nvarchar](48) NULL,
	[symbol] [nvarchar](48) NULL,
	[sys_created_by] [nvarchar](48) NULL,
	[sys_created_on] [nvarchar](48) NULL,
	[sys_id] [nvarchar](39) NULL,
	[sys_mod_count] [int] NULL,
	[sys_updated_by] [nvarchar](48) NULL,
	[sys_updated_on] [nvarchar](48) NULL
) ON [PRIMARY]
GO


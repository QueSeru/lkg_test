/****** Object:  Table [dbo].[sup_x_mkilm_ringi_related_approved_ringi]    Script Date: 2026/11/06 15:03:47  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sup_x_mkilm_ringi_related_approved_ringi]') AND type in (N'U'))
DROP TABLE [dbo].[sup_x_mkilm_ringi_related_approved_ringi]
GO

/****** Object:  Table [dbo].[sup_x_mkilm_ringi_related_approved_ringi]    Script Date: 2026/11/06 15:03:47 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[sup_x_mkilm_ringi_related_approved_ringi](
	[u_ringi_no] [nvarchar](48) NULL,
	[number] [nvarchar](48) NULL,
	[u_approved_ringi_or_related_approved_ringi_no] [nvarchar](48) NULL,
	[u_approved_ringi_or_related_approved_ringi_no_by_dec_2025_on_old_ringi_wf] [nvarchar](48) NULL,
	[sys_updated_on] [nvarchar](48) NULL,
	[sys_id] [nvarchar](39) NULL,
	[u_approved_ringi_or_related_approved_ringi] [nvarchar](48) NULL
) ON [PRIMARY]
GO


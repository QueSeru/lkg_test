/****** Object:  Table [dbo].[imp_x_mkilm_mbk_core_client_mst]    Script Date: 2026/11/06 15:11:23  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[imp_x_mkilm_mbk_core_client_mst]') AND type in (N'U'))
DROP TABLE [dbo].[imp_x_mkilm_mbk_core_client_mst]
GO

/****** Object:  Table [dbo].[imp_x_mkilm_mbk_core_client_mst]    Script Date: 2026/11/06 15:11:23 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[imp_x_mkilm_mbk_core_client_mst](
	[sys_id] [nvarchar](39) NULL,
	[u_client_code] [nvarchar](120) NULL
) ON [PRIMARY]
GO


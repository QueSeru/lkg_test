/****** Object:  Table [dbo].[sup_cmn_department]    Script Date: 2026/12/07 16:14:48  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sup_cmn_department]') AND type in (N'U'))
DROP TABLE [dbo].[sup_cmn_department]
GO

/****** Object:  Table [dbo].[sup_cmn_department]    Script Date: 2026/12/07 16:14:48 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[sup_cmn_department](
	[business_unit] [nvarchar](600) NULL,
	[company] [nvarchar](600) NULL,
	[cost_center] [nvarchar](600) NULL,
	[dept_head] [nvarchar](600) NULL,
	[description] [nvarchar](max) NULL,
	[head_count] [int] NULL,
	[id] [nvarchar](600) NULL,
	[name] [nvarchar](600) NULL,
	[parent] [nvarchar](600) NULL,
	[parent_hp1] [nvarchar](600) NULL,
	[primary_contact] [nvarchar](600) NULL,
	[sys_created_by] [nvarchar](600) NULL,
	[sys_created_on] [nvarchar](600) NULL,
	[sys_id] [nvarchar](600) NULL,
	[sys_mod_count] [int] NULL,
	[sys_updated_by] [nvarchar](600) NULL,
	[sys_updated_on] [nvarchar](600) NULL,
	[u_active] [bit] NULL,
	[u_bloom_lv1_id] [nvarchar](600) NULL,
	[u_bloom_lv2_id] [nvarchar](600) NULL,
	[u_bloom_lv3_id] [nvarchar](600) NULL,
	[u_bloom_lv4_id] [nvarchar](600) NULL,
	[u_bloom_lv5_id] [nvarchar](600) NULL,
	[u_bloom_lv6_id] [nvarchar](600) NULL,
	[u_client_mst] [nvarchar](600) NULL,
	[u_combined_name] [nvarchar](600) NULL,
	[u_dept_code] [nvarchar](600) NULL,
	[u_fullname_en] [nvarchar](max) NULL,
	[u_fullname_ja] [nvarchar](max) NULL,
	[u_hr_code] [nvarchar](600) NULL,
	[u_members_group] [nvarchar](600) NULL,
	[u_name_en] [nvarchar](600) NULL,
	[u_organization_head] [nvarchar](600) NULL,
	[u_organization_hierarchy_code] [nvarchar](600) NULL,
	[u_organization_name] [nvarchar](max) NULL,
	[u_short_org_code] [nvarchar](600) NULL,
	[u_unit_type] [nvarchar](600) NULL,
	[u_workplace_city_code] [nvarchar](600) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


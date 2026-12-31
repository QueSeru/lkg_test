/****** Object:  Table [dbo].[imp_x_mkilm_ringi_ringi_main]    Script Date: 2026/11/06 15:01:43  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[imp_x_mkilm_ringi_ringi_main]') AND type in (N'U'))
DROP TABLE [dbo].[imp_x_mkilm_ringi_ringi_main]
GO

/****** Object:  Table [dbo].[imp_x_mkilm_ringi_ringi_main]    Script Date: 2026/11/06 15:01:43 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[imp_x_mkilm_ringi_ringi_main](
	[number] [nvarchar](48) NULL,
	[u_origination_date] [nvarchar](48) NULL,
	[u_application_date] [nvarchar](48) NULL,
	[u_application_date_of_joint_applicant] [nvarchar](48) NULL,
	[u_ringi_reception_date] [nvarchar](48) NULL,
	[u_reception_date_of_joint_applicant] [nvarchar](48) NULL,
	[u_ho_application_date] [nvarchar](48) NULL,
	[u_ho_application_date_of_joint_applicant] [nvarchar](48) NULL,
	[u_ho_reception_date] [nvarchar](48) NULL,
	[u_verification_date] [nvarchar](48) NULL,
	[u_final_verification_date] [nvarchar](48) NULL,
	[u_approval_date] [nvarchar](48) NULL,
	[u_pic_of_condition_confirmation_date] [nvarchar](48) NULL,
	[u_csi_no] [nvarchar](12) NULL,
	[u_after_fact_ringi] [bit] NULL,
	[u_project_name] [nvarchar](120) NULL,
	[u_delegation_of_authority] [nvarchar](48) NULL,
	[state] [int] NULL,
	[u_dept_name_of_originator] [nvarchar](39) NULL,
	[u_dept_name_of_originator_bloom_lv3_id] [nvarchar](39) NULL,
	[u_flow_stage] [nvarchar](48) NULL,
	[u_originator] [nvarchar](39) NULL,
	[u_supervisory_division] [nvarchar](39) NULL,
	[u_supervisory_division_bloom_lv3_id] [nvarchar](39) NULL,
	[u_pic_of_supervisory_division] [nvarchar](60) NULL,
	[u_select_ringi_items] [nvarchar](max) NULL,
	[u_applying_ringi_items] [nvarchar](max) NULL,
	[u_type_of_disclosure] [nvarchar](48) NULL,
	[u_reason_for_non_disclosure] [nvarchar](960) NULL,
	[u_co_editor] [nvarchar](max) NULL,
	[u_co_editior_dept] [nvarchar](max) NULL,
	[u_joint_application_same_bu] [nvarchar](48) NULL,
	[u_joint_application_other_bu] [nvarchar](48) NULL,
	[u_pic_of_changing_type_of_disclosure] [nvarchar](39) NULL,
	[u_pic_of_disclosure_maintenance] [nvarchar](max) NULL,
	[u_project_outline] [nvarchar](960) NULL,
	[u_reason_for_application] [nvarchar](960) NULL,
	[u_fulfillment_conditions_remarks_related_approved_ringi] [nvarchar](960) NULL,
	[u_effective_ringi_approval_period] [nvarchar](48) NULL,
	[u_effective_ringi_approval_period_from] [nvarchar](48) NULL,
	[u_effective_ringi_approval_period_to] [nvarchar](48) NULL,
	[u_evergreen_clause] [nvarchar](48) NULL,
	[u_notification_deadline] [nvarchar](48) NULL,
	[u_deliberation_council_investment_proposals] [nvarchar](48) NULL,
	[u_executive_committee] [nvarchar](48) NULL,
	[u_board_of_directors] [nvarchar](48) NULL,
	[u_merger_filing] [nvarchar](48) NULL,
	[u_large_shareholding_reporting_system] [nvarchar](48) NULL,
	[u_legacy_project] [nvarchar](48) NULL,
	[u_mitsui_materiality] [nvarchar](max) NULL,
	[u_relevance_mitsui_materiality] [nvarchar](308) NULL,
	[u_comment_for_approver] [nvarchar](max) NULL,
	[u_comment_council_investment_proposals] [nvarchar](max) NULL,
	[u_comment_of_executive_committee] [nvarchar](max) NULL,
	[u_comment_from_approver] [nvarchar](max) NULL,
	[u_comment_of_bod] [nvarchar](max) NULL,
	[u_condition_and_remark] [nvarchar](max) NULL,
	[u_agree] [int] NULL,
	[u_disagree] [int] NULL,
	[u_ho_comment_of_circulating_division] [nvarchar](max) NULL,
	[u_comment_circulating_division] [nvarchar](max) NULL,
	[u_fu_required] [bit] NULL,
	[u_approval_rejection_date] [nvarchar](48) NULL,
	[u_current_modifier] [nvarchar](max) NULL,
	[u_pull_back_flg] [bit] NULL,
	[u_migration_flg] [bit] NULL,
	[u_tax_check_sheets] [bit] NULL,
	[u_confirmed_internal_regulations_on_matters_to_be_resolved_or_reported_at_bod] [bit] NULL,
	[u_executive_committee_approval_date] [nvarchar](48) NULL,
	[u_board_of_directors_approval_date] [nvarchar](48) NULL,
	[u_jointapplication] [nvarchar](48) NULL,
	[sys_updated_on] [nvarchar](48) NULL,
	[sys_id] [nvarchar](39) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


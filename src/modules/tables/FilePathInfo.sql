/****** Object:  Table [dbo].[FilePathInfo]    Script Date: 2026/11/13 12:54:04  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[FilePathInfo]') AND type in (N'U'))
DROP TABLE [dbo].[FilePathInfo]
GO

/****** Object:  Table [dbo].[FilePathInfo]    Script Date: 2026/11/13 12:54:04 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[FilePathInfo](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[kinouid] [varchar](10) NULL,
	[num] [integer] null,
	[file_path] [varchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0013',1,'bloomcontainer01/tmp/Org001_Service');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0014',1,'bloomcontainer01/tmp/Org002_Service');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0015',1,'bloomcontainer01/tmp/Org003_Service');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0016',1,'bloomcontainer01/tmp/Org004_Service');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0017',1,'bloomcontainer01/tmp/Org005_Service');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0018',1,'bloomcontainer01/tmp/Org006_Service');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0019',1,'bloomcontainer01/tmp/Org007_Service');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0021',1,'bloomcontainer01/tmp/ZBGPZ025');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0024',1,'miraicontainer01/tmp/CXFT000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0025',1,'miraicontainer01/tmp/CXFT008101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0026',1,'miraicontainer01/tmp/CXFT000601');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0027',1,'miraicontainer01/tmp/CXFT007501');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0028',1,'miraicontainer01/tmp/CXFT000301');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0029',1,'miraicontainer01/tmp/CXFT000501');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0030',1,'miraicontainer01/tmp/CXFT008301');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0031',1,'miraicontainer01/tmp/CXFT001001');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0032',1,'miraicontainer01/tmp/CXFT007701');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0033',1,'miraicontainer01/tmp/CXFT000901');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0034',1,'miraicontainer01/tmp/CXFT008201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0035',1,'miraicontainer01/tmp/CXFT006401');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0036',1,'miraicontainer01/tmp/CXFT007401');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0037',1,'miraicontainer01/tmp/CXFT006301');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0038',1,'miraicontainer01/tmp/CXFT009401');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0039',1,'miraicontainer01/tmp/CXFT000701');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0040',1,'miraicontainer01/tmp/CXFT007601');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0041',1,'miraicontainer01/tmp/CXFT00A201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0042',1,'miraicontainer01/tmp/CXFT00A101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0043',1,'ringicontainer01/tmp/x_mkilm_ringi_if_out_prism_guarantee');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0022',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_seconded_officer_information');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0023',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_investee_company_supervisor_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0081',1,'wfkibancontainer01/tmp/x_mkilm_anbo_tb_user_auth_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0055',1,'anbowfcontainer01/tmp/x_mkilm_anbo_tb_ifout_mirai_transaction_verification');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0056',1,'anbowfcontainer01/tmp/x_mkilm_anbo_tb_ifout_mits_transaction_verification_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0057',1,'anbowfcontainer01/tmp/x_mkilm_anbo_tb_ifout_mits_verification_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0058',1,'anbowfcontainer01/tmp/x_mkilm_anbo_tb_ifout_mits_country_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0059',1,'anbowfcontainer01/tmp/x_mkilm_anbo_tb_ifout_mits_concerned_party_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0061',1,'anbowfcontainer01/tmp/x_mkilm_anbo_tb_ifout_stcwf_concerned_party_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0077',1,'anbowfcontainer01/tmp/x_mkilm_anbo_tb_ifout_mirai_classification');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0080',1,'miraicontainer01/tmp/CXFT009101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0111',1,'straviscontainer01/tmp/CSMO040201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0112',1,'straviscontainer01/tmp/CSMO030201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0113',1,'straviscontainer01/tmp/CSMO050201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0114',1,'straviscontainer01/tmp/CSMO040101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0115',1,'straviscontainer01/tmp/CSMO030101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0116',1,'straviscontainer01/tmp/CSMO050101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0122',1,'straviscontainer01/tmp/CSUT000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0123',1,'straviscontainer01/tmp/CSUT000102');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0124',1,'miraicontainer01/tmp/AXFD004101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0125',1,'miraicontainer01/tmp/AXFD000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0126',1,'miraicontainer01/tmp/AXFD004201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0127',1,'miraicontainer01/tmp/AXFD000201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0128',1,'miraicontainer01/tmp/AXFD005101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0129',1,'miraicontainer01/tmp/VSFD000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0130',1,'mugencontainer01/tmp/asia_BSPL');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0132',1,'mugencontainer01/tmp/asia_BS_long_term_change');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0134',1,'mugencontainer01/tmp/asia_investment_securities');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0136',1,'mugencontainer01/tmp/JEFD7010');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0138',1,'pacmancontainer01/tmp/MOCS0002');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0139',1,'pacmancontainer01/tmp/MOCS0012');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0140',1,'shmiraicontainer01/tmp/BSPL_achievement');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0141',1,'shmiraicontainer01/tmp/BS_long_term_change');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0143',1,'straviscontainer01/tmp/CSFC000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0144',1,'shmiraicontainer01/tmp/CXFD00B101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0149',1,'tudcontainer01/tmp/UTCS000102');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0151',1,'straviscontainer01/tmp/CSKC000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0152',1,'straviscontainer01/tmp/CSKC000201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0164',1,'mugencontainer01/tmp/europe_BSPL');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0165',1,'mugencontainer01/tmp/americas_BSPL');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0166',1,'mugencontainer01/tmp/europe_BS_long_term_change');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0167',1,'mugencontainer01/tmp/americas_BS_long_term_change');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0168',1,'mugencontainer01/tmp/europe_investment_securities');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0169',1,'mugencontainer01/tmp/americas_investment_securities');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0172',1,'straviscontainer01/tmp/CSKC000104');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0190',1,'straviscontainer01/tmp/CSKC000102');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0191',1,'straviscontainer01/tmp/CSKC000103');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0199',1,'tudcontainer01/tmp/UTDMP000102');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0148',1,'miraicontainer01/tmp/CXFT00A301');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0106',1,'miraicontainer01/tmp/CXFT005501');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0107',1,'miraicontainer01/tmp/CXFT001501');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0158',1,'tudcontainer01/tmp/TUDUSERT36');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0159',1,'guardcontainer01/tmp/x_mkilm_guard_tb_gr_com_pass_PRISM');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0159',2,'guardcontainer01/tmp/x_mkilm_guard_tb_gr_com_pass_BRIDGE');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0159',3,'guardcontainer01/tmp/x_mkilm_guard_tb_gr_com_pass_INTSTG');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0161',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_asset_details');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0162',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_grouping_master');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0160',1,'mugencontainer01/tmp/EMEA_CreditRisk_HandlingAchievement');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0163',1,'mugencontainer01/tmp/AMERICA_CreditRisk_HandlingAchievement');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0173',1,'mugencontainer01/tmp/EMEA_CreditRisk_APAR');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0174',1,'mugencontainer01/tmp/AMERICA_CreditRisk_APAR');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0192',1,'intstgcontainer01/tmp/AFFILIATE_CreditRisk_HandlingAchievement');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0193',1,'mugencontainer01/tmp/ASIA_CreditRisk_HandlingAchievement');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0194',1,'miraicontainer01/tmp/AXFD001201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0195',1,'mugencontainer01/tmp/ASIA_CreditRisk_APAR');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0196',1,'intstgcontainer01/tmp/AFFILIATE_CreditRisk_APAR');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0197',1,'intstgcontainer01/tmp/XGFD000401');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0198',1,'intstgcontainer01/tmp/XGFD000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0203',1,'shmiraicontainer01/tmp/AXAWV001');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0204',1,'shmiraicontainer01/tmp/CXFT000101');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0205',1,'shmiraicontainer01/tmp/CXFT007301');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0206',1,'shmiraicontainer01/tmp/CXFT006201');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0082',1,'ringicontainer01/tmp/x_mkilm_ringi_ringi_main');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0083',1,'ringicontainer01/tmp/x_mkilm_ringi_related_approved_ringi');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0084',1,'ringicontainer01/tmp/x_mkilm_ringi_ringi_items_template');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0085',1,'ringicontainer01/tmp/x_mkilm_ringi_investments_template');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0086',1,'ringicontainer01/tmp/x_mkilm_ringi_loans_template');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0103',1,'ringicontainer01/tmp/x_mkilm_ringi_ringi_business_plan_monitoring');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0183',1,'mbkcorecontainer01/tmp/cmn_department');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0184',1,'mbkcorecontainer01/tmp/sys_user');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0185',1,'mbkcorecontainer01/tmp/fx_currency');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0186',1,'mbkcorecontainer01/tmp/core_country');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0187',1,'ringicontainer01/tmp/x_mkilm_ringi_ringi_items_master');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0188',1,'ringicontainer01/tmp/x_mkilm_ringi_migration_shinseisho_and_kyokajoken');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0207',1,'mbkcorecontainer01/tmp/x_mkilm_mbk_core_client_mst');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0146',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_classification_code_change_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0147',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_group');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0150',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_capital_contribution_ratio');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0177',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_definition_stravis_actual');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0178',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_definition_stravis_forecast');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0179',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_definition_stravis_estimate');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0180',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_definition_stravis_plan');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0181',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_definition_other_system_with_control_latest');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0182',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_definition_other_system_no_control_last_month');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0189',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_company_definition_other_system_no_control_latest');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0244',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_basic_information_management');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP0245',1,'invprcontainer01/tmp/x_mkilm_invpr_ifout_investee_company');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',1,'straviscontainer01/tmp/adata_pkgsheet_sort');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',2,'straviscontainer01/tmp/adata_roic_acc');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',3,'straviscontainer01/tmp/adata_rpt_dtilac_sheet_nm');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',4,'straviscontainer01/tmp/adata_rpt_gene');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',5,'straviscontainer01/tmp/aname_regionaxis');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',6,'straviscontainer01/tmp/aname_rpt_dtilac');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',7,'straviscontainer01/tmp/aname_rpt_party');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',8,'straviscontainer01/tmp/cfs_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',9,'straviscontainer01/tmp/cfs_act_pfy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',10,'straviscontainer01/tmp/cfs_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',11,'straviscontainer01/tmp/cfs_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',12,'straviscontainer01/tmp/cfs_bp_af_fy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',13,'straviscontainer01/tmp/cfs_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',14,'straviscontainer01/tmp/cfs_reg_loc_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',15,'straviscontainer01/tmp/cfs_reg_loc_act_pfy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',16,'straviscontainer01/tmp/cfs_reg_loc_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',17,'straviscontainer01/tmp/cfs_reg_loc_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',18,'straviscontainer01/tmp/cfs_reg_loc_bp_af_fy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',19,'straviscontainer01/tmp/cfs_reg_loc_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',20,'straviscontainer01/tmp/cfs_reg_mer_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',21,'straviscontainer01/tmp/cfs_reg_mer_act_pfy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',22,'straviscontainer01/tmp/cfs_reg_mer_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',23,'straviscontainer01/tmp/cfs_reg_mer_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',24,'straviscontainer01/tmp/cfs_reg_mer_bp_af_fy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',25,'straviscontainer01/tmp/cfs_reg_mer_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',26,'straviscontainer01/tmp/cname_account');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',27,'straviscontainer01/tmp/cname_currency');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',28,'straviscontainer01/tmp/cname_dtilac');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',29,'straviscontainer01/tmp/cname_user');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',30,'straviscontainer01/tmp/crel_access');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',31,'straviscontainer01/tmp/cst_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',32,'straviscontainer01/tmp/cst_act_pfy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',33,'straviscontainer01/tmp/cst_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',34,'straviscontainer01/tmp/cst_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',35,'straviscontainer01/tmp/cst_bp_af_fy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',36,'straviscontainer01/tmp/cst_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',37,'straviscontainer01/tmp/cst_pclvl_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',38,'straviscontainer01/tmp/cst_pclvl_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',39,'straviscontainer01/tmp/cst_pclvl_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',40,'straviscontainer01/tmp/cst_pclvl_bp_af_fy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',41,'straviscontainer01/tmp/cst_pclvl_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',42,'straviscontainer01/tmp/cst_reg_loc_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',43,'straviscontainer01/tmp/cst_reg_loc_act_pfy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',44,'straviscontainer01/tmp/cst_reg_loc_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',45,'straviscontainer01/tmp/cst_reg_loc_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',46,'straviscontainer01/tmp/cst_reg_loc_bp_af_fy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',47,'straviscontainer01/tmp/cst_reg_loc_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',48,'straviscontainer01/tmp/cst_reg_mer_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',49,'straviscontainer01/tmp/cst_reg_mer_act_pfy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',50,'straviscontainer01/tmp/cst_reg_mer_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',51,'straviscontainer01/tmp/cst_reg_mer_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',52,'straviscontainer01/tmp/cst_reg_mer_bp_af_fy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',53,'straviscontainer01/tmp/cst_reg_mer_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',54,'straviscontainer01/tmp/csys_package_info');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',55,'straviscontainer01/tmp/lname_account');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',56,'straviscontainer01/tmp/lname_currency');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',57,'straviscontainer01/tmp/mdata_ratio');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',58,'straviscontainer01/tmp/mdef_account');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',59,'straviscontainer01/tmp/mdef_cf_tsfr');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',60,'straviscontainer01/tmp/mdef_comptaxrate');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',61,'straviscontainer01/tmp/mdef_conversion');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',62,'straviscontainer01/tmp/mname_account_axishiera');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',63,'straviscontainer01/tmp/mname_cftsfr_ptn');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',64,'straviscontainer01/tmp/mname_comp_optlist_item');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',65,'straviscontainer01/tmp/mname_jnlaxisa');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',66,'straviscontainer01/tmp/mname_jnlid');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',67,'straviscontainer01/tmp/mname_region');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',68,'straviscontainer01/tmp/mname_val_kbn');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',69,'straviscontainer01/tmp/mpdf_company');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',70,'straviscontainer01/tmp/mpdf_company_opt');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',71,'straviscontainer01/tmp/mpnm_axisa');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',72,'straviscontainer01/tmp/mpnm_company');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',73,'straviscontainer01/tmp/mrel_account_hierarchy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',74,'straviscontainer01/tmp/mrel_axishiera_a');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',75,'straviscontainer01/tmp/mrel_comaxisa');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',76,'straviscontainer01/tmp/mrel_dtilac_hierarchy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',77,'straviscontainer01/tmp/mrel_jnltype_hierarchy');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',78,'straviscontainer01/tmp/pkg_all_act');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',79,'straviscontainer01/tmp/pkg_all_af_h2');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',80,'straviscontainer01/tmp/pkg_all_af_q4');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',81,'straviscontainer01/tmp/pkg_all_bp_fnl');
INSERT INTO [dbo].[FilePathInfo]([kinouid],[num],[file_path]) values ('SBTIMP9999',82,'straviscontainer01/tmp/vmt_closing_date_setting');

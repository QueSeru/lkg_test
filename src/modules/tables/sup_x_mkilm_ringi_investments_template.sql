/****** Object:  Table [dbo].[sup_x_mkilm_ringi_investments_template]    Script Date: 2026/11/06 15:06:26  ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sup_x_mkilm_ringi_investments_template]') AND type in (N'U'))
DROP TABLE [dbo].[sup_x_mkilm_ringi_investments_template]
GO

/****** Object:  Table [dbo].[sup_x_mkilm_ringi_investments_template]    Script Date: 2026/11/06 15:06:26 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[sup_x_mkilm_ringi_investments_template](
	[number] [nvarchar](48) NULL,
	[u_location] [nvarchar](360) NULL,
	[u_classification_of_investee] [nvarchar](240) NULL,
	[u_country_of_actual_business_operations] [nvarchar](39) NULL,
	[u_date_of_capital_contribution_incorporation_starting_operation] [nvarchar](60) NULL,
	[u_business_description] [nvarchar](360) NULL,
	[u_capital_stock_jpy_mil] [int] NULL,
	[u_capital_structure] [nvarchar](1199) NULL,
	[u_total_necessary_funds_jpy_mil] [int] NULL,
	[u_breakdown_of_total_necessary_funds] [nvarchar](360) NULL,
	[u_funding_methods] [nvarchar](240) NULL,
	[u_list_of_officers_seconded_directors_employees_from_mitsui] [nvarchar](306) NULL,
	[u_number_of_employees] [int] NULL,
	[u_dividend_policy] [nvarchar](306) NULL,
	[u_project_irr] [decimal](16, 1) NULL,
	[u_mitsuis_consolidated_irr] [decimal](16, 1) NULL,
	[u_mitsuis_consolidated_rate_of_return_on_ilg] [decimal](16, 1) NULL,
	[u_risk_return] [decimal](16, 1) NULL,
	[u_long_term_interest_rate] [decimal](16, 2) NULL,
	[u_payback_period_years] [decimal](16, 1) NULL,
	[u_amount_of_guaranteed_liabilities_at_peak_jpy_mil] [int] NULL,
	[u_year_at_peak_of_guaranteed_liabilities] [int] NULL,
	[u_mitsuis_consolidated_pat_accumulated_amount_jpy_mil] [int] NULL,
	[u_project_period_years] [decimal](16, 1) NULL,
	[u_terminal_value_amount_jpy_mil] [int] NULL,
	[u_terminal_value_ratio] [decimal](16, 1) NULL,
	[u_calculation_method_of_terminal_value] [nvarchar](1199) NULL,
	[u_premium_amount_jpy_mil] [int] NULL,
	[u_premium_ratio] [decimal](16, 1) NULL,
	[u_roic] [decimal](16, 1) NULL,
	[u_fiscal_year_of_roic] [int] NULL,
	[u_cost_of_equity] [decimal](16, 1) NULL,
	[u_wacc] [decimal](16, 1) NULL,
	[u_market_assumptions] [nvarchar](1199) NULL,
	[u_basis_of_calculation_on_investment_amount] [nvarchar](1199) NULL,
	[u_accessory_conditions_related_to_investments] [nvarchar](1199) NULL,
	[u_fvtpl_or_fvto_ci] [nvarchar](60) NULL,
	[u_reason_for_fvtpl_or_fvto_ci] [nvarchar](600) NULL,
	[u_major_assumptions_pessimistic] [nvarchar](600) NULL,
	[u_project_irr_pessimistic] [decimal](16, 1) NULL,
	[u_mitsuis_consolidated_irr_pessimistic] [decimal](16, 1) NULL,
	[u_mitsuis_consolidated_rate_of_return_on_ilg_pessimistic] [decimal](16, 1) NULL,
	[u_risk_return_pessimistic] [decimal](16, 1) NULL,
	[u_mitsuis_consolidated_pat_pessimistic_jpy_mil] [int] NULL,
	[u_major_assumptions_optimistic] [nvarchar](600) NULL,
	[u_project_irr_optimistic] [decimal](16, 1) NULL,
	[u_mitsuis_consolidated_irr_optimistic] [decimal](16, 1) NULL,
	[u_mitsuis_consolidated_rate_of_return_on_ilg_optimistic] [decimal](16, 1) NULL,
	[u_risk_return_optimistic] [decimal](16, 2) NULL,
	[u_mitsuis_consolidated_pat_optimistic_jpy_mil] [int] NULL,
	[u_supplemental_info] [nvarchar](1199) NULL,
	[u_business_policy_and_strategy] [nvarchar](1200) NULL,
	[u_feasibility] [nvarchar](1199) NULL,
	[u_exit_path] [nvarchar](max) NULL,
	[u_triggering_events_for_exit] [nvarchar](600) NULL,
	[u_type_of_investment] [nvarchar](120) NULL,
	[u_ringi_item_not_needed] [bit] NULL,
	[sys_updated_on] [nvarchar](48) NULL,
	[sys_id] [nvarchar](39) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO


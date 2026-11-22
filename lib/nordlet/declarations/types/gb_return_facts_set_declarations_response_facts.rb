# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbReturnFactsSetDeclarationsResponseFacts < Internal::Types::Model
        field :company_type, -> { Integer }, optional: true, nullable: false, api_name: "companyType"

        field :associated_companies, -> { Integer }, optional: true, nullable: false, api_name: "associatedCompanies"

        field :partner_in_firm, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "partnerInFirm"

        field :small_companies_regime, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "smallCompaniesRegime"

        field :audit_exemption_section477, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "auditExemptionSection477"

        field :depreciation, -> { String }, optional: true, nullable: false

        field :amortisation, -> { String }, optional: true, nullable: false

        field :loss_or_profit_on_sale, -> { String }, optional: true, nullable: false, api_name: "lossOrProfitOnSale"

        field :entertaining, -> { String }, optional: true, nullable: false

        field :other_additions, -> { String }, optional: true, nullable: false, api_name: "otherAdditions"

        field :non_trading_loan_credits, -> { String }, optional: true, nullable: false, api_name: "nonTradingLoanCredits"

        field :non_trading_loan_debits, -> { String }, optional: true, nullable: false, api_name: "nonTradingLoanDebits"

        field :non_taxable_income, -> { String }, optional: true, nullable: false, api_name: "nonTaxableIncome"

        field :exempt_distributions, -> { String }, optional: true, nullable: false, api_name: "exemptDistributions"

        field :capital_allowances, -> { Nordlet::Declarations::Types::GbReturnFactsSetDeclarationsResponseFactsCapitalAllowances }, optional: true, nullable: false, api_name: "capitalAllowances"

        field :balancing_charges, -> { Nordlet::Declarations::Types::GbReturnFactsSetDeclarationsResponseFactsBalancingCharges }, optional: true, nullable: false, api_name: "balancingCharges"

        field :trading_losses_brought_forward, -> { String }, optional: true, nullable: false, api_name: "tradingLossesBroughtForward"

        field :gross_chargeable_gains, -> { String }, optional: true, nullable: false, api_name: "grossChargeableGains"

        field :allowable_losses, -> { String }, optional: true, nullable: false, api_name: "allowableLosses"

        field :qualifying_donations, -> { String }, optional: true, nullable: false, api_name: "qualifyingDonations"

        field :tax_already_paid, -> { String }, optional: true, nullable: false, api_name: "taxAlreadyPaid"

        field :declarant_name, -> { String }, optional: true, nullable: false, api_name: "declarantName"

        field :declarant_status, -> { String }, optional: true, nullable: false, api_name: "declarantStatus"

        field :senior_statutory_auditor, -> { String }, optional: true, nullable: false, api_name: "seniorStatutoryAuditor"
      end
    end
  end
end

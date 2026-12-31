# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolas < Internal::Types::Model
        field :employer, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployer }, optional: false, nullable: false

        field :employee, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployee }, optional: false, nullable: false

        field :employment, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployment }, optional: false, nullable: false

        field :prior_four_quarters_start, -> { String }, optional: false, nullable: false, api_name: "priorFourQuartersStart"

        field :prior_four_quarters, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasPriorFourQuartersItem] }, optional: false, nullable: false, api_name: "priorFourQuarters"

        field :prior_four_quarters_total_base, -> { String }, optional: false, nullable: false, api_name: "priorFourQuartersTotalBase"

        field :prior_four_quarters_insured_months, -> { Integer }, optional: false, nullable: false, api_name: "priorFourQuartersInsuredMonths"

        field :termination_remuneration, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasTerminationRemuneration }, optional: false, nullable: false, api_name: "terminationRemuneration"

        field :paternity_leave_days, -> { Integer }, optional: false, nullable: false, api_name: "paternityLeaveDays"

        field :prior_employer_paternity_leave_days, -> { Integer }, optional: false, nullable: false, api_name: "priorEmployerPaternityLeaveDays"

        field :parental_leave_days, -> { Integer }, optional: false, nullable: false, api_name: "parentalLeaveDays"

        field :prior_employer_parental_leave_days, -> { Integer }, optional: false, nullable: false, api_name: "priorEmployerParentalLeaveDays"

        field :tb_payer_site, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "tbPayerSite"

        field :tb_payer_benefits, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasTbPayerBenefitsItem] }, optional: false, nullable: false, api_name: "tbPayerBenefits"

        field :tb_payer_declaration, -> { String }, optional: false, nullable: false, api_name: "tbPayerDeclaration"

        field :unpaid_leave_over30days, -> { Integer }, optional: false, nullable: false, api_name: "unpaidLeaveOver30Days"

        field :unpaid_leave_periods_over30days, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasUnpaidLeavePeriodsOver30DaysItem] }, optional: false, nullable: false, api_name: "unpaidLeavePeriodsOver30Days"

        field :unpaid_leave_over30declaration, -> { String }, optional: false, nullable: false, api_name: "unpaidLeaveOver30Declaration"

        field :ytd_summary, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasYtdSummary }, optional: false, nullable: false, api_name: "ytdSummary"
      end
    end
  end
end

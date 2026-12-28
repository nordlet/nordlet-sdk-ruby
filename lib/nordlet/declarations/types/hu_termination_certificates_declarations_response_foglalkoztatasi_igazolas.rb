# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolas < Internal::Types::Model
        field :employer, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployer }, optional: false, nullable: false

        field :employee, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployee }, optional: false, nullable: false

        field :employment, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployment }, optional: false, nullable: false

        field :prior_four_quarters, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasPriorFourQuartersItem] }, optional: false, nullable: false, api_name: "priorFourQuarters"

        field :prior_four_quarters_total_base, -> { String }, optional: false, nullable: false, api_name: "priorFourQuartersTotalBase"

        field :prior_four_quarters_insured_months, -> { Integer }, optional: false, nullable: false, api_name: "priorFourQuartersInsuredMonths"

        field :paternity_leave_days, -> { Integer }, optional: false, nullable: false, api_name: "paternityLeaveDays"

        field :parental_leave_days, -> { Integer }, optional: false, nullable: false, api_name: "parentalLeaveDays"

        field :unpaid_leave_over30days, -> { Integer }, optional: false, nullable: false, api_name: "unpaidLeaveOver30Days"

        field :ytd_summary, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasYtdSummary }, optional: false, nullable: false, api_name: "ytdSummary"
      end
    end
  end
end

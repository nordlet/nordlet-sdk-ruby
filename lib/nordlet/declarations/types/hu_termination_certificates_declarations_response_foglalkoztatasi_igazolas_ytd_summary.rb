# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasYtdSummary < Internal::Types::Model
        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :insurance_period_start, -> { String }, optional: false, nullable: true, api_name: "insurancePeriodStart"

        field :insurance_period_end, -> { String }, optional: false, nullable: true, api_name: "insurancePeriodEnd"

        field :gross_income, -> { String }, optional: false, nullable: false, api_name: "grossIncome"

        field :withheld_szja, -> { String }, optional: false, nullable: false, api_name: "withheldSzja"

        field :contribution_base, -> { String }, optional: false, nullable: false, api_name: "contributionBase"

        field :withheld_tb, -> { String }, optional: false, nullable: false, api_name: "withheldTb"

        field :other_period_contribution_base, -> { String }, optional: false, nullable: false, api_name: "otherPeriodContributionBase"

        field :other_period_withheld_tb, -> { String }, optional: false, nullable: false, api_name: "otherPeriodWithheldTb"

        field :family_contribution_relief, -> { String }, optional: false, nullable: false, api_name: "familyContributionRelief"

        field :payable_tb, -> { String }, optional: false, nullable: false, api_name: "payableTb"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasYtdSummary < Internal::Types::Model
        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :gross_income, -> { String }, optional: false, nullable: false, api_name: "grossIncome"

        field :withheld_szja, -> { String }, optional: false, nullable: false, api_name: "withheldSzja"

        field :contribution_base, -> { String }, optional: false, nullable: false, api_name: "contributionBase"

        field :withheld_tb, -> { String }, optional: false, nullable: false, api_name: "withheldTb"

        field :family_contribution_relief, -> { String }, optional: false, nullable: false, api_name: "familyContributionRelief"

        field :payable_tb, -> { String }, optional: false, nullable: false, api_name: "payableTb"
      end
    end
  end
end

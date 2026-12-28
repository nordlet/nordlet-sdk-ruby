# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseNavAdatlap < Internal::Types::Model
        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :combined_tax_base, -> { String }, optional: false, nullable: false, api_name: "combinedTaxBase"

        field :wage_income, -> { String }, optional: false, nullable: false, api_name: "wageIncome"

        field :other_dependent_income, -> { String }, optional: false, nullable: false, api_name: "otherDependentIncome"

        field :allowances, -> { Internal::Types::Hash[String, String] }, optional: false, nullable: false

        field :total_allowances, -> { String }, optional: false, nullable: false, api_name: "totalAllowances"

        field :tax_base, -> { String }, optional: false, nullable: false, api_name: "taxBase"

        field :withheld_szja, -> { String }, optional: false, nullable: false, api_name: "withheldSzja"
      end
    end
  end
end

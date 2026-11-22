# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbReturnFactsSetDeclarationsResponseFactsCapitalAllowances < Internal::Types::Model
        field :full_expensing, -> { String }, optional: true, nullable: false, api_name: "fullExpensing"

        field :annual_investment_allowance, -> { String }, optional: true, nullable: false, api_name: "annualInvestmentAllowance"

        field :special_rate_pool, -> { String }, optional: true, nullable: false, api_name: "specialRatePool"

        field :main_pool, -> { String }, optional: true, nullable: false, api_name: "mainPool"

        field :structures_and_buildings, -> { String }, optional: true, nullable: false, api_name: "structuresAndBuildings"

        field :other, -> { String }, optional: true, nullable: false
      end
    end
  end
end

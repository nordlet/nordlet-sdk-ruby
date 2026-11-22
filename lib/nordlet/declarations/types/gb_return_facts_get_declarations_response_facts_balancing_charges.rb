# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbReturnFactsGetDeclarationsResponseFactsBalancingCharges < Internal::Types::Model
        field :full_expensing, -> { String }, optional: true, nullable: false, api_name: "fullExpensing"

        field :special_rate_pool, -> { String }, optional: true, nullable: false, api_name: "specialRatePool"

        field :main_pool, -> { String }, optional: true, nullable: false, api_name: "mainPool"

        field :other, -> { String }, optional: true, nullable: false
      end
    end
  end
end

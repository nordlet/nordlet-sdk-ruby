# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP45GetDeclarationsResponseThisEmployment < Internal::Types::Model
        field :total_pay, -> { String }, optional: false, nullable: false, api_name: "totalPay"

        field :total_tax, -> { String }, optional: false, nullable: false, api_name: "totalTax"
      end
    end
  end
end

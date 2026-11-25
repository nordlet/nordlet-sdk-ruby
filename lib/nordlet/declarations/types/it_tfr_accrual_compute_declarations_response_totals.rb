# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrAccrualComputeDeclarationsResponseTotals < Internal::Types::Model
        field :kept, -> { String }, optional: false, nullable: false

        field :paid_out, -> { String }, optional: false, nullable: false, api_name: "paidOut"

        field :accrual, -> { String }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrAccrualComputeDeclarationsResponseRowsItemLeftOutItem < Internal::Types::Model
        field :payment_type, -> { String }, optional: false, nullable: false, api_name: "paymentType"

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

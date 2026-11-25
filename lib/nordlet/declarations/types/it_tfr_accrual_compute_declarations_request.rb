# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrAccrualComputeDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :month, -> { Integer }, optional: false, nullable: false

        field :include_payment_types, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "includePaymentTypes"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeWithholdingReconciliationGetDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :tax_paid, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "taxPaid"
      end
    end
  end
end

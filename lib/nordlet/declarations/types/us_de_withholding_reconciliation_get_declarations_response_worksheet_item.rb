# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeWithholdingReconciliationGetDeclarationsResponseWorksheetItem < Internal::Types::Model
        field :month, -> { Integer }, optional: false, nullable: false

        field :tax_paid, -> { String }, optional: false, nullable: true, api_name: "taxPaid"

        field :tax_withheld, -> { String }, optional: false, nullable: false, api_name: "taxWithheld"
      end
    end
  end
end

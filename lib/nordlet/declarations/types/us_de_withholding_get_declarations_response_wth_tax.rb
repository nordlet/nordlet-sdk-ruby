# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeWithholdingGetDeclarationsResponseWthTax < Internal::Types::Model
        field :taxpayer_id, -> { String }, optional: false, nullable: true, api_name: "taxpayerId"

        field :tax_period_beginning, -> { String }, optional: false, nullable: false, api_name: "taxPeriodBeginning"

        field :tax_period_ending, -> { String }, optional: false, nullable: false, api_name: "taxPeriodEnding"

        field :line1, -> { String }, optional: false, nullable: false

        field :line2, -> { String }, optional: false, nullable: false
      end
    end
  end
end

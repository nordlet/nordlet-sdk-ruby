# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeWithholdingReconciliationGetDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :taxpayer_id, -> { String }, optional: false, nullable: true, api_name: "taxpayerId"

        field :tax_period_starting, -> { String }, optional: false, nullable: false, api_name: "taxPeriodStarting"

        field :tax_period_ending, -> { String }, optional: false, nullable: false, api_name: "taxPeriodEnding"

        field :line1, -> { String }, optional: false, nullable: false

        field :line2, -> { Integer }, optional: false, nullable: false

        field :line3, -> { String }, optional: false, nullable: false

        field :line4, -> { String }, optional: false, nullable: true

        field :line5a, -> { String }, optional: false, nullable: true

        field :line5b, -> { String }, optional: false, nullable: true

        field :line6, -> { String }, optional: false, nullable: true

        field :worksheet, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsDeWithholdingReconciliationGetDeclarationsResponseWorksheetItem] }, optional: false, nullable: false

        field :total_tax_paid, -> { String }, optional: false, nullable: true, api_name: "totalTaxPaid"

        field :total_tax_withheld, -> { String }, optional: false, nullable: false, api_name: "totalTaxWithheld"

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Sales
    module Types
      class InvoicesApplyAdvanceSalesResponseAdvanceOrderLinesItem < Internal::Types::Model
        field :description, -> { String }, optional: false, nullable: false

        field :unit, -> { String }, optional: true, nullable: false

        field :quantity, -> { String }, optional: true, nullable: false

        field :unit_price_excl_vat, -> { String }, optional: true, nullable: false, api_name: "unitPriceExclVat"

        field :net_amount, -> { String }, optional: false, nullable: false, api_name: "netAmount"

        field :vat_amount, -> { String }, optional: false, nullable: false, api_name: "vatAmount"

        field :vat_classifier_code, -> { String }, optional: true, nullable: false, api_name: "vatClassifierCode"

        field :vat_rate_percent, -> { String }, optional: true, nullable: false, api_name: "vatRatePercent"
      end
    end
  end
end

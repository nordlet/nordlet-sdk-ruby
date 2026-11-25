# frozen_string_literal: true

module Nordlet
  module Purchases
    module Types
      class InvoicesProposeLinesPurchasesRequestLinesItem < Internal::Types::Model
        field :item_id, -> { String }, optional: true, nullable: false, api_name: "itemId"

        field :vat_rate_percent, -> { String }, optional: true, nullable: false, api_name: "vatRatePercent"

        field :vat_amount, -> { String }, optional: true, nullable: false, api_name: "vatAmount"
      end
    end
  end
end

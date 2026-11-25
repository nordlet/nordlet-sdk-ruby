# frozen_string_literal: true

module Nordlet
  module Purchases
    module Types
      class InvoicesProposeLinesPurchasesResponseLinesItem < Internal::Types::Model
        field :account_code, -> { String }, optional: false, nullable: true, api_name: "accountCode"

        field :account_reason, -> { String }, optional: false, nullable: true, api_name: "accountReason"

        field :vat_classifier_code, -> { String }, optional: false, nullable: true, api_name: "vatClassifierCode"

        field :vat_reason, -> { String }, optional: false, nullable: true, api_name: "vatReason"

        field :vat_candidates, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "vatCandidates"
      end
    end
  end
end

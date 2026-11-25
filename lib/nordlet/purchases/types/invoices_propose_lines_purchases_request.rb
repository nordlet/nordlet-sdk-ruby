# frozen_string_literal: true

module Nordlet
  module Purchases
    module Types
      class InvoicesProposeLinesPurchasesRequest < Internal::Types::Model
        field :partner_id, -> { String }, optional: false, nullable: false, api_name: "partnerId"

        field :document_date, -> { String }, optional: true, nullable: false, api_name: "documentDate"

        field :lines, -> { Internal::Types::Array[Nordlet::Purchases::Types::InvoicesProposeLinesPurchasesRequestLinesItem] }, optional: false, nullable: false
      end
    end
  end
end

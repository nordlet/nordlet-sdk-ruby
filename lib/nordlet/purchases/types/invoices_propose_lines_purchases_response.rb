# frozen_string_literal: true

module Nordlet
  module Purchases
    module Types
      class InvoicesProposeLinesPurchasesResponse < Internal::Types::Model
        field :lines, -> { Internal::Types::Array[Nordlet::Purchases::Types::InvoicesProposeLinesPurchasesResponseLinesItem] }, optional: false, nullable: false
      end
    end
  end
end

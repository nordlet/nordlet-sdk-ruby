# frozen_string_literal: true

module Nordlet
  module Sales
    module Types
      class InvoicesZugferdPdfSalesRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :locale, -> { Nordlet::Sales::Types::InvoicesZugferdPdfSalesRequestLocale }, optional: true, nullable: false
      end
    end
  end
end

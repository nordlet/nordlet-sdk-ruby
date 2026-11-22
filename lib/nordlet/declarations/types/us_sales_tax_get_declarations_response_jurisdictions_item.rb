# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsSalesTaxGetDeclarationsResponseJurisdictionsItem < Internal::Types::Model
        field :jurisdiction, -> { String }, optional: false, nullable: false

        field :documents, -> { Integer }, optional: false, nullable: false

        field :taxable_sales, -> { String }, optional: false, nullable: false, api_name: "taxableSales"

        field :exempt_sales, -> { String }, optional: false, nullable: false, api_name: "exemptSales"

        field :sales_tax, -> { String }, optional: false, nullable: false, api_name: "salesTax"
      end
    end
  end
end

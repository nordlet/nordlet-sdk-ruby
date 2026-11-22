# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsSalesTaxGetDeclarationsResponse < Internal::Types::Model
        field :from, -> { String }, optional: false, nullable: false

        field :to, -> { String }, optional: false, nullable: false

        field :jurisdictions, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsSalesTaxGetDeclarationsResponseJurisdictionsItem] }, optional: false, nullable: false

        field :sales_tax, -> { String }, optional: false, nullable: false, api_name: "salesTax"

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

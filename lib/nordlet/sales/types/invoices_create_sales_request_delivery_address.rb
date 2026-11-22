# frozen_string_literal: true

module Nordlet
  module Sales
    module Types
      # Where the goods or services are delivered, when not at the customer's address; it decides the state of the sales
      # tax when `salesTaxJurisdiction` is not given.
      class InvoicesCreateSalesRequestDeliveryAddress < Internal::Types::Model
        field :street, -> { String }, optional: true, nullable: false

        field :city, -> { String }, optional: true, nullable: false

        field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"

        field :country_code, -> { String }, optional: true, nullable: false, api_name: "countryCode"

        field :subdivision, -> { String }, optional: true, nullable: false
      end
    end
  end
end

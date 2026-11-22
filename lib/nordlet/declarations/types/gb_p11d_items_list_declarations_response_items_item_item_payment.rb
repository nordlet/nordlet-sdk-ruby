# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItemPayment < Internal::Types::Model
        field :payment, -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemPaymentPayment }, optional: false, nullable: false

        field :other_description, -> { String }, optional: true, nullable: false, api_name: "otherDescription"

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

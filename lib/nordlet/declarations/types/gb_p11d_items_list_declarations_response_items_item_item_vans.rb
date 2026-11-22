# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItemVans < Internal::Types::Model
        field :amount, -> { String }, optional: false, nullable: false

        field :fuel_amount, -> { String }, optional: true, nullable: false, api_name: "fuelAmount"
      end
    end
  end
end

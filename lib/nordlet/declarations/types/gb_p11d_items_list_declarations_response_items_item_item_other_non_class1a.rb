# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItemOtherNonClass1A < Internal::Types::Model
        field :item, -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemOtherNonClass1AItem }, optional: false, nullable: false

        field :other_description, -> { String }, optional: true, nullable: false, api_name: "otherDescription"

        field :cost, -> { String }, optional: false, nullable: false

        field :made_good, -> { String }, optional: false, nullable: false, api_name: "madeGood"
      end
    end
  end
end

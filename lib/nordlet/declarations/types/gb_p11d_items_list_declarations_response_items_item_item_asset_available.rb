# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItemAssetAvailable < Internal::Types::Model
        field :asset, -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemAssetAvailableAsset }, optional: false, nullable: false

        field :other_description, -> { String }, optional: true, nullable: false, api_name: "otherDescription"

        field :annual_value, -> { String }, optional: false, nullable: false, api_name: "annualValue"

        field :made_good, -> { String }, optional: false, nullable: false, api_name: "madeGood"
      end
    end
  end
end

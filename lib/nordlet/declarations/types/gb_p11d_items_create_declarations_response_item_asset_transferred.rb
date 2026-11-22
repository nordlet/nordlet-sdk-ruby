# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsCreateDeclarationsResponseItemAssetTransferred < Internal::Types::Model
        field :asset, -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemAssetTransferredAsset }, optional: false, nullable: false

        field :other_description, -> { String }, optional: true, nullable: false, api_name: "otherDescription"

        field :cost, -> { String }, optional: false, nullable: false

        field :made_good, -> { String }, optional: false, nullable: false, api_name: "madeGood"
      end
    end
  end
end

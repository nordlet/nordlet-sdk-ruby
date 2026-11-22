# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponse < Internal::Types::Model
        field :items, -> { Internal::Types::Array[Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItem] }, optional: false, nullable: false
      end
    end
  end
end

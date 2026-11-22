# frozen_string_literal: true

module Nordlet
  module Partners
    module Types
      class SalesTaxExemptionsListPartnersResponse < Internal::Types::Model
        field :items, -> { Internal::Types::Array[Nordlet::Partners::Types::SalesTaxExemptionsListPartnersResponseItemsItem] }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Partners
    module Types
      class SalesTaxExemptionsCancelPartnersRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :cancelled_on, -> { String }, optional: false, nullable: false, api_name: "cancelledOn"
      end
    end
  end
end

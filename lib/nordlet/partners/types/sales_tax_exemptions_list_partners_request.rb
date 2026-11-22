# frozen_string_literal: true

module Nordlet
  module Partners
    module Types
      class SalesTaxExemptionsListPartnersRequest < Internal::Types::Model
        field :partner_id, -> { String }, optional: true, nullable: false, api_name: "partnerId"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseLetiltasiIgazolas < Internal::Types::Model
        field :has_garnishments, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "hasGarnishments"

        field :items, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseLetiltasiIgazolasItemsItem] }, optional: false, nullable: false

        field :declaration, -> { String }, optional: false, nullable: false
      end
    end
  end
end

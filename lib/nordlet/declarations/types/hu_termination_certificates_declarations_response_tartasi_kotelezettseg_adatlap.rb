# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseTartasiKotelezettsegAdatlap < Internal::Types::Model
        field :has_obligations, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "hasObligations"

        field :obligation_count, -> { Integer }, optional: false, nullable: false, api_name: "obligationCount"

        field :items, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseTartasiKotelezettsegAdatlapItemsItem] }, optional: false, nullable: false

        field :declaration, -> { String }, optional: false, nullable: false
      end
    end
  end
end

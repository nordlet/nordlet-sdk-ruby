# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasTerminationRemuneration < Internal::Types::Model
        field :base_wage, -> { String }, optional: false, nullable: true, api_name: "baseWage"

        field :absence_fee, -> { String }, optional: false, nullable: true, api_name: "absenceFee"

        field :other_entitlements, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasTerminationRemunerationOtherEntitlementsItem] }, optional: false, nullable: false, api_name: "otherEntitlements"

        field :severance_amount, -> { String }, optional: false, nullable: false, api_name: "severanceAmount"
      end
    end
  end
end

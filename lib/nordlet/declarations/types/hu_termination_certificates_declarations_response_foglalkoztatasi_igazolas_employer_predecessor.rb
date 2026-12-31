# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployerPredecessor < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :address, -> { String }, optional: false, nullable: true

        field :tax_number, -> { String }, optional: false, nullable: true, api_name: "taxNumber"

        field :period_from, -> { String }, optional: false, nullable: true, api_name: "periodFrom"

        field :period_to, -> { String }, optional: false, nullable: true, api_name: "periodTo"

        field :relationship_type, -> { String }, optional: false, nullable: true, api_name: "relationshipType"
      end
    end
  end
end

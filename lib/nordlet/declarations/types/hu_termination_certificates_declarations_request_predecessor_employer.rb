# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsRequestPredecessorEmployer < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :address, -> { String }, optional: true, nullable: false

        field :tax_number, -> { String }, optional: true, nullable: false, api_name: "taxNumber"

        field :period_from, -> { String }, optional: true, nullable: false, api_name: "periodFrom"

        field :period_to, -> { String }, optional: true, nullable: false, api_name: "periodTo"

        field :relationship_type, -> { String }, optional: true, nullable: false, api_name: "relationshipType"
      end
    end
  end
end

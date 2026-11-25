# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6 < Internal::Types::Model
        field :fields, -> { Internal::Types::Array[Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6FieldsItem] }, optional: false, nullable: false

        field :reductions, -> { Internal::Types::Array[Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6ReductionsItem] }, optional: false, nullable: false

        field :related_parties, -> { Internal::Types::Array[Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6RelatedPartiesItem] }, optional: false, nullable: false, api_name: "relatedParties"
      end
    end
  end
end

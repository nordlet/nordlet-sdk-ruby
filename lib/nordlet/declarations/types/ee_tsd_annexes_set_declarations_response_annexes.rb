# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsResponseAnnexes < Internal::Types::Model
        field :annex4, -> { Internal::Types::Array[Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex4Item] }, optional: false, nullable: true

        field :annex5, -> { Internal::Types::Array[Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex5Item] }, optional: false, nullable: true

        field :annex6, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6 }, optional: false, nullable: true

        field :income_tax, -> { String }, optional: false, nullable: false, api_name: "incomeTax"

        field :social_tax, -> { String }, optional: false, nullable: false, api_name: "socialTax"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsResponseInput < Internal::Types::Model
        field :annex4, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseInputAnnex4 }, optional: true, nullable: false

        field :annex5, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseInputAnnex5 }, optional: true, nullable: false

        field :annex6, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseInputAnnex6 }, optional: true, nullable: false
      end
    end
  end
end

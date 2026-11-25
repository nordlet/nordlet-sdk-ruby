# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesGetDeclarationsResponseInput < Internal::Types::Model
        field :annex4, -> { Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponseInputAnnex4 }, optional: true, nullable: false

        field :annex5, -> { Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponseInputAnnex5 }, optional: true, nullable: false

        field :annex6, -> { Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponseInputAnnex6 }, optional: true, nullable: false
      end
    end
  end
end

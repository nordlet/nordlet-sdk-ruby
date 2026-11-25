# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :month, -> { Integer }, optional: false, nullable: false

        field :annex4, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsRequestAnnex4 }, optional: true, nullable: false

        field :annex5, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsRequestAnnex5 }, optional: true, nullable: false

        field :annex6, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsRequestAnnex6 }, optional: true, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :month, -> { Integer }, optional: false, nullable: false

        field :input, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseInput }, optional: false, nullable: false

        field :annexes, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseAnnexes }, optional: false, nullable: true
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneComputeDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :positions, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsResponsePositionsItem] }, optional: false, nullable: false

        field :regolazione, -> { Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsResponseRegolazione }, optional: false, nullable: false

        field :rata, -> { Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsResponseRata }, optional: false, nullable: false

        field :total, -> { String }, optional: false, nullable: false

        field :instalments, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsResponseInstalmentsItem] }, optional: false, nullable: false

        field :f24, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsResponseF24Item] }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

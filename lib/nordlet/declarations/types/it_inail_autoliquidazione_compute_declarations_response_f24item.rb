# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneComputeDeclarationsResponseF24Item < Internal::Types::Model
        field :codice_sede, -> { String }, optional: false, nullable: false, api_name: "codiceSede"

        field :codice_ditta, -> { String }, optional: false, nullable: false, api_name: "codiceDitta"

        field :cc, -> { String }, optional: false, nullable: false

        field :numero_riferimento, -> { String }, optional: false, nullable: false, api_name: "numeroRiferimento"

        field :causale, -> { String }, optional: false, nullable: false

        field :importo, -> { String }, optional: false, nullable: false

        field :credito, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end

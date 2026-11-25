# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneComputeDeclarationsResponseRegolazione < Internal::Types::Model
        field :totale, -> { String }, optional: false, nullable: false

        field :addizionale, -> { String }, optional: false, nullable: false

        field :rata_anticipata, -> { String }, optional: false, nullable: false, api_name: "rataAnticipata"

        field :importo, -> { String }, optional: false, nullable: false
      end
    end
  end
end

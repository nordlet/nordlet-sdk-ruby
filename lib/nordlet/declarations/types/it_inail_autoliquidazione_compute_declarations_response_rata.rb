# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneComputeDeclarationsResponseRata < Internal::Types::Model
        field :totale, -> { String }, optional: false, nullable: false

        field :addizionale, -> { String }, optional: false, nullable: false

        field :importo, -> { String }, optional: false, nullable: false
      end
    end
  end
end

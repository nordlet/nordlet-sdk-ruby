# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneF24DeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :positions, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItInailAutoliquidazioneF24DeclarationsRequestPositionsItem] }, optional: false, nullable: false

        field :rata_anticipata, -> { String }, optional: true, nullable: false, api_name: "rataAnticipata"

        field :rateazione, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :codice_ditta, -> { String }, optional: true, nullable: false, api_name: "codiceDitta"

        field :codice_ditta_control_code, -> { String }, optional: true, nullable: false, api_name: "codiceDittaControlCode"

        field :sede_inail, -> { String }, optional: true, nullable: false, api_name: "sedeInail"

        field :instalment, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end

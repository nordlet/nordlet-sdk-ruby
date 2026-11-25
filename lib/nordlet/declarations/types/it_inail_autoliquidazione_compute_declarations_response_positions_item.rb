# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneComputeDeclarationsResponsePositionsItem < Internal::Types::Model
        field :pat, -> { String }, optional: false, nullable: false

        field :pat_control_code, -> { String }, optional: false, nullable: false, api_name: "patControlCode"

        field :voce, -> { String }, optional: false, nullable: false

        field :employees, -> { Integer }, optional: false, nullable: false

        field :retribuzioni, -> { String }, optional: false, nullable: false

        field :quote_esenti, -> { String }, optional: false, nullable: false, api_name: "quoteEsenti"

        field :imponibile_regolazione, -> { String }, optional: false, nullable: false, api_name: "imponibileRegolazione"

        field :premio_regolazione, -> { String }, optional: false, nullable: false, api_name: "premioRegolazione"

        field :riduzione_regolazione, -> { String }, optional: false, nullable: false, api_name: "riduzioneRegolazione"

        field :totale_regolazione, -> { String }, optional: false, nullable: false, api_name: "totaleRegolazione"

        field :imponibile_rata, -> { String }, optional: false, nullable: false, api_name: "imponibileRata"

        field :premio_rata, -> { String }, optional: false, nullable: false, api_name: "premioRata"

        field :riduzione_rata, -> { String }, optional: false, nullable: false, api_name: "riduzioneRata"

        field :totale_rata, -> { String }, optional: false, nullable: false, api_name: "totaleRata"
      end
    end
  end
end

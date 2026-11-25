# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneComputeDeclarationsRequestPositionsItem < Internal::Types::Model
        field :pat, -> { String }, optional: false, nullable: false

        field :pat_control_code, -> { String }, optional: false, nullable: false, api_name: "patControlCode"

        field :voce, -> { String }, optional: false, nullable: false

        field :tasso_regolazione, -> { String }, optional: false, nullable: false, api_name: "tassoRegolazione"

        field :tasso_rata, -> { String }, optional: false, nullable: false, api_name: "tassoRata"

        field :riduzione_regolazione, -> { String }, optional: true, nullable: false, api_name: "riduzioneRegolazione"

        field :riduzione_rata, -> { String }, optional: true, nullable: false, api_name: "riduzioneRata"

        field :quote_esenti, -> { String }, optional: true, nullable: false, api_name: "quoteEsenti"

        field :retribuzioni_rata, -> { String }, optional: true, nullable: false, api_name: "retribuzioniRata"

        field :employee_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "employeeIds"
      end
    end
  end
end

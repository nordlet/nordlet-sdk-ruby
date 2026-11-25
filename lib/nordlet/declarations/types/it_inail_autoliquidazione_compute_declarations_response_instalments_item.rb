# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItInailAutoliquidazioneComputeDeclarationsResponseInstalmentsItem < Internal::Types::Model
        field :number, -> { Integer }, optional: false, nullable: false

        field :due_date, -> { String }, optional: false, nullable: false, api_name: "dueDate"

        field :amount, -> { String }, optional: false, nullable: false

        field :interest, -> { String }, optional: false, nullable: true
      end
    end
  end
end

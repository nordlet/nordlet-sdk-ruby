# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrRevaluationPostDeclarationsResponse < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :year, -> { Integer }, optional: false, nullable: false

        field :date, -> { String }, optional: false, nullable: false

        field :rate, -> { String }, optional: false, nullable: false

        field :rows, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItTfrRevaluationPostDeclarationsResponseRowsItem] }, optional: false, nullable: false

        field :totals, -> { Nordlet::Declarations::Types::ItTfrRevaluationPostDeclarationsResponseTotals }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

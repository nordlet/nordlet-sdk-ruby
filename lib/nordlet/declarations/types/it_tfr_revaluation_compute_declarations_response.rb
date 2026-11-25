# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrRevaluationComputeDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :date, -> { String }, optional: false, nullable: false

        field :rate, -> { String }, optional: false, nullable: false

        field :rows, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItTfrRevaluationComputeDeclarationsResponseRowsItem] }, optional: false, nullable: false

        field :totals, -> { Nordlet::Declarations::Types::ItTfrRevaluationComputeDeclarationsResponseTotals }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

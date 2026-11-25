# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrRevaluationComputeDeclarationsResponseTotals < Internal::Types::Model
        field :revaluation, -> { String }, optional: false, nullable: false

        field :substitute_tax, -> { String }, optional: false, nullable: false, api_name: "substituteTax"

        field :acconto_next_year, -> { String }, optional: false, nullable: false, api_name: "accontoNextYear"
      end
    end
  end
end

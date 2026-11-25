# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrRevaluationComputeDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :foi_previous_december, -> { String }, optional: false, nullable: false, api_name: "foiPreviousDecember"

        field :foi_december, -> { String }, optional: false, nullable: false, api_name: "foiDecember"

        field :funds, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItTfrRevaluationComputeDeclarationsRequestFundsItem] }, optional: false, nullable: false
      end
    end
  end
end

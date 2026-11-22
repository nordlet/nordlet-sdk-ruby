# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbReturnFactsSetDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :facts, -> { Nordlet::Declarations::Types::GbReturnFactsSetDeclarationsResponseFacts }, optional: false, nullable: false
      end
    end
  end
end

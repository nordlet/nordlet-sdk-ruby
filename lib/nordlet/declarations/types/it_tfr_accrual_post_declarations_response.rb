# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrAccrualPostDeclarationsResponse < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :year, -> { Integer }, optional: false, nullable: false

        field :month, -> { Integer }, optional: false, nullable: false

        field :date, -> { String }, optional: false, nullable: false

        field :rows, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsResponseRowsItem] }, optional: false, nullable: false

        field :totals, -> { Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsResponseTotals }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

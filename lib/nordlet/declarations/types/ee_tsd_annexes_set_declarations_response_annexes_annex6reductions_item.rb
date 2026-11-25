# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6ReductionsItem < Internal::Types::Model
        field :month, -> { Integer }, optional: false, nullable: false

        field :year, -> { Integer }, optional: false, nullable: false

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

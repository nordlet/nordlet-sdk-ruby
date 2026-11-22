# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class Us1099NecListDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :threshold, -> { String }, optional: false, nullable: false

        field :forms, -> { Internal::Types::Array[Nordlet::Declarations::Types::Us1099NecListDeclarationsResponseFormsItem] }, optional: false, nullable: false

        field :excluded, -> { Internal::Types::Array[Nordlet::Declarations::Types::Us1099NecListDeclarationsResponseExcludedItem] }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

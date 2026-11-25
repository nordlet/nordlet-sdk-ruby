# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class MtFs7GenerateDeclarationsResponseBoxesItem < Internal::Types::Model
        field :box, -> { String }, optional: false, nullable: false

        field :description, -> { String }, optional: false, nullable: false

        field :value, -> { String }, optional: false, nullable: false
      end
    end
  end
end

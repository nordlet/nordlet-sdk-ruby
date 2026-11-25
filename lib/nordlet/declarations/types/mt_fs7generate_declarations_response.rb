# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class MtFs7GenerateDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :boxes, -> { Internal::Types::Array[Nordlet::Declarations::Types::MtFs7GenerateDeclarationsResponseBoxesItem] }, optional: false, nullable: false

        field :left_to_payer, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "leftToPayer"

        field :file_name, -> { String }, optional: false, nullable: false, api_name: "fileName"

        field :pdf, -> { String }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end

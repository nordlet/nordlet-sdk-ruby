# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP45GetDeclarationsResponseEmployer < Internal::Types::Model
        field :office_number, -> { String }, optional: false, nullable: false, api_name: "officeNumber"

        field :reference, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :address, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :postcode, -> { String }, optional: false, nullable: true
      end
    end
  end
end

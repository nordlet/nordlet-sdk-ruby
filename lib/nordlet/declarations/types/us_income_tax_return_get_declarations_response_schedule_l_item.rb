# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsIncomeTaxReturnGetDeclarationsResponseScheduleLItem < Internal::Types::Model
        field :line, -> { String }, optional: false, nullable: false

        field :label, -> { String }, optional: false, nullable: false

        field :beginning, -> { String }, optional: false, nullable: false

        field :end_, -> { String }, optional: false, nullable: false, api_name: "end"
      end
    end
  end
end

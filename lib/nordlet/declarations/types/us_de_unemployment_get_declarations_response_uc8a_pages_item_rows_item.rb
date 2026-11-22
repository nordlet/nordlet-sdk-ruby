# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeUnemploymentGetDeclarationsResponseUc8APagesItemRowsItem < Internal::Types::Model
        field :line, -> { Integer }, optional: false, nullable: false

        field :social_security_number, -> { String }, optional: false, nullable: true, api_name: "socialSecurityNumber"

        field :first_initial, -> { String }, optional: false, nullable: false, api_name: "firstInitial"

        field :middle_initial, -> { String }, optional: false, nullable: true, api_name: "middleInitial"

        field :last_name, -> { String }, optional: false, nullable: false, api_name: "lastName"

        field :gross_covered_wages, -> { String }, optional: false, nullable: false, api_name: "grossCoveredWages"
      end
    end
  end
end

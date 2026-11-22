# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsFlsaRecordsListDeclarationsResponseEmployeesItemAddress < Internal::Types::Model
        field :street, -> { String }, optional: false, nullable: true

        field :city, -> { String }, optional: false, nullable: true

        field :subdivision, -> { String }, optional: false, nullable: true

        field :postal_code, -> { String }, optional: false, nullable: true, api_name: "postalCode"
      end
    end
  end
end

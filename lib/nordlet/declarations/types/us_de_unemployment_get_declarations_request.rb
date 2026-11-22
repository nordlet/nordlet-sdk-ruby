# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeUnemploymentGetDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :quarter, -> { Integer }, optional: false, nullable: false

        field :approved_credit, -> { String }, optional: true, nullable: false, api_name: "approvedCredit"

        field :interest, -> { String }, optional: true, nullable: false

        field :penalty, -> { String }, optional: true, nullable: false
      end
    end
  end
end

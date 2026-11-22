# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweekStart < Internal::Types::Model
        field :day, -> { String }, optional: false, nullable: false

        field :time, -> { String }, optional: false, nullable: true
      end
    end
  end
end

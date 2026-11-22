# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay < Internal::Types::Model
        field :salary_type, -> { String }, optional: false, nullable: false, api_name: "salaryType"

        field :rate, -> { String }, optional: false, nullable: false
      end
    end
  end
end

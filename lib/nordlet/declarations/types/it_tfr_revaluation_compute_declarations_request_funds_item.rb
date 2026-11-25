# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrRevaluationComputeDeclarationsRequestFundsItem < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

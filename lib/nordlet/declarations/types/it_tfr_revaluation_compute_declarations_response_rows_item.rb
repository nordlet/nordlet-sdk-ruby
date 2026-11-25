# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrRevaluationComputeDeclarationsResponseRowsItem < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :name, -> { String }, optional: false, nullable: false

        field :fund, -> { String }, optional: false, nullable: false

        field :revaluation, -> { String }, optional: false, nullable: false

        field :substitute_tax, -> { String }, optional: false, nullable: false, api_name: "substituteTax"

        field :fund_after, -> { String }, optional: false, nullable: false, api_name: "fundAfter"
      end
    end
  end
end

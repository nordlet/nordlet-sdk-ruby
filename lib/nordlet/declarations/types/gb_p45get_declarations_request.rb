# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP45GetDeclarationsRequest < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"
      end
    end
  end
end

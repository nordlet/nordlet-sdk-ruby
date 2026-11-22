# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsRequest < Internal::Types::Model
        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :employee_id, -> { String }, optional: true, nullable: false, api_name: "employeeId"
      end
    end
  end
end

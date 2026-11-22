# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsCreateDeclarationsRequest < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :item, -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItem }, optional: false, nullable: false
      end
    end
  end
end

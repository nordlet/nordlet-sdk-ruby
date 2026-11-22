# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :section, -> { String }, optional: false, nullable: false

        field :class1a, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "class1A"

        field :cash_equivalent, -> { String }, optional: false, nullable: false, api_name: "cashEquivalent"

        field :item, -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItem }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrAccrualPostDeclarationsResponseRowsItem < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :name, -> { String }, optional: false, nullable: false

        field :destination, -> { Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsResponseRowsItemDestination }, optional: false, nullable: false

        field :base, -> { String }, optional: false, nullable: false

        field :quota, -> { String }, optional: false, nullable: false

        field :contribution_base, -> { String }, optional: false, nullable: false, api_name: "contributionBase"

        field :contribution, -> { String }, optional: false, nullable: false

        field :accrual, -> { String }, optional: false, nullable: false

        field :left_out, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsResponseRowsItemLeftOutItem] }, optional: false, nullable: false, api_name: "leftOut"
      end
    end
  end
end

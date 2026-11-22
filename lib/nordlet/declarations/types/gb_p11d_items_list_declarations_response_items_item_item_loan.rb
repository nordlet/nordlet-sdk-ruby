# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItemLoan < Internal::Types::Model
        field :joint_borrowers, -> { Integer }, optional: false, nullable: false, api_name: "jointBorrowers"

        field :outstanding_start, -> { String }, optional: false, nullable: false, api_name: "outstandingStart"

        field :outstanding_end, -> { String }, optional: false, nullable: false, api_name: "outstandingEnd"

        field :maximum_outstanding, -> { String }, optional: false, nullable: false, api_name: "maximumOutstanding"

        field :interest_paid, -> { String }, optional: false, nullable: false, api_name: "interestPaid"

        field :made_on, -> { String }, optional: true, nullable: false, api_name: "madeOn"

        field :discharged_on, -> { String }, optional: true, nullable: false, api_name: "dischargedOn"

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

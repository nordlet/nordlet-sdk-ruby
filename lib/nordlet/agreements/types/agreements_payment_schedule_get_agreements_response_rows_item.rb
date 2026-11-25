# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsPaymentScheduleGetAgreementsResponseRowsItem < Internal::Types::Model
        field :due_date, -> { String }, optional: false, nullable: false, api_name: "dueDate"

        field :principal, -> { String }, optional: false, nullable: false

        field :interest, -> { String }, optional: false, nullable: false

        field :total, -> { String }, optional: false, nullable: false

        field :principal_outstanding, -> { String }, optional: false, nullable: true, api_name: "principalOutstanding"
      end
    end
  end
end

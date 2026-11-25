# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsPaymentScheduleSetAgreementsRequestRowsItem < Internal::Types::Model
        field :due_date, -> { String }, optional: false, nullable: false, api_name: "dueDate"

        field :principal, -> { String }, optional: false, nullable: false

        field :interest, -> { String }, optional: false, nullable: false
      end
    end
  end
end

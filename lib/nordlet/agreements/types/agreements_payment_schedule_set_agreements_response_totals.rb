# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsPaymentScheduleSetAgreementsResponseTotals < Internal::Types::Model
        field :principal, -> { String }, optional: false, nullable: false

        field :interest, -> { String }, optional: false, nullable: false

        field :total, -> { String }, optional: false, nullable: false
      end
    end
  end
end

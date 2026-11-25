# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsPaymentScheduleSetAgreementsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :rows, -> { Internal::Types::Array[Nordlet::Agreements::Types::AgreementsPaymentScheduleSetAgreementsRequestRowsItem] }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsPaymentScheduleSetAgreementsResponse < Internal::Types::Model
        field :agreement_id, -> { String }, optional: false, nullable: false, api_name: "agreementId"

        field :currency, -> { String }, optional: false, nullable: false

        field :value, -> { String }, optional: false, nullable: true

        field :rows, -> { Internal::Types::Array[Nordlet::Agreements::Types::AgreementsPaymentScheduleSetAgreementsResponseRowsItem] }, optional: false, nullable: false

        field :totals, -> { Nordlet::Agreements::Types::AgreementsPaymentScheduleSetAgreementsResponseTotals }, optional: false, nullable: false
      end
    end
  end
end

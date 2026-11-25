# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsPaymentScheduleGetAgreementsResponse < Internal::Types::Model
        field :agreement_id, -> { String }, optional: false, nullable: false, api_name: "agreementId"

        field :currency, -> { String }, optional: false, nullable: false

        field :value, -> { String }, optional: false, nullable: true

        field :rows, -> { Internal::Types::Array[Nordlet::Agreements::Types::AgreementsPaymentScheduleGetAgreementsResponseRowsItem] }, optional: false, nullable: false

        field :totals, -> { Nordlet::Agreements::Types::AgreementsPaymentScheduleGetAgreementsResponseTotals }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsExpectedInvoicesAgreementsResponse < Internal::Types::Model
        field :agreement_id, -> { String }, optional: false, nullable: false, api_name: "agreementId"

        field :number, -> { String }, optional: false, nullable: false

        field :currency, -> { String }, optional: false, nullable: false

        field :periods, -> { Internal::Types::Array[Nordlet::Agreements::Types::AgreementsExpectedInvoicesAgreementsResponsePeriodsItem] }, optional: false, nullable: false
      end
    end
  end
end

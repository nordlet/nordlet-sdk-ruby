# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsExpectedInvoicesAgreementsResponsePeriodsItem < Internal::Types::Model
        field :period_start, -> { String }, optional: false, nullable: false, api_name: "periodStart"

        field :period_end, -> { String }, optional: false, nullable: false, api_name: "periodEnd"

        field :expected_net, -> { String }, optional: false, nullable: true, api_name: "expectedNet"

        field :missing, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :purchase_invoices, -> { Internal::Types::Array[Nordlet::Agreements::Types::AgreementsExpectedInvoicesAgreementsResponsePeriodsItemPurchaseInvoicesItem] }, optional: false, nullable: false, api_name: "purchaseInvoices"
      end
    end
  end
end

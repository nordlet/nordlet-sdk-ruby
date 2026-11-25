# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsExpectedInvoicesAgreementsResponsePeriodsItemPurchaseInvoicesItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :document_number, -> { String }, optional: false, nullable: false, api_name: "documentNumber"

        field :document_date, -> { String }, optional: false, nullable: false, api_name: "documentDate"

        field :status, -> { Nordlet::Agreements::Types::AgreementsExpectedInvoicesAgreementsResponsePeriodsItemPurchaseInvoicesItemStatus }, optional: false, nullable: false

        field :type, -> { Nordlet::Agreements::Types::AgreementsExpectedInvoicesAgreementsResponsePeriodsItemPurchaseInvoicesItemType }, optional: false, nullable: false

        field :net_total, -> { String }, optional: false, nullable: false, api_name: "netTotal"

        field :currency, -> { String }, optional: false, nullable: false
      end
    end
  end
end

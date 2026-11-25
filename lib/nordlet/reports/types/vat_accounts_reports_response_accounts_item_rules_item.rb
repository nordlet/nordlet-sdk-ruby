# frozen_string_literal: true

module Nordlet
  module Reports
    module Types
      module VatAccountsReportsResponseAccountsItemRulesItem
        extend Nordlet::Internal::Types::Enum

        SALES_VAT_PAYABLE = "sales.vatPayable"
        SALES_OSS_VAT_PAYABLE = "sales.ossVatPayable"
        PURCHASES_VAT_RECEIVABLE = "purchases.vatReceivable"
      end
    end
  end
end

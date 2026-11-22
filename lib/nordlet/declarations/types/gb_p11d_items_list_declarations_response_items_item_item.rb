# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItem < Internal::Types::Model
        extend Nordlet::Internal::Types::Union

        discriminant :type

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemAssetTransferred }, key: "ASSET_TRANSFERRED"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemPayment }, key: "PAYMENT"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemTaxOnNotionalPayments }, key: "TAX_ON_NOTIONAL_PAYMENTS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemVouchersOrCreditCards }, key: "VOUCHERS_OR_CREDIT_CARDS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemLivingAccommodation }, key: "LIVING_ACCOMMODATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemMileageAllowance }, key: "MILEAGE_ALLOWANCE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemCar }, key: "CAR"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemVans }, key: "VANS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemLoan }, key: "LOAN"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemMedical }, key: "MEDICAL"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemRelocation }, key: "RELOCATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemServices }, key: "SERVICES"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemAssetAvailable }, key: "ASSET_AVAILABLE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemOtherClass1A }, key: "OTHER_CLASS1A"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemOtherNonClass1A }, key: "OTHER_NON_CLASS1A"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemTaxPaidNotDeducted }, key: "TAX_PAID_NOT_DEDUCTED"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemExpensesTravelAndSubsistence }, key: "EXPENSES_TRAVEL_AND_SUBSISTENCE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemExpensesEntertainment }, key: "EXPENSES_ENTERTAINMENT"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemExpensesHomeTelephone }, key: "EXPENSES_HOME_TELEPHONE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemExpensesNonQualifyingRelocation }, key: "EXPENSES_NON_QUALIFYING_RELOCATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemExpensesOther }, key: "EXPENSES_OTHER"
      end
    end
  end
end

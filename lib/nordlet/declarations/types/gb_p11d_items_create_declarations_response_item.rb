# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsCreateDeclarationsResponseItem < Internal::Types::Model
        extend Nordlet::Internal::Types::Union

        discriminant :type

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemAssetTransferred }, key: "ASSET_TRANSFERRED"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemPayment }, key: "PAYMENT"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemTaxOnNotionalPayments }, key: "TAX_ON_NOTIONAL_PAYMENTS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemVouchersOrCreditCards }, key: "VOUCHERS_OR_CREDIT_CARDS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemLivingAccommodation }, key: "LIVING_ACCOMMODATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemMileageAllowance }, key: "MILEAGE_ALLOWANCE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemCar }, key: "CAR"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemVans }, key: "VANS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemLoan }, key: "LOAN"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemMedical }, key: "MEDICAL"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemRelocation }, key: "RELOCATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemServices }, key: "SERVICES"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemAssetAvailable }, key: "ASSET_AVAILABLE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemOtherClass1A }, key: "OTHER_CLASS1A"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemOtherNonClass1A }, key: "OTHER_NON_CLASS1A"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemTaxPaidNotDeducted }, key: "TAX_PAID_NOT_DEDUCTED"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemExpensesTravelAndSubsistence }, key: "EXPENSES_TRAVEL_AND_SUBSISTENCE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemExpensesEntertainment }, key: "EXPENSES_ENTERTAINMENT"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemExpensesHomeTelephone }, key: "EXPENSES_HOME_TELEPHONE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemExpensesNonQualifyingRelocation }, key: "EXPENSES_NON_QUALIFYING_RELOCATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponseItemExpensesOther }, key: "EXPENSES_OTHER"
      end
    end
  end
end

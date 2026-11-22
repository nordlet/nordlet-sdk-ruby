# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsCreateDeclarationsRequestItem < Internal::Types::Model
        extend Nordlet::Internal::Types::Union

        discriminant :type

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemAssetTransferred }, key: "ASSET_TRANSFERRED"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemPayment }, key: "PAYMENT"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemTaxOnNotionalPayments }, key: "TAX_ON_NOTIONAL_PAYMENTS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemVouchersOrCreditCards }, key: "VOUCHERS_OR_CREDIT_CARDS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemLivingAccommodation }, key: "LIVING_ACCOMMODATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemMileageAllowance }, key: "MILEAGE_ALLOWANCE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemCar }, key: "CAR"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemVans }, key: "VANS"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemLoan }, key: "LOAN"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemMedical }, key: "MEDICAL"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemRelocation }, key: "RELOCATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemServices }, key: "SERVICES"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemAssetAvailable }, key: "ASSET_AVAILABLE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemOtherClass1A }, key: "OTHER_CLASS1A"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemOtherNonClass1A }, key: "OTHER_NON_CLASS1A"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemTaxPaidNotDeducted }, key: "TAX_PAID_NOT_DEDUCTED"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemExpensesTravelAndSubsistence }, key: "EXPENSES_TRAVEL_AND_SUBSISTENCE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemExpensesEntertainment }, key: "EXPENSES_ENTERTAINMENT"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemExpensesHomeTelephone }, key: "EXPENSES_HOME_TELEPHONE"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemExpensesNonQualifyingRelocation }, key: "EXPENSES_NON_QUALIFYING_RELOCATION"

        member -> { Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequestItemExpensesOther }, key: "EXPENSES_OTHER"
      end
    end
  end
end

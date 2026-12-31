# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseTartasiKotelezettsegAdatlapItemsItem < Internal::Types::Model
        field :decision_number, -> { String }, optional: false, nullable: false, api_name: "decisionNumber"

        field :court_name, -> { String }, optional: false, nullable: true, api_name: "courtName"

        field :beneficiary, -> { String }, optional: false, nullable: false

        field :beneficiary_bank_account, -> { String }, optional: false, nullable: true, api_name: "beneficiaryBankAccount"

        field :monthly_amount, -> { String }, optional: false, nullable: true, api_name: "monthlyAmount"

        field :total_awarded_amount, -> { String }, optional: false, nullable: true, api_name: "totalAwardedAmount"

        field :deducted_to_date, -> { String }, optional: false, nullable: true, api_name: "deductedToDate"

        field :arrears_amount, -> { String }, optional: false, nullable: true, api_name: "arrearsAmount"

        field :start_date, -> { String }, optional: false, nullable: true, api_name: "startDate"

        field :notes, -> { String }, optional: false, nullable: true
      end
    end
  end
end

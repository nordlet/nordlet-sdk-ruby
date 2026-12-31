# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseLetiltasiIgazolasItemsItem < Internal::Types::Model
        field :creditor, -> { String }, optional: false, nullable: false

        field :case_number, -> { String }, optional: false, nullable: true, api_name: "caseNumber"

        field :basis, -> { String }, optional: false, nullable: true

        field :start_date, -> { String }, optional: false, nullable: true, api_name: "startDate"

        field :monthly_amount, -> { String }, optional: false, nullable: true, api_name: "monthlyAmount"

        field :total_awarded_amount, -> { String }, optional: false, nullable: true, api_name: "totalAwardedAmount"

        field :deducted_to_date, -> { String }, optional: false, nullable: true, api_name: "deductedToDate"

        field :remaining_amount, -> { String }, optional: false, nullable: true, api_name: "remainingAmount"

        field :beneficiary_bank_account, -> { String }, optional: false, nullable: true, api_name: "beneficiaryBankAccount"
      end
    end
  end
end

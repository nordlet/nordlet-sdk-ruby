# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsRequestGarnishmentsItem < Internal::Types::Model
        field :creditor, -> { String }, optional: false, nullable: false

        field :case_number, -> { String }, optional: true, nullable: false, api_name: "caseNumber"

        field :basis, -> { String }, optional: true, nullable: false

        field :start_date, -> { String }, optional: true, nullable: false, api_name: "startDate"

        field :monthly_amount, -> { String }, optional: true, nullable: false, api_name: "monthlyAmount"

        field :total_awarded_amount, -> { String }, optional: true, nullable: false, api_name: "totalAwardedAmount"

        field :deducted_to_date, -> { String }, optional: true, nullable: false, api_name: "deductedToDate"

        field :remaining_amount, -> { String }, optional: true, nullable: false, api_name: "remainingAmount"

        field :beneficiary_bank_account, -> { String }, optional: true, nullable: false, api_name: "beneficiaryBankAccount"
      end
    end
  end
end

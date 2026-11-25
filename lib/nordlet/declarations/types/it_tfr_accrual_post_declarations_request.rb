# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrAccrualPostDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :month, -> { Integer }, optional: false, nullable: false

        field :include_payment_types, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "includePaymentTypes"

        field :expense_account_code, -> { String }, optional: false, nullable: false, api_name: "expenseAccountCode"

        field :fund_account_code, -> { String }, optional: true, nullable: false, api_name: "fundAccountCode"

        field :payable_account_code, -> { String }, optional: true, nullable: false, api_name: "payableAccountCode"
      end
    end
  end
end

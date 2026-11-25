# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class ItTfrRevaluationPostDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :foi_previous_december, -> { String }, optional: false, nullable: false, api_name: "foiPreviousDecember"

        field :foi_december, -> { String }, optional: false, nullable: false, api_name: "foiDecember"

        field :funds, -> { Internal::Types::Array[Nordlet::Declarations::Types::ItTfrRevaluationPostDeclarationsRequestFundsItem] }, optional: false, nullable: false

        field :expense_account_code, -> { String }, optional: false, nullable: false, api_name: "expenseAccountCode"

        field :fund_account_code, -> { String }, optional: false, nullable: false, api_name: "fundAccountCode"

        field :tax_account_code, -> { String }, optional: false, nullable: false, api_name: "taxAccountCode"
      end
    end
  end
end

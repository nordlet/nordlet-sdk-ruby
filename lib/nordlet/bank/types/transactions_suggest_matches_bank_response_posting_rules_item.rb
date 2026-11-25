# frozen_string_literal: true

module Nordlet
  module Bank
    module Types
      class TransactionsSuggestMatchesBankResponsePostingRulesItem < Internal::Types::Model
        field :rule_id, -> { String }, optional: false, nullable: false, api_name: "ruleId"

        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :partner_id, -> { String }, optional: false, nullable: true, api_name: "partnerId"
      end
    end
  end
end

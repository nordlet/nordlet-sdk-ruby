# frozen_string_literal: true

module Nordlet
  module Bank
    module Types
      class TransactionsSuggestMatchesBankResponse < Internal::Types::Model
        field :suggestions, -> { Internal::Types::Array[Nordlet::Bank::Types::TransactionsSuggestMatchesBankResponseSuggestionsItem] }, optional: false, nullable: false

        field :allocations, -> { Internal::Types::Array[Nordlet::Bank::Types::TransactionsSuggestMatchesBankResponseAllocationsItem] }, optional: false, nullable: true

        field :posting_rules, -> { Internal::Types::Array[Nordlet::Bank::Types::TransactionsSuggestMatchesBankResponsePostingRulesItem] }, optional: false, nullable: false, api_name: "postingRules"
      end
    end
  end
end

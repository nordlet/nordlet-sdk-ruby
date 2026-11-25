# frozen_string_literal: true

module Nordlet
  module Bank
    module Types
      class TransactionsPostBankRequestSaveRule < Internal::Types::Model
        field :counterparty_contains, -> { String }, optional: true, nullable: false, api_name: "counterpartyContains"

        field :description_contains, -> { String }, optional: true, nullable: false, api_name: "descriptionContains"
      end
    end
  end
end

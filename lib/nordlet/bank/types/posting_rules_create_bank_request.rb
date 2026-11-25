# frozen_string_literal: true

module Nordlet
  module Bank
    module Types
      class PostingRulesCreateBankRequest < Internal::Types::Model
        field :counterparty_contains, -> { String }, optional: true, nullable: false, api_name: "counterpartyContains"

        field :description_contains, -> { String }, optional: true, nullable: false, api_name: "descriptionContains"

        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :partner_id, -> { String }, optional: true, nullable: false, api_name: "partnerId"
      end
    end
  end
end

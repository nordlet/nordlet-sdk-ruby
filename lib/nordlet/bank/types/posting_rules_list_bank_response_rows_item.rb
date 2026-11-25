# frozen_string_literal: true

module Nordlet
  module Bank
    module Types
      class PostingRulesListBankResponseRowsItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :counterparty_contains, -> { String }, optional: false, nullable: true, api_name: "counterpartyContains"

        field :description_contains, -> { String }, optional: false, nullable: true, api_name: "descriptionContains"

        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :partner_id, -> { String }, optional: false, nullable: true, api_name: "partnerId"

        field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Reports
    module Types
      class VatAccountsReportsResponseAccountsItem < Internal::Types::Model
        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :rules, -> { Internal::Types::Array[Nordlet::Reports::Types::VatAccountsReportsResponseAccountsItemRulesItem] }, optional: false, nullable: false

        field :side, -> { Nordlet::Reports::Types::VatAccountsReportsResponseAccountsItemSide }, optional: false, nullable: false

        field :posted, -> { String }, optional: false, nullable: false

        field :expected, -> { String }, optional: false, nullable: false

        field :difference, -> { String }, optional: false, nullable: false

        field :settlements, -> { String }, optional: false, nullable: false

        field :by_document_type, -> { Internal::Types::Array[Nordlet::Reports::Types::VatAccountsReportsResponseAccountsItemByDocumentTypeItem] }, optional: false, nullable: false, api_name: "byDocumentType"
      end
    end
  end
end

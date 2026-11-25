# frozen_string_literal: true

module Nordlet
  module Reports
    module Types
      class VatAccountsReportsResponseAccountsItemByDocumentTypeItem < Internal::Types::Model
        field :document_type, -> { String }, optional: false, nullable: false, api_name: "documentType"

        field :debit, -> { String }, optional: false, nullable: false

        field :credit, -> { String }, optional: false, nullable: false

        field :transactions, -> { Integer }, optional: false, nullable: false
      end
    end
  end
end

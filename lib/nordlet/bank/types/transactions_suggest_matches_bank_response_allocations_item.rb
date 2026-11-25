# frozen_string_literal: true

module Nordlet
  module Bank
    module Types
      class TransactionsSuggestMatchesBankResponseAllocationsItem < Internal::Types::Model
        field :document_type, -> { Nordlet::Bank::Types::TransactionsSuggestMatchesBankResponseAllocationsItemDocumentType }, optional: false, nullable: false, api_name: "documentType"

        field :document_id, -> { String }, optional: false, nullable: false, api_name: "documentId"

        field :number, -> { String }, optional: false, nullable: false

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

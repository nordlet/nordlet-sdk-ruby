# frozen_string_literal: true

module Nordlet
  module Cash
    module Types
      class ExpenseReportsCreateCashRequestLinesItem < Internal::Types::Model
        field :description, -> { String }, optional: false, nullable: false

        field :document_number, -> { String }, optional: true, nullable: false, api_name: "documentNumber"

        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :partner_id, -> { String }, optional: true, nullable: false, api_name: "partnerId"

        field :vat_classifier_code, -> { String }, optional: true, nullable: false, api_name: "vatClassifierCode"

        field :net_amount, -> { String }, optional: false, nullable: false, api_name: "netAmount"

        field :vat_amount, -> { String }, optional: true, nullable: false, api_name: "vatAmount"
      end
    end
  end
end

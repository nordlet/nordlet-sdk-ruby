# frozen_string_literal: true

module Nordlet
  module Cash
    module Types
      class ExpenseReportsCreateCashResponseLinesItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :description, -> { String }, optional: false, nullable: false

        field :document_number, -> { String }, optional: false, nullable: true, api_name: "documentNumber"

        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :partner_id, -> { String }, optional: false, nullable: true, api_name: "partnerId"

        field :vat_classifier_code, -> { String }, optional: false, nullable: true, api_name: "vatClassifierCode"

        field :net_amount, -> { String }, optional: false, nullable: false, api_name: "netAmount"

        field :vat_amount, -> { String }, optional: false, nullable: false, api_name: "vatAmount"

        field :deductible_vat, -> { String }, optional: false, nullable: true, api_name: "deductibleVat"
      end
    end
  end
end

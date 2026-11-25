# frozen_string_literal: true

module Nordlet
  module Reports
    module Types
      class VatAccountsReportsResponseDocuments < Internal::Types::Model
        field :output_vat, -> { String }, optional: false, nullable: false, api_name: "outputVat"

        field :oss_vat, -> { String }, optional: false, nullable: false, api_name: "ossVat"

        field :self_assessed_vat, -> { String }, optional: false, nullable: false, api_name: "selfAssessedVat"

        field :deductible_vat, -> { String }, optional: false, nullable: false, api_name: "deductibleVat"
      end
    end
  end
end

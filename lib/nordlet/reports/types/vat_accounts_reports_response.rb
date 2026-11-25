# frozen_string_literal: true

module Nordlet
  module Reports
    module Types
      class VatAccountsReportsResponse < Internal::Types::Model
        field :from_date, -> { String }, optional: false, nullable: false, api_name: "fromDate"

        field :to_date, -> { String }, optional: false, nullable: false, api_name: "toDate"

        field :accounts, -> { Internal::Types::Array[Nordlet::Reports::Types::VatAccountsReportsResponseAccountsItem] }, optional: false, nullable: false

        field :documents, -> { Nordlet::Reports::Types::VatAccountsReportsResponseDocuments }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

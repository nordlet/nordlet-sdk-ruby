# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP45GetDeclarationsResponseLastEntries < Internal::Types::Model
        field :week_number, -> { Integer }, optional: false, nullable: true, api_name: "weekNumber"

        field :month_number, -> { Integer }, optional: false, nullable: true, api_name: "monthNumber"

        field :total_pay_to_date, -> { String }, optional: false, nullable: false, api_name: "totalPayToDate"

        field :total_tax_to_date, -> { String }, optional: false, nullable: false, api_name: "totalTaxToDate"
      end
    end
  end
end

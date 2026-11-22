# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeUnemploymentGetDeclarationsResponseUc8 < Internal::Types::Model
        field :reporting_period, -> { String }, optional: false, nullable: false, api_name: "reportingPeriod"

        field :account_no, -> { String }, optional: false, nullable: true, api_name: "accountNo"

        field :federal_id_number, -> { String }, optional: false, nullable: true, api_name: "federalIdNumber"

        field :tax_rate, -> { String }, optional: false, nullable: true, api_name: "taxRate"

        field :line1, -> { Internal::Types::Array[Integer] }, optional: false, nullable: false

        field :line2, -> { String }, optional: false, nullable: false

        field :line3, -> { String }, optional: false, nullable: false

        field :line4, -> { String }, optional: false, nullable: false

        field :line5, -> { String }, optional: false, nullable: false

        field :line6, -> { String }, optional: false, nullable: true

        field :line7, -> { String }, optional: false, nullable: false

        field :line8, -> { String }, optional: false, nullable: true

        field :line9, -> { String }, optional: false, nullable: true

        field :line10, -> { String }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class IeRtdGenerateDeclarationsResponse < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :period_start, -> { String }, optional: false, nullable: false, api_name: "periodStart"

        field :period_end, -> { String }, optional: false, nullable: false, api_name: "periodEnd"

        field :tax_reg_number, -> { String }, optional: false, nullable: false, api_name: "taxRegNumber"

        field :rows, -> { Internal::Types::Array[Nordlet::Declarations::Types::IeRtdGenerateDeclarationsResponseRowsItem] }, optional: false, nullable: false

        field :totals, -> { Nordlet::Declarations::Types::IeRtdGenerateDeclarationsResponseTotals }, optional: false, nullable: false

        field :counts, -> { Nordlet::Declarations::Types::IeRtdGenerateDeclarationsResponseCounts }, optional: false, nullable: false

        field :file_name, -> { String }, optional: false, nullable: false, api_name: "fileName"

        field :xml, -> { String }, optional: false, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :notes, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class VatProrataAdjustmentPostDeclarationsResponse < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :date, -> { String }, optional: false, nullable: false

        field :fiscal_year, -> { Integer }, optional: false, nullable: false, api_name: "fiscalYear"

        field :definitive_percent, -> { String }, optional: false, nullable: false, api_name: "definitivePercent"

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

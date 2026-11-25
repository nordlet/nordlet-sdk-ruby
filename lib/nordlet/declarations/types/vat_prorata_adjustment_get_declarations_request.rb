# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class VatProrataAdjustmentGetDeclarationsRequest < Internal::Types::Model
        field :fiscal_year, -> { Integer }, optional: false, nullable: false, api_name: "fiscalYear"

        field :definitive_percent, -> { String }, optional: true, nullable: false, api_name: "definitivePercent"
      end
    end
  end
end

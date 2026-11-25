# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class VatProrataAdjustmentPostDeclarationsRequest < Internal::Types::Model
        field :fiscal_year, -> { Integer }, optional: false, nullable: false, api_name: "fiscalYear"

        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :definitive_percent, -> { String }, optional: true, nullable: false, api_name: "definitivePercent"
      end
    end
  end
end

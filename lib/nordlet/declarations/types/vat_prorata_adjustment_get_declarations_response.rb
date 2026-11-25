# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class VatProrataAdjustmentGetDeclarationsResponse < Internal::Types::Model
        field :fiscal_year, -> { Integer }, optional: false, nullable: false, api_name: "fiscalYear"

        field :provisional_percent, -> { String }, optional: false, nullable: true, api_name: "provisionalPercent"

        field :computed_percent, -> { String }, optional: false, nullable: true, api_name: "computedPercent"

        field :definitive_percent, -> { String }, optional: false, nullable: true, api_name: "definitivePercent"

        field :turnover_with_deduction, -> { String }, optional: false, nullable: false, api_name: "turnoverWithDeduction"

        field :turnover_without_deduction, -> { String }, optional: false, nullable: false, api_name: "turnoverWithoutDeduction"

        field :capital_goods_sales, -> { String }, optional: false, nullable: false, api_name: "capitalGoodsSales"

        field :pro_rata_vat, -> { String }, optional: false, nullable: false, api_name: "proRataVat"

        field :deducted_vat, -> { String }, optional: false, nullable: false, api_name: "deductedVat"

        field :definitive_deductible_vat, -> { String }, optional: false, nullable: true, api_name: "definitiveDeductibleVat"

        field :adjustment, -> { String }, optional: false, nullable: true

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsResponseInputAnnex4 < Internal::Types::Model
        field :housing, -> { String }, optional: true, nullable: false

        field :insurance_premiums, -> { String }, optional: true, nullable: false, api_name: "insurancePremiums"

        field :car_compensation_above_limit, -> { String }, optional: true, nullable: false, api_name: "carCompensationAboveLimit"

        field :employer_vehicle, -> { String }, optional: true, nullable: false, api_name: "employerVehicle"

        field :other_property, -> { String }, optional: true, nullable: false, api_name: "otherProperty"

        field :loan_market_interest, -> { String }, optional: true, nullable: false, api_name: "loanMarketInterest"

        field :loan_contract_interest, -> { String }, optional: true, nullable: false, api_name: "loanContractInterest"

        field :transfer_market_price, -> { String }, optional: true, nullable: false, api_name: "transferMarketPrice"

        field :transfer_applied_price, -> { String }, optional: true, nullable: false, api_name: "transferAppliedPrice"

        field :stock_option, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseInputAnnex4StockOption }, optional: true, nullable: false, api_name: "stockOption"

        field :purchase_applied_price, -> { String }, optional: true, nullable: false, api_name: "purchaseAppliedPrice"

        field :purchase_market_price, -> { String }, optional: true, nullable: false, api_name: "purchaseMarketPrice"

        field :waived_claims, -> { String }, optional: true, nullable: false, api_name: "waivedClaims"

        field :education, -> { String }, optional: true, nullable: false

        field :health_promotion, -> { String }, optional: true, nullable: false, api_name: "healthPromotion"

        field :other, -> { String }, optional: true, nullable: false

        field :not_taxed_with_income_tax, -> { String }, optional: true, nullable: false, api_name: "notTaxedWithIncomeTax"

        field :not_taxed_with_social_tax, -> { String }, optional: true, nullable: false, api_name: "notTaxedWithSocialTax"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesGetDeclarationsResponseInputAnnex6 < Internal::Types::Model
        field :related_parties, -> { Internal::Types::Array[Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponseInputAnnex6RelatedPartiesItem] }, optional: true, nullable: false, api_name: "relatedParties"

        field :fines, -> { String }, optional: true, nullable: false

        field :tax_interest, -> { String }, optional: true, nullable: false, api_name: "taxInterest"

        field :confiscated_property, -> { String }, optional: true, nullable: false, api_name: "confiscatedProperty"

        field :environmental_charges, -> { String }, optional: true, nullable: false, api_name: "environmentalCharges"

        field :bribes, -> { String }, optional: true, nullable: false

        field :membership_fees, -> { String }, optional: true, nullable: false, api_name: "membershipFees"

        field :undocumented_payments, -> { String }, optional: true, nullable: false, api_name: "undocumentedPayments"

        field :non_business_expenses, -> { String }, optional: true, nullable: false, api_name: "nonBusinessExpenses"

        field :low_tax_securities, -> { String }, optional: true, nullable: false, api_name: "lowTaxSecurities"

        field :low_tax_holdings, -> { String }, optional: true, nullable: false, api_name: "lowTaxHoldings"

        field :low_tax_penalties, -> { String }, optional: true, nullable: false, api_name: "lowTaxPenalties"

        field :low_tax_loans, -> { String }, optional: true, nullable: false, api_name: "lowTaxLoans"

        field :credit_institution_losses, -> { String }, optional: true, nullable: false, api_name: "creditInstitutionLosses"

        field :reductions, -> { Internal::Types::Array[Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponseInputAnnex6ReductionsItem] }, optional: true, nullable: false
      end
    end
  end
end

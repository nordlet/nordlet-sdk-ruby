# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseJarulekIgazolas < Internal::Types::Model
        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :periods, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseJarulekIgazolasPeriodsItem] }, optional: false, nullable: false

        field :total_contribution_base, -> { String }, optional: false, nullable: false, api_name: "totalContributionBase"

        field :total_contribution_withheld, -> { String }, optional: false, nullable: false, api_name: "totalContributionWithheld"

        field :total_family_contribution_relief, -> { String }, optional: false, nullable: false, api_name: "totalFamilyContributionRelief"

        field :total_contribution_payable, -> { String }, optional: false, nullable: false, api_name: "totalContributionPayable"
      end
    end
  end
end

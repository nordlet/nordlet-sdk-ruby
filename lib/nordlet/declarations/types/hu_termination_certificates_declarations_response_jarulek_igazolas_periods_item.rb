# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseJarulekIgazolasPeriodsItem < Internal::Types::Model
        field :from, -> { String }, optional: false, nullable: false

        field :to, -> { String }, optional: false, nullable: false

        field :contribution_base, -> { String }, optional: false, nullable: false, api_name: "contributionBase"

        field :contribution_withheld, -> { String }, optional: false, nullable: false, api_name: "contributionWithheld"

        field :family_contribution_relief, -> { String }, optional: false, nullable: false, api_name: "familyContributionRelief"

        field :contribution_payable, -> { String }, optional: false, nullable: false, api_name: "contributionPayable"
      end
    end
  end
end

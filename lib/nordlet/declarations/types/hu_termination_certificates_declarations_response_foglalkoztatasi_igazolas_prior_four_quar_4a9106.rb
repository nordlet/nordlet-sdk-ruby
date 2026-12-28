# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasPriorFourQuartersItem < Internal::Types::Model
        field :quarter, -> { String }, optional: false, nullable: false

        field :contribution_base, -> { String }, optional: false, nullable: false, api_name: "contributionBase"

        field :insured_months, -> { Integer }, optional: false, nullable: false, api_name: "insuredMonths"
      end
    end
  end
end

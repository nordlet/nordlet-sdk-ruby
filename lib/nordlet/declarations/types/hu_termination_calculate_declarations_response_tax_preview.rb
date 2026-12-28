# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCalculateDeclarationsResponseTaxPreview < Internal::Types::Model
        field :income_tax, -> { String }, optional: false, nullable: false, api_name: "incomeTax"

        field :employee_contributions, -> { String }, optional: false, nullable: false, api_name: "employeeContributions"

        field :employer_contributions, -> { String }, optional: false, nullable: false, api_name: "employerContributions"

        field :net, -> { String }, optional: false, nullable: false

        field :components, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponseTaxPreviewComponentsItem] }, optional: false, nullable: false
      end
    end
  end
end

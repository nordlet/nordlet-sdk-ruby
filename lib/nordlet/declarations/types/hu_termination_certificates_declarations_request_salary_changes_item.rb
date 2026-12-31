# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsRequestSalaryChangesItem < Internal::Types::Model
        field :effective_from, -> { String }, optional: false, nullable: false, api_name: "effectiveFrom"

        field :base_salary, -> { String }, optional: false, nullable: false, api_name: "baseSalary"
      end
    end
  end
end

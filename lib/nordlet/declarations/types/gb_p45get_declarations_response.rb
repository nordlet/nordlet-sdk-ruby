# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP45GetDeclarationsResponse < Internal::Types::Model
        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :completed_on, -> { String }, optional: false, nullable: false, api_name: "completedOn"

        field :employer, -> { Nordlet::Declarations::Types::GbP45GetDeclarationsResponseEmployer }, optional: false, nullable: false

        field :employee, -> { Nordlet::Declarations::Types::GbP45GetDeclarationsResponseEmployee }, optional: false, nullable: false

        field :student_loan_deductions_to_continue, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "studentLoanDeductionsToContinue"

        field :tax_code, -> { String }, optional: false, nullable: false, api_name: "taxCode"

        field :week1month1, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "week1Month1"

        field :last_entries, -> { Nordlet::Declarations::Types::GbP45GetDeclarationsResponseLastEntries }, optional: false, nullable: true, api_name: "lastEntries"

        field :this_employment, -> { Nordlet::Declarations::Types::GbP45GetDeclarationsResponseThisEmployment }, optional: false, nullable: true, api_name: "thisEmployment"

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end

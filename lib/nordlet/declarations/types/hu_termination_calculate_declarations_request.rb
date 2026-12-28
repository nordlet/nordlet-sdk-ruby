# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCalculateDeclarationsRequest < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :termination_type, -> { Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsRequestTerminationType }, optional: true, nullable: false, api_name: "terminationType"

        field :termination_date, -> { String }, optional: false, nullable: false, api_name: "terminationDate"

        field :pay_date, -> { String }, optional: false, nullable: false, api_name: "payDate"

        field :notice_date, -> { String }, optional: true, nullable: false, api_name: "noticeDate"

        field :release_from, -> { String }, optional: true, nullable: false, api_name: "releaseFrom"

        field :salary_changes, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsRequestSalaryChangesItem] }, optional: true, nullable: false, api_name: "salaryChanges"

        field :children_under16, -> { Integer }, optional: true, nullable: false, api_name: "childrenUnder16"

        field :disabled_children, -> { Integer }, optional: true, nullable: false, api_name: "disabledChildren"

        field :severance_months, -> { Integer }, optional: true, nullable: false, api_name: "severanceMonths"

        field :include_worked_period, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "includeWorkedPeriod"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class TerminationsCalculatePayrollResponse < Internal::Types::Model
        field :country_code, -> { String }, optional: false, nullable: false, api_name: "countryCode"

        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :termination_date, -> { String }, optional: false, nullable: false, api_name: "terminationDate"

        field :monthly_base_salary, -> { String }, optional: false, nullable: false, api_name: "monthlyBaseSalary"

        field :unused_leave_days, -> { String }, optional: false, nullable: false, api_name: "unusedLeaveDays"

        field :unused_leave_payout, -> { String }, optional: false, nullable: false, api_name: "unusedLeavePayout"

        field :severance_amount, -> { String }, optional: false, nullable: false, api_name: "severanceAmount"

        field :total_termination_gross, -> { String }, optional: false, nullable: false, api_name: "totalTerminationGross"

        field :country_breakdown, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false, api_name: "countryBreakdown"

        field :exit_filing, -> { Nordlet::Payroll::Types::TerminationsCalculatePayrollResponseExitFiling }, optional: false, nullable: false, api_name: "exitFiling"

        field :exit_filing_payload, -> { Nordlet::Payroll::Types::TerminationsCalculatePayrollResponseExitFilingPayload }, optional: false, nullable: false, api_name: "exitFilingPayload"
      end
    end
  end
end

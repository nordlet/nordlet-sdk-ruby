# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class RunsPayslipPdfPayrollResponsePagesItem < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :employee_name, -> { String }, optional: false, nullable: false, api_name: "employeeName"

        field :period_breakdowns, -> { Internal::Types::Array[Nordlet::Payroll::Types::RunsPayslipPdfPayrollResponsePagesItemPeriodBreakdownsItem] }, optional: false, nullable: false, api_name: "periodBreakdowns"
      end
    end
  end
end

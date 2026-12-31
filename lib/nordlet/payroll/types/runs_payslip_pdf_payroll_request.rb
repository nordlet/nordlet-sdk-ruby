# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class RunsPayslipPdfPayrollRequest < Internal::Types::Model
        field :run_id, -> { String }, optional: false, nullable: false, api_name: "runId"

        field :employee_id, -> { String }, optional: true, nullable: false, api_name: "employeeId"

        field :locale, -> { Nordlet::Payroll::Types::RunsPayslipPdfPayrollRequestLocale }, optional: true, nullable: false
      end
    end
  end
end

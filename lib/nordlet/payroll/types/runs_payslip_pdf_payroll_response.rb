# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class RunsPayslipPdfPayrollResponse < Internal::Types::Model
        field :file_name, -> { String }, optional: false, nullable: false, api_name: "fileName"

        field :content_type, -> { Nordlet::Payroll::Types::RunsPayslipPdfPayrollResponseContentType }, optional: false, nullable: false, api_name: "contentType"

        field :data, -> { String }, optional: false, nullable: false

        field :status, -> { Nordlet::Payroll::Types::RunsPayslipPdfPayrollResponseStatus }, optional: false, nullable: false

        field :employee_count, -> { Integer }, optional: false, nullable: false, api_name: "employeeCount"

        field :pages, -> { Internal::Types::Array[Nordlet::Payroll::Types::RunsPayslipPdfPayrollResponsePagesItem] }, optional: false, nullable: false
      end
    end
  end
end

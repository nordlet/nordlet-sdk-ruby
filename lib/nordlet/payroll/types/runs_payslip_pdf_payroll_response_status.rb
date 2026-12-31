# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      module RunsPayslipPdfPayrollResponseStatus
        extend Nordlet::Internal::Types::Enum

        DRAFT = "draft"
        APPROVED = "approved"
        REVERSED = "reversed"
        CANCELLED = "cancelled"
      end
    end
  end
end

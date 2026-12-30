# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class TerminationsCalculatePayrollResponseExitFiling < Internal::Types::Model
        field :country, -> { String }, optional: false, nullable: false

        field :filing_name, -> { String }, optional: false, nullable: false, api_name: "filingName"

        field :authority, -> { String }, optional: false, nullable: false

        field :deadline_days, -> { Integer }, optional: false, nullable: false, api_name: "deadlineDays"

        field :deadline_unit, -> { Nordlet::Payroll::Types::TerminationsCalculatePayrollResponseExitFilingDeadlineUnit }, optional: false, nullable: false, api_name: "deadlineUnit"

        field :exit_certificate, -> { String }, optional: false, nullable: false, api_name: "exitCertificate"
      end
    end
  end
end

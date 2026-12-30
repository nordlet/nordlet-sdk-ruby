# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class TerminationsCalculatePayrollResponseExitFilingPayload < Internal::Types::Model
        field :country, -> { String }, optional: false, nullable: false

        field :form_code, -> { String }, optional: false, nullable: false, api_name: "formCode"

        field :format, -> { Nordlet::Payroll::Types::TerminationsCalculatePayrollResponseExitFilingPayloadFormat }, optional: false, nullable: false

        field :file_name, -> { String }, optional: false, nullable: false, api_name: "fileName"

        field :content, -> { String }, optional: false, nullable: false
      end
    end
  end
end

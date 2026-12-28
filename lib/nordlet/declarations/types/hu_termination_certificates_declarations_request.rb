# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsRequest < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :termination_date, -> { String }, optional: true, nullable: false, api_name: "terminationDate"

        field :termination_type, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestTerminationType }, optional: true, nullable: false, api_name: "terminationType"

        field :tax_year, -> { Integer }, optional: true, nullable: false, api_name: "taxYear"

        field :children_under16, -> { Integer }, optional: true, nullable: false, api_name: "childrenUnder16"

        field :disabled_children, -> { Integer }, optional: true, nullable: false, api_name: "disabledChildren"

        field :paternity_leave_days, -> { Integer }, optional: true, nullable: false, api_name: "paternityLeaveDays"

        field :parental_leave_days, -> { Integer }, optional: true, nullable: false, api_name: "parentalLeaveDays"

        field :unpaid_leave_over30days, -> { Integer }, optional: true, nullable: false, api_name: "unpaidLeaveOver30Days"

        field :garnishments, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestGarnishmentsItem] }, optional: true, nullable: false

        field :include_html, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "includeHtml"
      end
    end
  end
end

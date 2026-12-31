# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsRequest < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :termination_date, -> { String }, optional: true, nullable: false, api_name: "terminationDate"

        field :termination_type, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestTerminationType }, optional: true, nullable: false, api_name: "terminationType"

        field :tax_year, -> { Integer }, optional: true, nullable: false, api_name: "taxYear"

        field :salary_changes, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestSalaryChangesItem] }, optional: true, nullable: false, api_name: "salaryChanges"

        field :employer_teaor_code, -> { String }, optional: true, nullable: false, api_name: "employerTeaorCode"

        field :predecessor_employer, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestPredecessorEmployer }, optional: true, nullable: false, api_name: "predecessorEmployer"

        field :employee_details, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestEmployeeDetails }, optional: true, nullable: false, api_name: "employeeDetails"

        field :termination_wage, -> { String }, optional: true, nullable: false, api_name: "terminationWage"

        field :absence_fee, -> { String }, optional: true, nullable: false, api_name: "absenceFee"

        field :other_entitlements, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestOtherEntitlementsItem] }, optional: true, nullable: false, api_name: "otherEntitlements"

        field :severance_amount, -> { String }, optional: true, nullable: false, api_name: "severanceAmount"

        field :children_under16, -> { Integer }, optional: true, nullable: false, api_name: "childrenUnder16"

        field :disabled_children, -> { Integer }, optional: true, nullable: false, api_name: "disabledChildren"

        field :paternity_leave_days, -> { Integer }, optional: true, nullable: false, api_name: "paternityLeaveDays"

        field :prior_employer_paternity_leave_days, -> { Integer }, optional: true, nullable: false, api_name: "priorEmployerPaternityLeaveDays"

        field :parental_leave_days, -> { Integer }, optional: true, nullable: false, api_name: "parentalLeaveDays"

        field :prior_employer_parental_leave_days, -> { Integer }, optional: true, nullable: false, api_name: "priorEmployerParentalLeaveDays"

        field :tb_payer_site, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "tbPayerSite"

        field :tb_payer_benefits, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestTbPayerBenefitsItem] }, optional: true, nullable: false, api_name: "tbPayerBenefits"

        field :unpaid_leave_over30days, -> { Integer }, optional: true, nullable: false, api_name: "unpaidLeaveOver30Days"

        field :unpaid_leave_periods_over30days, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestUnpaidLeavePeriodsOver30DaysItem] }, optional: true, nullable: false, api_name: "unpaidLeavePeriodsOver30Days"

        field :garnishments, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestGarnishmentsItem] }, optional: true, nullable: false

        field :court_maintenance_obligations, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequestCourtMaintenanceObligationsItem] }, optional: true, nullable: false, api_name: "courtMaintenanceObligations"

        field :include_html, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "includeHtml"
      end
    end
  end
end

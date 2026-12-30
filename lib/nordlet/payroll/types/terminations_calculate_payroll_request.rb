# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class TerminationsCalculatePayrollRequest < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :termination_date, -> { String }, optional: false, nullable: false, api_name: "terminationDate"

        field :unused_leave_days, -> { String }, optional: true, nullable: false, api_name: "unusedLeaveDays"

        field :leave_divisor_days, -> { String }, optional: true, nullable: false, api_name: "leaveDivisorDays"

        field :severance_amount, -> { String }, optional: true, nullable: false, api_name: "severanceAmount"

        field :unworked_notice_days, -> { Integer }, optional: true, nullable: false, api_name: "unworkedNoticeDays"

        field :pay_period_days, -> { Integer }, optional: true, nullable: false, api_name: "payPeriodDays"

        field :statutory_redundancy_pay, -> { String }, optional: true, nullable: false, api_name: "statutoryRedundancyPay"

        field :years_of_service, -> { String }, optional: true, nullable: false, api_name: "yearsOfService"

        field :prior_year_holiday_base, -> { String }, optional: true, nullable: false, api_name: "priorYearHolidayBase"

        field :current_year_holiday_base, -> { String }, optional: true, nullable: false, api_name: "currentYearHolidayBase"

        field :ytd_social_security_wages, -> { String }, optional: true, nullable: false, api_name: "ytdSocialSecurityWages"
      end
    end
  end
end

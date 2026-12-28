# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCalculateDeclarationsResponse < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :employee_name, -> { String }, optional: false, nullable: false, api_name: "employeeName"

        field :contract_id, -> { String }, optional: false, nullable: false, api_name: "contractId"

        field :contract_no, -> { String }, optional: false, nullable: false, api_name: "contractNo"

        field :termination_type, -> { Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponseTerminationType }, optional: false, nullable: false, api_name: "terminationType"

        field :release_from, -> { String }, optional: false, nullable: true, api_name: "releaseFrom"

        field :termination_date, -> { String }, optional: false, nullable: false, api_name: "terminationDate"

        field :pay_date, -> { String }, optional: false, nullable: false, api_name: "payDate"

        field :payout_year, -> { Integer }, optional: false, nullable: false, api_name: "payoutYear"

        field :payout_month, -> { Integer }, optional: false, nullable: false, api_name: "payoutMonth"

        field :daily_supplement_average, -> { String }, optional: false, nullable: false, api_name: "dailySupplementAverage"

        field :periods, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponsePeriodsItem] }, optional: false, nullable: false

        field :leave_years, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponseLeaveYearsItem] }, optional: false, nullable: false, api_name: "leaveYears"

        field :total_unused_leave_days, -> { String }, optional: false, nullable: false, api_name: "totalUnusedLeaveDays"

        field :leave_payout_daily_rate, -> { String }, optional: false, nullable: false, api_name: "leavePayoutDailyRate"

        field :leave_payout_amount, -> { String }, optional: false, nullable: false, api_name: "leavePayoutAmount"

        field :severance_months, -> { Integer }, optional: false, nullable: false, api_name: "severanceMonths"

        field :severance_amount, -> { String }, optional: false, nullable: false, api_name: "severanceAmount"

        field :gross, -> { String }, optional: false, nullable: false

        field :additions, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponseAdditionsItem] }, optional: false, nullable: false

        field :total_gross, -> { String }, optional: false, nullable: false, api_name: "totalGross"

        field :tax_preview, -> { Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponseTaxPreview }, optional: false, nullable: false, api_name: "taxPreview"

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end

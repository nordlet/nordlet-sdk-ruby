# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItem < Internal::Types::Model
        field :run_id, -> { String }, optional: false, nullable: false, api_name: "runId"

        field :period_start, -> { String }, optional: false, nullable: false, api_name: "periodStart"

        field :period_end, -> { String }, optional: false, nullable: false, api_name: "periodEnd"

        field :pay_date, -> { String }, optional: false, nullable: false, api_name: "payDate"

        field :basis_of_pay, -> { Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay }, optional: false, nullable: true, api_name: "basisOfPay"

        field :hours_worked, -> { String }, optional: false, nullable: true, api_name: "hoursWorked"

        field :regular_pay, -> { String }, optional: false, nullable: false, api_name: "regularPay"

        field :overtime_pay, -> { String }, optional: false, nullable: false, api_name: "overtimePay"

        field :overtime_hours, -> { String }, optional: false, nullable: false, api_name: "overtimeHours"

        field :straight_time_earnings, -> { String }, optional: false, nullable: true, api_name: "straightTimeEarnings"

        field :overtime_premium, -> { String }, optional: false, nullable: true, api_name: "overtimePremium"

        field :additions, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem] }, optional: false, nullable: false

        field :deductions, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem] }, optional: false, nullable: false

        field :total_wages, -> { String }, optional: false, nullable: false, api_name: "totalWages"
      end
    end
  end
end

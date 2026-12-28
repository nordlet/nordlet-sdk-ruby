# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCalculateDeclarationsResponsePeriodsItem < Internal::Types::Model
        field :kind, -> { Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponsePeriodsItemKind }, optional: false, nullable: false

        field :year, -> { Integer }, optional: false, nullable: false

        field :month, -> { Integer }, optional: false, nullable: false

        field :period_from, -> { String }, optional: false, nullable: false, api_name: "periodFrom"

        field :period_to, -> { String }, optional: false, nullable: false, api_name: "periodTo"

        field :working_days, -> { Integer }, optional: false, nullable: false, api_name: "workingDays"

        field :month_working_days, -> { Integer }, optional: false, nullable: false, api_name: "monthWorkingDays"

        field :base_salary, -> { String }, optional: false, nullable: false, api_name: "baseSalary"

        field :daily_supplement, -> { String }, optional: false, nullable: false, api_name: "dailySupplement"

        field :amount, -> { String }, optional: false, nullable: false

        field :payment_type, -> { String }, optional: false, nullable: false, api_name: "paymentType"
      end
    end
  end
end

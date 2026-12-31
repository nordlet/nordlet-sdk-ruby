# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class RunsPayslipPdfPayrollResponsePagesItemPeriodBreakdownsItemItemsItem < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :payment_type, -> { String }, optional: false, nullable: true, api_name: "paymentType"

        field :period_from, -> { String }, optional: false, nullable: true, api_name: "periodFrom"

        field :period_to, -> { String }, optional: false, nullable: true, api_name: "periodTo"

        field :taxable, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :amount, -> { String }, optional: false, nullable: false
      end
    end
  end
end

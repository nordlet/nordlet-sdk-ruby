# frozen_string_literal: true

module Nordlet
  module Payroll
    module Types
      class RunsPayslipPdfPayrollResponsePagesItemPeriodBreakdownsItem < Internal::Types::Model
        field :period, -> { String }, optional: false, nullable: false

        field :period_from, -> { String }, optional: false, nullable: false, api_name: "periodFrom"

        field :period_to, -> { String }, optional: false, nullable: false, api_name: "periodTo"

        field :gross, -> { String }, optional: false, nullable: false

        field :taxable_gross, -> { String }, optional: false, nullable: false, api_name: "taxableGross"

        field :non_taxable_additions, -> { String }, optional: false, nullable: false, api_name: "nonTaxableAdditions"

        field :income_tax, -> { String }, optional: false, nullable: false, api_name: "incomeTax"

        field :employee_contributions, -> { String }, optional: false, nullable: false, api_name: "employeeContributions"

        field :employer_contributions, -> { String }, optional: false, nullable: false, api_name: "employerContributions"

        field :post_tax_deductions, -> { String }, optional: false, nullable: false, api_name: "postTaxDeductions"

        field :net, -> { String }, optional: false, nullable: false

        field :items, -> { Internal::Types::Array[Nordlet::Payroll::Types::RunsPayslipPdfPayrollResponsePagesItemPeriodBreakdownsItemItemsItem] }, optional: false, nullable: false
      end
    end
  end
end

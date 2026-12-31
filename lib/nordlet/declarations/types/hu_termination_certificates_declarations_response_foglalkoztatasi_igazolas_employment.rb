# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployment < Internal::Types::Model
        field :contract_no, -> { String }, optional: false, nullable: true, api_name: "contractNo"

        field :contract_type, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmploymentContractType }, optional: false, nullable: true, api_name: "contractType"

        field :employment_type_label, -> { String }, optional: false, nullable: false, api_name: "employmentTypeLabel"

        field :employment_code, -> { String }, optional: false, nullable: false, api_name: "employmentCode"

        field :position_title, -> { String }, optional: false, nullable: true, api_name: "positionTitle"

        field :feor, -> { String }, optional: false, nullable: true

        field :weekly_hours, -> { String }, optional: false, nullable: true, api_name: "weeklyHours"

        field :start_date, -> { String }, optional: false, nullable: true, api_name: "startDate"

        field :end_date, -> { String }, optional: false, nullable: false, api_name: "endDate"

        field :calendar_days_duration, -> { Integer }, optional: false, nullable: true, api_name: "calendarDaysDuration"
      end
    end
  end
end

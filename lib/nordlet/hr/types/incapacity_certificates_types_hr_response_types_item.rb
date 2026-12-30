# frozen_string_literal: true

module Nordlet
  module Hr
    module Types
      class IncapacityCertificatesTypesHrResponseTypesItem < Internal::Types::Model
        field :code, -> { String }, optional: false, nullable: false

        field :label, -> { String }, optional: false, nullable: false

        field :employer_pay_rate, -> { String }, optional: false, nullable: false, api_name: "employerPayRate"

        field :reporting_code, -> { String }, optional: false, nullable: true, api_name: "reportingCode"

        field :reduces_insured_months, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "reducesInsuredMonths"
      end
    end
  end
end

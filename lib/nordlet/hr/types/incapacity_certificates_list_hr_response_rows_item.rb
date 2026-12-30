# frozen_string_literal: true

module Nordlet
  module Hr
    module Types
      class IncapacityCertificatesListHrResponseRowsItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :series, -> { String }, optional: false, nullable: true

        field :number, -> { String }, optional: false, nullable: false

        field :from_date, -> { String }, optional: false, nullable: false, api_name: "fromDate"

        field :to_date, -> { String }, optional: false, nullable: false, api_name: "toDate"

        field :type, -> { String }, optional: false, nullable: true

        field :reason, -> { String }, optional: false, nullable: true

        field :notes, -> { String }, optional: false, nullable: true

        field :reference_base_override, -> { String }, optional: false, nullable: true, api_name: "referenceBaseOverride"

        field :subrogation, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :state_benefit_amount, -> { String }, optional: false, nullable: true, api_name: "stateBenefitAmount"

        field :prior_linked_cert_id, -> { String }, optional: false, nullable: true, api_name: "priorLinkedCertId"
      end
    end
  end
end

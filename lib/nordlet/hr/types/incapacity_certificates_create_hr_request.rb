# frozen_string_literal: true

module Nordlet
  module Hr
    module Types
      class IncapacityCertificatesCreateHrRequest < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :series, -> { String }, optional: true, nullable: false

        field :number, -> { String }, optional: false, nullable: false

        field :from_date, -> { String }, optional: false, nullable: false, api_name: "fromDate"

        field :to_date, -> { String }, optional: false, nullable: false, api_name: "toDate"

        field :type, -> { String }, optional: true, nullable: false

        field :reason, -> { String }, optional: true, nullable: false

        field :notes, -> { String }, optional: true, nullable: false

        field :reference_base_override, -> { String }, optional: true, nullable: false, api_name: "referenceBaseOverride"

        field :subrogation, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :state_benefit_amount, -> { String }, optional: true, nullable: false, api_name: "stateBenefitAmount"

        field :prior_linked_cert_id, -> { String }, optional: true, nullable: false, api_name: "priorLinkedCertId"
      end
    end
  end
end

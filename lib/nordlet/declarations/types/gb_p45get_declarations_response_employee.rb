# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP45GetDeclarationsResponseEmployee < Internal::Types::Model
        field :nino, -> { String }, optional: false, nullable: true

        field :surname, -> { String }, optional: false, nullable: false

        field :first_names, -> { String }, optional: false, nullable: false, api_name: "firstNames"

        field :leaving_date, -> { String }, optional: false, nullable: false, api_name: "leavingDate"

        field :payroll_number, -> { String }, optional: false, nullable: true, api_name: "payrollNumber"

        field :gender, -> { Nordlet::Declarations::Types::GbP45GetDeclarationsResponseEmployeeGender }, optional: false, nullable: true

        field :date_of_birth, -> { String }, optional: false, nullable: true, api_name: "dateOfBirth"

        field :address, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :postcode, -> { String }, optional: false, nullable: true
      end
    end
  end
end

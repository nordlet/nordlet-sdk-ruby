# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsFlsaRecordsListDeclarationsResponseEmployeesItem < Internal::Types::Model
        field :employee_id, -> { String }, optional: false, nullable: false, api_name: "employeeId"

        field :code, -> { String }, optional: false, nullable: true

        field :first_name, -> { String }, optional: false, nullable: false, api_name: "firstName"

        field :last_name, -> { String }, optional: false, nullable: false, api_name: "lastName"

        field :address, -> { Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemAddress }, optional: false, nullable: false

        field :birth_date, -> { String }, optional: false, nullable: true, api_name: "birthDate"

        field :sex, -> { Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemSex }, optional: false, nullable: true

        field :occupation, -> { String }, optional: false, nullable: true

        field :workweek_start, -> { Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweekStart }, optional: false, nullable: false, api_name: "workweekStart"

        field :exempt, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :workweeks, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItem] }, optional: false, nullable: false

        field :pay_periods, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItem] }, optional: false, nullable: false, api_name: "payPeriods"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItem < Internal::Types::Model
        field :start, -> { String }, optional: false, nullable: false

        field :end_, -> { String }, optional: false, nullable: false, api_name: "end"

        field :hours, -> { String }, optional: false, nullable: false

        field :overtime_hours, -> { String }, optional: false, nullable: false, api_name: "overtimeHours"

        field :days, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem] }, optional: false, nullable: false

        field :regular_rate, -> { String }, optional: false, nullable: true, api_name: "regularRate"

        field :straight_time_earnings, -> { String }, optional: false, nullable: true, api_name: "straightTimeEarnings"
      end
    end
  end
end

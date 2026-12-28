# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCalculateDeclarationsResponseLeaveYearsItem < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :entitled_days_full_year, -> { Integer }, optional: false, nullable: false, api_name: "entitledDaysFullYear"

        field :calendar_days_employed, -> { Integer }, optional: false, nullable: false, api_name: "calendarDaysEmployed"

        field :calendar_days_in_year, -> { Integer }, optional: false, nullable: false, api_name: "calendarDaysInYear"

        field :pro_rated_entitled_days, -> { Integer }, optional: false, nullable: false, api_name: "proRatedEntitledDays"

        field :used_days, -> { String }, optional: false, nullable: false, api_name: "usedDays"

        field :unused_days, -> { String }, optional: false, nullable: false, api_name: "unusedDays"

        field :source, -> { Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponseLeaveYearsItemSource }, optional: false, nullable: false
      end
    end
  end
end

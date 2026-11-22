# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsIncomeTaxReturnGetDeclarationsResponse < Internal::Types::Model
        field :form, -> { Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsResponseForm }, optional: false, nullable: false

        field :scheme, -> { String }, optional: false, nullable: false

        field :from_date, -> { String }, optional: false, nullable: false, api_name: "fromDate"

        field :to_date, -> { String }, optional: false, nullable: false, api_name: "toDate"

        field :page1, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsResponsePage1Item] }, optional: false, nullable: false

        field :schedule_l, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsResponseScheduleLItem] }, optional: false, nullable: false, api_name: "scheduleL"

        field :other_lines, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsResponseOtherLinesItem] }, optional: false, nullable: false, api_name: "otherLines"

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseSzabadsagElszamolasYearsItem < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :full_year_entitled_days, -> { Integer }, optional: false, nullable: false, api_name: "fullYearEntitledDays"

        field :pro_rated_entitled_days, -> { Integer }, optional: false, nullable: false, api_name: "proRatedEntitledDays"

        field :used_days, -> { String }, optional: false, nullable: false, api_name: "usedDays"

        field :remaining_days, -> { String }, optional: false, nullable: false, api_name: "remainingDays"

        field :source, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseSzabadsagElszamolasYearsItemSource }, optional: false, nullable: false
      end
    end
  end
end

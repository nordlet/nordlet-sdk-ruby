# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseSzabadsagElszamolas < Internal::Types::Model
        field :years, -> { Internal::Types::Array[Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseSzabadsagElszamolasYearsItem] }, optional: false, nullable: false

        field :total_remaining_days, -> { String }, optional: false, nullable: false, api_name: "totalRemainingDays"
      end
    end
  end
end

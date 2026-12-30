# frozen_string_literal: true

module Nordlet
  module Hr
    module Types
      class IncapacityCertificatesTypesHrResponse < Internal::Types::Model
        field :country_code, -> { String }, optional: false, nullable: false, api_name: "countryCode"

        field :types, -> { Internal::Types::Array[Nordlet::Hr::Types::IncapacityCertificatesTypesHrResponseTypesItem] }, optional: false, nullable: false
      end
    end
  end
end

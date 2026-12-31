# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployer < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :tax_number, -> { String }, optional: false, nullable: true, api_name: "taxNumber"

        field :teaor_code, -> { String }, optional: false, nullable: true, api_name: "teaorCode"

        field :address, -> { String }, optional: false, nullable: true

        field :predecessor, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployerPredecessor }, optional: false, nullable: true
      end
    end
  end
end

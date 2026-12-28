# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployer < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :tax_number, -> { String }, optional: false, nullable: true, api_name: "taxNumber"

        field :address, -> { String }, optional: false, nullable: true
      end
    end
  end
end

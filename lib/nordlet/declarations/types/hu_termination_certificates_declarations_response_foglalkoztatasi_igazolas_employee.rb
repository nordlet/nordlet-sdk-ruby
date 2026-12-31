# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolasEmployee < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :birth_name, -> { String }, optional: false, nullable: true, api_name: "birthName"

        field :birth_place, -> { String }, optional: false, nullable: true, api_name: "birthPlace"

        field :birth_date, -> { String }, optional: false, nullable: true, api_name: "birthDate"

        field :mother_name, -> { String }, optional: false, nullable: true, api_name: "motherName"

        field :tax_id, -> { String }, optional: false, nullable: true, api_name: "taxId"

        field :social_security_number, -> { String }, optional: false, nullable: true, api_name: "socialSecurityNumber"

        field :address, -> { String }, optional: false, nullable: true
      end
    end
  end
end

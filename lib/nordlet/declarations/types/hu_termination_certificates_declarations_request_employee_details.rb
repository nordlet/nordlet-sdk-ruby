# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsRequestEmployeeDetails < Internal::Types::Model
        field :birth_name, -> { String }, optional: true, nullable: false, api_name: "birthName"

        field :birth_place, -> { String }, optional: true, nullable: false, api_name: "birthPlace"

        field :mother_name, -> { String }, optional: true, nullable: false, api_name: "motherName"
      end
    end
  end
end

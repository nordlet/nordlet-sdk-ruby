# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesGetDeclarationsResponseInputAnnex6RelatedPartiesItem < Internal::Types::Model
        field :registry_code, -> { String }, optional: false, nullable: false, api_name: "registryCode"

        field :name, -> { String }, optional: false, nullable: false

        field :country, -> { String }, optional: false, nullable: false

        field :amount, -> { String }, optional: false, nullable: false

        field :type_code, -> { Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponseInputAnnex6RelatedPartiesItemTypeCode }, optional: false, nullable: false, api_name: "typeCode"
      end
    end
  end
end

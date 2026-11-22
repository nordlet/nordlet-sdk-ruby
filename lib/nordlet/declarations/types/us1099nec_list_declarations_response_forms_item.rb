# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class Us1099NecListDeclarationsResponseFormsItem < Internal::Types::Model
        field :partner_id, -> { String }, optional: false, nullable: false, api_name: "partnerId"

        field :name, -> { String }, optional: false, nullable: false

        field :name_type, -> { Nordlet::Declarations::Types::Us1099NecListDeclarationsResponseFormsItemNameType }, optional: false, nullable: false, api_name: "nameType"

        field :tin_type, -> { String }, optional: false, nullable: true, api_name: "tinType"

        field :tin, -> { String }, optional: false, nullable: true

        field :tax_classification, -> { String }, optional: false, nullable: true, api_name: "taxClassification"

        field :box1, -> { String }, optional: false, nullable: false
      end
    end
  end
end

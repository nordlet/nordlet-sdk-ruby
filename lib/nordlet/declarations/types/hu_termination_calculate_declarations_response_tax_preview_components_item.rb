# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCalculateDeclarationsResponseTaxPreviewComponentsItem < Internal::Types::Model
        field :code, -> { String }, optional: false, nullable: false

        field :kind, -> { Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponseTaxPreviewComponentsItemKind }, optional: false, nullable: false

        field :base, -> { String }, optional: true, nullable: false

        field :rate, -> { String }, optional: true, nullable: false

        field :amount, -> { String }, optional: false, nullable: false

        field :payment_type, -> { String }, optional: true, nullable: false, api_name: "paymentType"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class IeRtdGenerateDeclarationsResponseTotals < Internal::Types::Model
        field :supplies, -> { String }, optional: false, nullable: false

        field :acquisitions, -> { String }, optional: false, nullable: false

        field :purchases_resale, -> { String }, optional: false, nullable: false, api_name: "purchasesResale"

        field :purchases_non_resale, -> { String }, optional: false, nullable: false, api_name: "purchasesNonResale"
      end
    end
  end
end

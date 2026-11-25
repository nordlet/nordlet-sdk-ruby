# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesGetDeclarationsResponseInputAnnex4StockOption < Internal::Types::Model
        field :event, -> { Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponseInputAnnex4StockOptionEvent }, optional: false, nullable: false

        field :market_price, -> { String }, optional: false, nullable: false, api_name: "marketPrice"

        field :exercise_price, -> { String }, optional: true, nullable: false, api_name: "exercisePrice"

        field :premium, -> { String }, optional: false, nullable: false
      end
    end
  end
end

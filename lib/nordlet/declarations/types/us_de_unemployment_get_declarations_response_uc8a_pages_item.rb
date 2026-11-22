# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeUnemploymentGetDeclarationsResponseUc8APagesItem < Internal::Types::Model
        field :rows, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsDeUnemploymentGetDeclarationsResponseUc8APagesItemRowsItem] }, optional: false, nullable: false

        field :line31, -> { String }, optional: false, nullable: false
      end
    end
  end
end

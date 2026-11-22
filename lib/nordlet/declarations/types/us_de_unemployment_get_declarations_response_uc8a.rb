# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsDeUnemploymentGetDeclarationsResponseUc8A < Internal::Types::Model
        field :pages, -> { Internal::Types::Array[Nordlet::Declarations::Types::UsDeUnemploymentGetDeclarationsResponseUc8APagesItem] }, optional: false, nullable: false

        field :line32, -> { String }, optional: false, nullable: false

        field :line33, -> { String }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class Us1099NecListDeclarationsResponseExcludedItem < Internal::Types::Model
        field :partner_id, -> { String }, optional: false, nullable: false, api_name: "partnerId"

        field :name, -> { String }, optional: false, nullable: false

        field :paid, -> { String }, optional: false, nullable: false

        field :reason, -> { String }, optional: false, nullable: false
      end
    end
  end
end

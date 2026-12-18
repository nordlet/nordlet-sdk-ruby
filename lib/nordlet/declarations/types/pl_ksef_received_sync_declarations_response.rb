# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class PlKsefReceivedSyncDeclarationsResponse < Internal::Types::Model
        field :state, -> { Nordlet::Declarations::Types::PlKsefReceivedSyncDeclarationsResponseState }, optional: false, nullable: false

        field :from, -> { String }, optional: false, nullable: true

        field :stored, -> { Integer }, optional: false, nullable: false

        field :linked, -> { Integer }, optional: false, nullable: false

        field :skipped, -> { Integer }, optional: false, nullable: false
      end
    end
  end
end

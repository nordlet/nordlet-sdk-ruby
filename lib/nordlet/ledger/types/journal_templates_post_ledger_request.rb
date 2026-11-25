# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      class JournalTemplatesPostLedgerRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :date, -> { String }, optional: false, nullable: false

        field :description, -> { String }, optional: true, nullable: false

        field :amounts, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end

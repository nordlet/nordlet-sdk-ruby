# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      class JournalTemplatesCreateLedgerRequest < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :description, -> { String }, optional: true, nullable: false

        field :lines, -> { Internal::Types::Array[Nordlet::Ledger::Types::JournalTemplatesCreateLedgerRequestLinesItem] }, optional: false, nullable: false
      end
    end
  end
end

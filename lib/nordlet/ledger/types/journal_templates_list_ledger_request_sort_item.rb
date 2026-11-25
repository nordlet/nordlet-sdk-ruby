# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      class JournalTemplatesListLedgerRequestSortItem < Internal::Types::Model
        field :field, -> { String }, optional: false, nullable: false

        field :dir, -> { Nordlet::Ledger::Types::JournalTemplatesListLedgerRequestSortItemDir }, optional: true, nullable: false
      end
    end
  end
end

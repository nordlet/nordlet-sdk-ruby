# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      class JournalTemplatesListLedgerRequestFilterItem < Internal::Types::Model
        field :field, -> { String }, optional: false, nullable: false

        field :op, -> { Nordlet::Ledger::Types::JournalTemplatesListLedgerRequestFilterItemOp }, optional: false, nullable: false

        field :value, -> { Nordlet::Ledger::Types::JournalTemplatesListLedgerRequestFilterItemValue }, optional: false, nullable: false
      end
    end
  end
end

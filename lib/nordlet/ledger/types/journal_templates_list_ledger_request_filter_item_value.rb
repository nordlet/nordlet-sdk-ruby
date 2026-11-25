# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      class JournalTemplatesListLedgerRequestFilterItemValue < Internal::Types::Model
        extend Nordlet::Internal::Types::Union

        member -> { String }

        member -> { Integer }

        member -> { Internal::Types::Boolean }

        member -> { Internal::Types::Array[Nordlet::Ledger::Types::JournalTemplatesListLedgerRequestFilterItemValueThreeItem] }
      end
    end
  end
end

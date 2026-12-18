# frozen_string_literal: true

module Nordlet
  module Sales
    module Types
      # The order or contract an advance invoice is paid for: each line with the name of the goods or services, its net
      # value and VAT, and the VAT type or rate, in the currency of the advance invoice. The Polish KSeF FA(3) file of
      # an advance invoice writes it as the Zamowienie element (VAT Act art. 106f ust. 1 pkt 4). Only on an advance
      # invoice (422).
      class InvoicesListSalesResponseRowsItemAdvanceOrder < Internal::Types::Model
        field :lines, -> { Internal::Types::Array[Nordlet::Sales::Types::InvoicesListSalesResponseRowsItemAdvanceOrderLinesItem] }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Bank
    module Types
      class PostingRulesListBankResponse < Internal::Types::Model
        field :rows, -> { Internal::Types::Array[Nordlet::Bank::Types::PostingRulesListBankResponseRowsItem] }, optional: false, nullable: false
      end
    end
  end
end

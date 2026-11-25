# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      class JournalTemplatesCreateLedgerResponse < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :description, -> { String }, optional: false, nullable: true

        field :lines, -> { Internal::Types::Array[Nordlet::Ledger::Types::JournalTemplatesCreateLedgerResponseLinesItem] }, optional: false, nullable: false

        field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"
      end
    end
  end
end

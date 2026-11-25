# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      class JournalTemplatesListLedgerResponseRowsItemLinesItem < Internal::Types::Model
        field :account_code, -> { String }, optional: false, nullable: false, api_name: "accountCode"

        field :side, -> { Nordlet::Ledger::Types::JournalTemplatesListLedgerResponseRowsItemLinesItemSide }, optional: false, nullable: false

        field :description, -> { String }, optional: true, nullable: false

        field :cost_center_id, -> { String }, optional: true, nullable: false, api_name: "costCenterId"

        field :project_id, -> { String }, optional: true, nullable: false, api_name: "projectId"

        field :partner_id, -> { String }, optional: true, nullable: false, api_name: "partnerId"
      end
    end
  end
end

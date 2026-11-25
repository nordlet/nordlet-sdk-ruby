# frozen_string_literal: true

module Nordlet
  module Assets
    module Types
      class AssetsCreateFromPurchaseAssetsRequest < Internal::Types::Model
        field :purchase_invoice_line_id, -> { String }, optional: false, nullable: false, api_name: "purchaseInvoiceLineId"

        field :group_id, -> { String }, optional: false, nullable: false, api_name: "groupId"

        field :code, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :depreciation_start_date, -> { String }, optional: true, nullable: false, api_name: "depreciationStartDate"

        field :acquisition_cost, -> { String }, optional: true, nullable: false, api_name: "acquisitionCost"

        field :salvage_value, -> { String }, optional: true, nullable: false, api_name: "salvageValue"

        field :useful_life_months, -> { Integer }, optional: true, nullable: false, api_name: "usefulLifeMonths"

        field :notes, -> { String }, optional: true, nullable: false

        field :documents, -> { Internal::Types::Array[Nordlet::Assets::Types::AssetsCreateFromPurchaseAssetsRequestDocumentsItem] }, optional: true, nullable: false
      end
    end
  end
end

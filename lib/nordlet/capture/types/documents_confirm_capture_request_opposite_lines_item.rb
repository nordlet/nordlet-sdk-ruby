# frozen_string_literal: true

module Nordlet
  module Capture
    module Types
      class DocumentsConfirmCaptureRequestOppositeLinesItem < Internal::Types::Model
        field :item_id, -> { String }, optional: true, nullable: false, api_name: "itemId"

        field :description, -> { String }, optional: true, nullable: false

        field :unit, -> { String }, optional: true, nullable: false

        field :quantity, -> { Nordlet::Capture::Types::DocumentsConfirmCaptureRequestOppositeLinesItemQuantity }, optional: true, nullable: false

        field :unit_price_excl_vat, -> { String }, optional: true, nullable: false, api_name: "unitPriceExclVat"

        field :unit_price_incl_vat, -> { String }, optional: true, nullable: false, api_name: "unitPriceInclVat"

        field :vat_rate_percent, -> { String }, optional: true, nullable: false, api_name: "vatRatePercent"

        field :vat_classifier_code, -> { String }, optional: true, nullable: false, api_name: "vatClassifierCode"

        field :cost_center_id, -> { String }, optional: true, nullable: false, api_name: "costCenterId"

        field :project_id, -> { String }, optional: true, nullable: false, api_name: "projectId"

        field :account_code, -> { String }, optional: true, nullable: false, api_name: "accountCode"

        field :deferral_start_date, -> { String }, optional: true, nullable: false, api_name: "deferralStartDate"

        field :deferral_end_date, -> { String }, optional: true, nullable: false, api_name: "deferralEndDate"

        field :lot_number, -> { String }, optional: true, nullable: false, api_name: "lotNumber"

        field :expiry_date, -> { String }, optional: true, nullable: false, api_name: "expiryDate"

        field :deductible_percent, -> { Integer }, optional: true, nullable: false, api_name: "deductiblePercent"

        field :chassis_numbers, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "chassisNumbers"
      end
    end
  end
end

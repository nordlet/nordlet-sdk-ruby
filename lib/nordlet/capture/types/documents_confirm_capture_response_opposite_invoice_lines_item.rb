# frozen_string_literal: true

module Nordlet
  module Capture
    module Types
      class DocumentsConfirmCaptureResponseOppositeInvoiceLinesItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :item_id, -> { String }, optional: false, nullable: true, api_name: "itemId"

        field :description, -> { String }, optional: false, nullable: false

        field :unit, -> { String }, optional: false, nullable: false

        field :quantity, -> { String }, optional: false, nullable: false

        field :unit_factor, -> { String }, optional: false, nullable: false, api_name: "unitFactor"

        field :base_quantity, -> { String }, optional: false, nullable: false, api_name: "baseQuantity"

        field :unit_price_excl_vat, -> { String }, optional: false, nullable: true, api_name: "unitPriceExclVat"

        field :unit_price_incl_vat, -> { String }, optional: false, nullable: true, api_name: "unitPriceInclVat"

        field :vat_rate_percent, -> { String }, optional: false, nullable: false, api_name: "vatRatePercent"

        field :vat_classifier_code, -> { String }, optional: false, nullable: true, api_name: "vatClassifierCode"

        field :deductible_percent, -> { Integer }, optional: false, nullable: true, api_name: "deductiblePercent"

        field :cost_center_id, -> { String }, optional: false, nullable: true, api_name: "costCenterId"

        field :project_id, -> { String }, optional: false, nullable: true, api_name: "projectId"

        field :account_code, -> { String }, optional: false, nullable: true, api_name: "accountCode"

        field :deferral_start_date, -> { String }, optional: false, nullable: true, api_name: "deferralStartDate"

        field :deferral_end_date, -> { String }, optional: false, nullable: true, api_name: "deferralEndDate"

        field :lot_number, -> { String }, optional: false, nullable: true, api_name: "lotNumber"

        field :expiry_date, -> { String }, optional: false, nullable: true, api_name: "expiryDate"

        field :chassis_numbers, -> { Internal::Types::Array[String] }, optional: false, nullable: true, api_name: "chassisNumbers"

        field :line_net, -> { String }, optional: false, nullable: false, api_name: "lineNet"

        field :line_vat, -> { String }, optional: false, nullable: false, api_name: "lineVat"

        field :line_gross, -> { String }, optional: false, nullable: false, api_name: "lineGross"

        field :sort_order, -> { Integer }, optional: false, nullable: false, api_name: "sortOrder"
      end
    end
  end
end

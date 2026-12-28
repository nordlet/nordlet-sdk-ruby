# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuKivaPreviewDeclarationsResponse < Internal::Types::Model
        field :kind, -> { Nordlet::Declarations::Types::HuKivaPreviewDeclarationsResponseKind }, optional: false, nullable: false

        field :form_id, -> { String }, optional: false, nullable: false, api_name: "formId"

        field :period_start, -> { String }, optional: false, nullable: false, api_name: "periodStart"

        field :period_end, -> { String }, optional: false, nullable: false, api_name: "periodEnd"

        field :personnel_payments, -> { String }, optional: false, nullable: false, api_name: "personnelPayments"

        field :personnel_reliefs, -> { String }, optional: false, nullable: false, api_name: "personnelReliefs"

        field :tax_base, -> { String }, optional: false, nullable: false, api_name: "taxBase"

        field :tax, -> { String }, optional: false, nullable: false

        field :advances_paid, -> { String }, optional: true, nullable: false, api_name: "advancesPaid"

        field :balance_payable, -> { String }, optional: true, nullable: false, api_name: "balancePayable"

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end

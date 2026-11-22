# frozen_string_literal: true

module Nordlet
  module Partners
    module Types
      class SalesTaxExemptionsListPartnersResponseItemsItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :partner_id, -> { String }, optional: false, nullable: false, api_name: "partnerId"

        field :state, -> { String }, optional: false, nullable: false

        field :reasons, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :other_reason, -> { String }, optional: false, nullable: true, api_name: "otherReason"

        field :reason_detail, -> { String }, optional: false, nullable: true, api_name: "reasonDetail"

        field :business_type, -> { String }, optional: false, nullable: false, api_name: "businessType"

        field :other_business_type, -> { String }, optional: false, nullable: true, api_name: "otherBusinessType"

        field :id_number, -> { String }, optional: false, nullable: false, api_name: "idNumber"

        field :id_issued_by, -> { String }, optional: false, nullable: false, api_name: "idIssuedBy"

        field :single_purchase_reference, -> { String }, optional: false, nullable: true, api_name: "singlePurchaseReference"

        field :signed_by, -> { String }, optional: false, nullable: true, api_name: "signedBy"

        field :signer_title, -> { String }, optional: false, nullable: true, api_name: "signerTitle"

        field :signed_on, -> { String }, optional: false, nullable: true, api_name: "signedOn"

        field :received_on, -> { String }, optional: false, nullable: false, api_name: "receivedOn"

        field :cancelled_on, -> { String }, optional: false, nullable: true, api_name: "cancelledOn"
      end
    end
  end
end

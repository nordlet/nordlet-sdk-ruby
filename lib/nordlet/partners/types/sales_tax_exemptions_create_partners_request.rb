# frozen_string_literal: true

module Nordlet
  module Partners
    module Types
      class SalesTaxExemptionsCreatePartnersRequest < Internal::Types::Model
        field :partner_id, -> { String }, optional: false, nullable: false, api_name: "partnerId"

        field :state, -> { Nordlet::Partners::Types::SalesTaxExemptionsCreatePartnersRequestState }, optional: false, nullable: false

        field :reasons, -> { Internal::Types::Array[Nordlet::Partners::Types::SalesTaxExemptionsCreatePartnersRequestReasonsItem] }, optional: false, nullable: false

        field :other_reason, -> { String }, optional: true, nullable: false, api_name: "otherReason"

        field :reason_detail, -> { String }, optional: true, nullable: false, api_name: "reasonDetail"

        field :business_type, -> { Nordlet::Partners::Types::SalesTaxExemptionsCreatePartnersRequestBusinessType }, optional: false, nullable: false, api_name: "businessType"

        field :other_business_type, -> { String }, optional: true, nullable: false, api_name: "otherBusinessType"

        field :id_number, -> { String }, optional: false, nullable: false, api_name: "idNumber"

        field :id_issued_by, -> { String }, optional: false, nullable: false, api_name: "idIssuedBy"

        field :single_purchase_reference, -> { String }, optional: true, nullable: false, api_name: "singlePurchaseReference"

        field :signed_by, -> { String }, optional: true, nullable: false, api_name: "signedBy"

        field :signer_title, -> { String }, optional: true, nullable: false, api_name: "signerTitle"

        field :signed_on, -> { String }, optional: true, nullable: false, api_name: "signedOn"

        field :received_on, -> { String }, optional: false, nullable: false, api_name: "receivedOn"
      end
    end
  end
end

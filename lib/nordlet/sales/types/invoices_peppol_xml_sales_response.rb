# frozen_string_literal: true

module Nordlet
  module Sales
    module Types
      class InvoicesPeppolXMLSalesResponse < Internal::Types::Model
        field :file_name, -> { String }, optional: false, nullable: false, api_name: "fileName"

        field :content_type, -> { String }, optional: false, nullable: false, api_name: "contentType"

        field :data, -> { String }, optional: false, nullable: false

        field :sha256, -> { String }, optional: false, nullable: false

        field :sender_id, -> { String }, optional: false, nullable: false, api_name: "senderId"

        field :receiver_id, -> { String }, optional: false, nullable: false, api_name: "receiverId"
      end
    end
  end
end

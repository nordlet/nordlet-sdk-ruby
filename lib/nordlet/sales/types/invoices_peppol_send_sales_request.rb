# frozen_string_literal: true

module Nordlet
  module Sales
    module Types
      class InvoicesPeppolSendSalesRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :expected_sha256, -> { String }, optional: true, nullable: false, api_name: "expectedSha256"
      end
    end
  end
end

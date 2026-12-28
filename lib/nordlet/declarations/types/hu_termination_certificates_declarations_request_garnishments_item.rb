# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsRequestGarnishmentsItem < Internal::Types::Model
        field :creditor, -> { String }, optional: false, nullable: false

        field :case_number, -> { String }, optional: true, nullable: false, api_name: "caseNumber"

        field :monthly_amount, -> { String }, optional: true, nullable: false, api_name: "monthlyAmount"

        field :remaining_amount, -> { String }, optional: true, nullable: false, api_name: "remainingAmount"
      end
    end
  end
end

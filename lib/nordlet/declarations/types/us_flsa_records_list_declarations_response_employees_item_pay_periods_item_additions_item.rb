# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :payment_type, -> { String }, optional: false, nullable: true, api_name: "paymentType"

        field :amount, -> { String }, optional: false, nullable: false

        field :hours, -> { String }, optional: false, nullable: true
      end
    end
  end
end

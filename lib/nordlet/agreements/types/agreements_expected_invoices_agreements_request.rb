# frozen_string_literal: true

module Nordlet
  module Agreements
    module Types
      class AgreementsExpectedInvoicesAgreementsRequest < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :to, -> { String }, optional: true, nullable: false
      end
    end
  end
end

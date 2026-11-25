# frozen_string_literal: true

module Nordlet
  module Reports
    module Types
      class VatAccountsReportsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :month, -> { Integer }, optional: false, nullable: false

        field :months, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItemExpensesNonQualifyingRelocation < Internal::Types::Model
        field :cost, -> { String }, optional: false, nullable: false

        field :made_good, -> { String }, optional: false, nullable: false, api_name: "madeGood"
      end
    end
  end
end

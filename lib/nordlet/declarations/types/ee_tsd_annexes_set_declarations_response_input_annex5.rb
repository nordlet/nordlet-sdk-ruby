# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EeTsdAnnexesSetDeclarationsResponseInputAnnex5 < Internal::Types::Model
        field :gifts, -> { String }, optional: true, nullable: false

        field :gifts_to_listed_persons, -> { String }, optional: true, nullable: false, api_name: "giftsToListedPersons"

        field :limit, -> { Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponseInputAnnex5Limit }, optional: true, nullable: false

        field :last_year_profit, -> { String }, optional: true, nullable: false, api_name: "lastYearProfit"

        field :entertainment, -> { String }, optional: true, nullable: false

        field :listed_person_taxable_gifts, -> { String }, optional: true, nullable: false, api_name: "listedPersonTaxableGifts"
      end
    end
  end
end

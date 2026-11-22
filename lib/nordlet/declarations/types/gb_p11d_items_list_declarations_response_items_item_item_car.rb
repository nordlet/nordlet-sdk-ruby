# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class GbP11DItemsListDeclarationsResponseItemsItemItemCar < Internal::Types::Model
        field :make, -> { String }, optional: false, nullable: false

        field :registered, -> { String }, optional: false, nullable: false

        field :available_from, -> { String }, optional: true, nullable: false, api_name: "availableFrom"

        field :available_to, -> { String }, optional: true, nullable: false, api_name: "availableTo"

        field :engine_size, -> { Integer }, optional: true, nullable: false, api_name: "engineSize"

        field :fuel, -> { Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponseItemsItemItemCarFuel }, optional: true, nullable: false

        field :co2, -> { Integer }, optional: true, nullable: false

        field :zero_emission_mileage, -> { Integer }, optional: true, nullable: false, api_name: "zeroEmissionMileage"

        field :no_approved_co2, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "noApprovedCo2"

        field :list_price, -> { String }, optional: false, nullable: false, api_name: "listPrice"

        field :accessories, -> { String }, optional: false, nullable: false

        field :capital_contribution, -> { String }, optional: false, nullable: false, api_name: "capitalContribution"

        field :private_use_payment, -> { String }, optional: false, nullable: false, api_name: "privateUsePayment"

        field :fuel_withdrawn, -> { String }, optional: true, nullable: false, api_name: "fuelWithdrawn"

        field :fuel_reinstated, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "fuelReinstated"

        field :amount, -> { String }, optional: false, nullable: false

        field :fuel_amount, -> { String }, optional: true, nullable: false, api_name: "fuelAmount"
      end
    end
  end
end

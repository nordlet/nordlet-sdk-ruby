# frozen_string_literal: true

module Nordlet
  module DocumentSeries
    module Types
      class ListDocumentSeriesResponseRowsItem < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :document_type, -> { String }, optional: false, nullable: false, api_name: "documentType"

        field :prefix, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: false, nullable: true

        field :label, -> { String }, optional: false, nullable: true

        field :operation_type_id, -> { String }, optional: false, nullable: true, api_name: "operationTypeId"

        field :number_length, -> { Integer }, optional: false, nullable: false, api_name: "numberLength"

        field :next_number, -> { Integer }, optional: false, nullable: false, api_name: "nextNumber"

        field :allocated_from, -> { Integer }, optional: false, nullable: true, api_name: "allocatedFrom"

        field :allocated_to, -> { Integer }, optional: false, nullable: true, api_name: "allocatedTo"

        field :warehouse_id, -> { String }, optional: false, nullable: true, api_name: "warehouseId"

        field :print_series, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "printSeries"

        field :suffix, -> { String }, optional: false, nullable: false

        field :is_default, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isDefault"

        field :is_active, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isActive"

        field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

        field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class LvEmployeeNoticeGenerateDeclarationsRequest < Internal::Types::Model
        field :contract_id, -> { String }, optional: false, nullable: false, api_name: "contractId"

        field :event, -> { Nordlet::Declarations::Types::LvEmployeeNoticeGenerateDeclarationsRequestEvent }, optional: false, nullable: false

        field :end_code, -> { Nordlet::Declarations::Types::LvEmployeeNoticeGenerateDeclarationsRequestEndCode }, optional: true, nullable: false, api_name: "endCode"
      end
    end
  end
end

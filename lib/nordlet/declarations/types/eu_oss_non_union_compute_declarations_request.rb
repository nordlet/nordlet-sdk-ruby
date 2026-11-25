# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class EuOssNonUnionComputeDeclarationsRequest < Internal::Types::Model
        field :year, -> { Integer }, optional: false, nullable: false

        field :quarter, -> { Integer }, optional: false, nullable: false

        field :member_state_of_identification, -> { Nordlet::Declarations::Types::EuOssNonUnionComputeDeclarationsRequestMemberStateOfIdentification }, optional: false, nullable: false, api_name: "memberStateOfIdentification"
      end
    end
  end
end

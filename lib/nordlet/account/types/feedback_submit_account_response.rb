# frozen_string_literal: true

module Nordlet
  module Account
    module Types
      class FeedbackSubmitAccountResponse < Internal::Types::Model
        field :id, -> { String }, optional: false, nullable: false

        field :received, -> { Internal::Types::Boolean }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nordlet
  module Account
    module Types
      class FeedbackSubmitAccountRequest < Internal::Types::Model
        field :message, -> { String }, optional: false, nullable: false

        field :category, -> { Nordlet::Account::Types::FeedbackSubmitAccountRequestCategory }, optional: true, nullable: false

        field :source, -> { Nordlet::Account::Types::FeedbackSubmitAccountRequestSource }, optional: true, nullable: false

        field :operation, -> { String }, optional: true, nullable: false
      end
    end
  end
end

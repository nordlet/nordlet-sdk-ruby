# frozen_string_literal: true

module Nordlet
  module Account
    module Types
      module FeedbackSubmitAccountRequestCategory
        extend Nordlet::Internal::Types::Enum

        BUG = "bug"
        FEATURE = "feature"
        FRICTION = "friction"
        GENERAL = "general"
      end
    end
  end
end

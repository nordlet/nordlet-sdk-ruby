# frozen_string_literal: true

module Nordlet
  module Account
    module Types
      class OauthProvidersAccountResponse < Internal::Types::Model
        field :google, -> { Internal::Types::Boolean }, optional: false, nullable: false

        field :github, -> { Internal::Types::Boolean }, optional: false, nullable: false
      end
    end
  end
end

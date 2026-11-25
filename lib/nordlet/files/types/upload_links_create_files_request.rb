# frozen_string_literal: true

module Nordlet
  module Files
    module Types
      class UploadLinksCreateFilesRequest < Internal::Types::Model
        field :entity, -> { String }, optional: false, nullable: false

        field :entity_id, -> { String }, optional: true, nullable: false, api_name: "entityId"

        field :file_name, -> { String }, optional: false, nullable: false, api_name: "fileName"

        field :mime_type, -> { String }, optional: true, nullable: false, api_name: "mimeType"

        field :expires_in_minutes, -> { Integer }, optional: true, nullable: false, api_name: "expiresInMinutes"
      end
    end
  end
end

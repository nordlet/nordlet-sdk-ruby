# frozen_string_literal: true

module Nordlet
  module Files
    module Types
      class UploadLinksCreateFilesResponse < Internal::Types::Model
        field :url, -> { String }, optional: false, nullable: false

        field :file_id, -> { String }, optional: false, nullable: false, api_name: "fileId"

        field :storage_key, -> { String }, optional: false, nullable: false, api_name: "storageKey"

        field :expires_at, -> { String }, optional: false, nullable: false, api_name: "expiresAt"
      end
    end
  end
end

# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspExportResult < Internal::Types::Model
      field :success, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :esp_template_id, -> { String }, optional: false, nullable: false, api_name: "espTemplateId"

      field :esp_provider, -> { String }, optional: false, nullable: false, api_name: "espProvider"

      field :exported_at, -> { String }, optional: false, nullable: false, api_name: "exportedAt"

      field :edit_url, -> { String }, optional: true, nullable: false, api_name: "editUrl"

      field :was_update, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "wasUpdate"

      field :editor_type, -> { String }, optional: true, nullable: false, api_name: "editorType"
    end
  end
end

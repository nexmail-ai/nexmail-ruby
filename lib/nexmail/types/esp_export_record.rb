# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspExportRecord < Internal::Types::Model
      field :template_id, -> { String }, optional: false, nullable: false, api_name: "templateId"

      field :esp_provider, -> { String }, optional: false, nullable: false, api_name: "espProvider"

      field :esp_template_id, -> { String }, optional: false, nullable: false, api_name: "espTemplateId"

      field :editor_type, -> { String }, optional: false, nullable: false, api_name: "editorType"

      field :edit_url, -> { String }, optional: true, nullable: false, api_name: "editUrl"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end

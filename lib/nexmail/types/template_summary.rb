# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TemplateSummary < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: true, nullable: true

      field :subject, -> { String }, optional: true, nullable: true

      field :preview_text, -> { String }, optional: true, nullable: true, api_name: "previewText"

      field :created_at, -> { String }, optional: true, nullable: true, api_name: "createdAt"

      field :updated_at, -> { String }, optional: true, nullable: true, api_name: "updatedAt"

      field :screenshot_url, -> { String }, optional: true, nullable: true, api_name: "screenshotUrl"
    end
  end
end

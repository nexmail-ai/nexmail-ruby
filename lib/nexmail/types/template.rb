# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class Template < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: true, nullable: true

      field :subject, -> { String }, optional: true, nullable: true

      field :preview_text, -> { String }, optional: true, nullable: true, api_name: "previewText"

      field :created_at, -> { String }, optional: true, nullable: true, api_name: "createdAt"

      field :updated_at, -> { String }, optional: true, nullable: true, api_name: "updatedAt"

      field :screenshot_url, -> { String }, optional: true, nullable: true, api_name: "screenshotUrl"

      field :html, -> { String }, optional: true, nullable: true

      field :status, -> { Nexmail::Types::TemplateStatus }, optional: false, nullable: false

      field :error, -> { String }, optional: true, nullable: true

      field :error_code, -> { Nexmail::Types::TemplateErrorCode }, optional: true, nullable: true, api_name: "errorCode"

      field :warnings, -> { Internal::Types::Array[Nexmail::Types::TemplateWarning] }, optional: false, nullable: false
    end
  end
end

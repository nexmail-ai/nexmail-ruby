# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MediaAsset < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false

      field :title, -> { String }, optional: true, nullable: true

      field :alt_text, -> { String }, optional: true, nullable: true, api_name: "altText"

      field :category, -> { String }, optional: false, nullable: false

      field :source, -> { String }, optional: false, nullable: false

      field :width, -> { Float }, optional: true, nullable: true

      field :height, -> { Float }, optional: true, nullable: true

      field :mime_type, -> { String }, optional: true, nullable: true, api_name: "mimeType"
    end
  end
end

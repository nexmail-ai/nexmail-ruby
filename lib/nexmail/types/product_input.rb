# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProductInput < Internal::Types::Model
      field :external_id, -> { String }, optional: false, nullable: false, api_name: "externalId"

      field :title, -> { String }, optional: false, nullable: false

      field :body_html, -> { String }, optional: true, nullable: false, api_name: "bodyHtml"

      field :url, -> { String }, optional: true, nullable: false

      field :handle, -> { String }, optional: true, nullable: false

      field :vendor, -> { String }, optional: true, nullable: false

      field :product_type, -> { String }, optional: true, nullable: false, api_name: "productType"

      field :tags, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :images, -> { Internal::Types::Array[Nexmail::Types::ProductImage] }, optional: true, nullable: false

      field :is_active, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isActive"

      field :variants, -> { Internal::Types::Array[Nexmail::Types::ProductVariantInput] }, optional: true, nullable: false
    end
  end
end

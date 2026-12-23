# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class Product < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :external_id, -> { String }, optional: false, nullable: false, api_name: "externalId"

      field :title, -> { String }, optional: false, nullable: false

      field :handle, -> { String }, optional: true, nullable: true

      field :url, -> { String }, optional: true, nullable: true

      field :vendor, -> { String }, optional: true, nullable: true

      field :product_type, -> { String }, optional: true, nullable: true, api_name: "productType"

      field :tags, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :images, -> { Internal::Types::Array[Nexmail::Types::ProductImage] }, optional: true, nullable: false

      field :is_active, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isActive"

      field :variants, -> { Internal::Types::Array[Nexmail::Types::ProductVariant] }, optional: true, nullable: false
    end
  end
end

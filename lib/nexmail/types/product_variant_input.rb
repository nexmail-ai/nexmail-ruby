# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProductVariantInput < Internal::Types::Model
      field :external_id, -> { String }, optional: false, nullable: false, api_name: "externalId"

      field :title, -> { String }, optional: false, nullable: false

      field :price, -> { Float }, optional: true, nullable: false

      field :currency_code, -> { String }, optional: true, nullable: false, api_name: "currencyCode"

      field :sku, -> { String }, optional: true, nullable: false

      field :available, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :image_url, -> { String }, optional: true, nullable: false, api_name: "imageUrl"
    end
  end
end

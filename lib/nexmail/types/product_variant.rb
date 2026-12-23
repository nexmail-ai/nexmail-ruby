# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProductVariant < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :external_id, -> { String }, optional: false, nullable: false, api_name: "externalId"

      field :title, -> { String }, optional: false, nullable: false

      field :price, -> { String }, optional: true, nullable: true

      field :sku, -> { String }, optional: true, nullable: true

      field :image_url, -> { String }, optional: true, nullable: true, api_name: "imageUrl"
    end
  end
end

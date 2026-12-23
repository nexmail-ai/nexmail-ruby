# frozen_string_literal: true

module Nexmail
  module Products
    module Types
      class DeleteProductsRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :product_id, -> { String }, optional: false, nullable: false, api_name: "productId"
      end
    end
  end
end

# frozen_string_literal: true

module Nexmail
  module Products
    module Types
      class UpsertProductsRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :body, -> { Nexmail::Types::ProductInput }, optional: false, nullable: false
      end
    end
  end
end

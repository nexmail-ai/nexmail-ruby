# frozen_string_literal: true

module Nexmail
  module Products
    module Types
      class BulkProductUpsert < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :products, -> { Internal::Types::Array[Nexmail::Types::ProductInput] }, optional: false, nullable: false
      end
    end
  end
end

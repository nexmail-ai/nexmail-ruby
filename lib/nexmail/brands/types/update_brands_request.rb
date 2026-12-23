# frozen_string_literal: true

module Nexmail
  module Brands
    module Types
      class UpdateBrandsRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :body, -> { Nexmail::Types::BrandProfileInput }, optional: false, nullable: false
      end
    end
  end
end

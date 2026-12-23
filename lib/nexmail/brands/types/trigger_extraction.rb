# frozen_string_literal: true

module Nexmail
  module Brands
    module Types
      class TriggerExtraction < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :website_url, -> { String }, optional: true, nullable: false, api_name: "websiteUrl"
      end
    end
  end
end

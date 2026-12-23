# frozen_string_literal: true

module Nexmail
  module Esp
    module Types
      class OmnichannelDraftsEspRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :esp_provider, -> { String }, optional: true, nullable: false, api_name: "espProvider"
      end
    end
  end
end

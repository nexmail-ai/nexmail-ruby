# frozen_string_literal: true

module Nexmail
  module Messages
    module Types
      class GetSendMessagesRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :send_id, -> { String }, optional: false, nullable: false, api_name: "sendId"
      end
    end
  end
end

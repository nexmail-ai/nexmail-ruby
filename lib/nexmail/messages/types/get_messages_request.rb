# frozen_string_literal: true

module Nexmail
  module Messages
    module Types
      class GetMessagesRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :message_id, -> { String }, optional: false, nullable: false, api_name: "messageId"
      end
    end
  end
end

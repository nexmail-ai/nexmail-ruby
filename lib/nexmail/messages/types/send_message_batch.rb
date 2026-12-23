# frozen_string_literal: true

module Nexmail
  module Messages
    module Types
      class SendMessageBatch < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :idempotency_key, -> { String }, optional: true, nullable: false, api_name: "Idempotency-Key"

        field :sends, -> { Internal::Types::Array[Nexmail::Types::SendMessage] }, optional: false, nullable: false
      end
    end
  end
end

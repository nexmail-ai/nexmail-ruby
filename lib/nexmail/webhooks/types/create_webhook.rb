# frozen_string_literal: true

module Nexmail
  module Webhooks
    module Types
      class CreateWebhook < Internal::Types::Model
        field :url, -> { String }, optional: false, nullable: false

        field :enabled_events, -> { Internal::Types::Array[Nexmail::Webhooks::Types::CreateWebhookEnabledEventsItem] }, optional: false, nullable: false, api_name: "enabledEvents"

        field :client_id, -> { String }, optional: true, nullable: false, api_name: "clientId"

        field :description, -> { String }, optional: true, nullable: false
      end
    end
  end
end

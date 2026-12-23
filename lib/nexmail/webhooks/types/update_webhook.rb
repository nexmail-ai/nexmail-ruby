# frozen_string_literal: true

module Nexmail
  module Webhooks
    module Types
      class UpdateWebhook < Internal::Types::Model
        field :webhook_id, -> { String }, optional: false, nullable: false, api_name: "webhookId"

        field :url, -> { String }, optional: true, nullable: false

        field :enabled_events, -> { Internal::Types::Array[Nexmail::Webhooks::Types::UpdateWebhookEnabledEventsItem] }, optional: true, nullable: false, api_name: "enabledEvents"

        field :description, -> { String }, optional: true, nullable: false

        field :status, -> { Nexmail::Webhooks::Types::UpdateWebhookStatus }, optional: true, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nexmail
  module Webhooks
    module Types
      class SendTestDelivery < Internal::Types::Model
        field :webhook_id, -> { String }, optional: false, nullable: false, api_name: "webhookId"

        field :event_type, -> { Nexmail::Webhooks::Types::SendTestDeliveryEventType }, optional: true, nullable: false, api_name: "eventType"
      end
    end
  end
end

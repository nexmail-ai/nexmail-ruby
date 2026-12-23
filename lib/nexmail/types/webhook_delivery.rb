# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookDelivery < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :event_id, -> { String }, optional: false, nullable: false, api_name: "eventId"

      field :event_type, -> { String }, optional: false, nullable: false, api_name: "eventType"

      field :status, -> { Nexmail::Types::WebhookDeliveryStatus }, optional: false, nullable: false

      field :attempts, -> { Float }, optional: false, nullable: false

      field :response_status, -> { Float }, optional: true, nullable: true, api_name: "responseStatus"

      field :error_message, -> { String }, optional: true, nullable: true, api_name: "errorMessage"

      field :next_attempt_at, -> { String }, optional: true, nullable: true, api_name: "nextAttemptAt"

      field :delivered_at, -> { String }, optional: true, nullable: true, api_name: "deliveredAt"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"
    end
  end
end

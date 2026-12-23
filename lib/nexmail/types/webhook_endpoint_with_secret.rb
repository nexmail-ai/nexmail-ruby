# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookEndpointWithSecret < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: true, nullable: true

      field :enabled_events, -> { Internal::Types::Array[Nexmail::Types::WebhookEndpointWithSecretEnabledEventsItem] }, optional: false, nullable: false, api_name: "enabledEvents"

      field :client_id, -> { String }, optional: true, nullable: true, api_name: "clientId"

      field :status, -> { Nexmail::Types::WebhookEndpointWithSecretStatus }, optional: false, nullable: false

      field :consecutive_failures, -> { Float }, optional: false, nullable: false, api_name: "consecutiveFailures"

      field :last_success_at, -> { String }, optional: true, nullable: true, api_name: "lastSuccessAt"

      field :last_failure_at, -> { String }, optional: true, nullable: true, api_name: "lastFailureAt"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :secret, -> { String }, optional: false, nullable: false
    end
  end
end

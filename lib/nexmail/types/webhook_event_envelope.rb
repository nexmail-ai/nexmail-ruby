# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookEventEnvelope < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :type, -> { Nexmail::Types::WebhookEventEnvelopeType }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :organization_id, -> { String }, optional: false, nullable: false, api_name: "organizationId"

      field :client_id, -> { String }, optional: false, nullable: true, api_name: "clientId"

      field :data, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false
    end
  end
end

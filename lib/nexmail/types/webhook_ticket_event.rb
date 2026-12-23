# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookTicketEvent < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :type, -> { Nexmail::Types::WebhookTicketEventType }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :organization_id, -> { String }, optional: false, nullable: false, api_name: "organizationId"

      field :client_id, -> { String }, optional: false, nullable: true, api_name: "clientId"

      field :data, -> { Nexmail::Types::WebhookTicketEventData }, optional: false, nullable: false
    end
  end
end

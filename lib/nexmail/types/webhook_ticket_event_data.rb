# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookTicketEventData < Internal::Types::Model
      field :ticket_id, -> { String }, optional: false, nullable: false, api_name: "ticketId"

      field :type, -> { Nexmail::Types::WebhookTicketEventDataType }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::WebhookTicketEventDataStatus }, optional: false, nullable: false

      field :previous_status, -> { Nexmail::Types::WebhookTicketEventDataPreviousStatus }, optional: true, nullable: false, api_name: "previousStatus"

      field :template_id, -> { String }, optional: false, nullable: true, api_name: "templateId"

      field :round_number, -> { Float }, optional: true, nullable: false, api_name: "roundNumber"

      field :reason, -> { String }, optional: true, nullable: false

      field :send_at, -> { String }, optional: true, nullable: false, api_name: "sendAt"

      field :sent_at, -> { String }, optional: true, nullable: false, api_name: "sentAt"
    end
  end
end

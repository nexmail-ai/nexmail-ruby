# frozen_string_literal: true

module Nexmail
  module Tickets
    module Types
      class TicketCancel < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :ticket_id, -> { String }, optional: false, nullable: false, api_name: "ticketId"

        field :reason, -> { String }, optional: true, nullable: false

        field :archive_template, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "archiveTemplate"
      end
    end
  end
end

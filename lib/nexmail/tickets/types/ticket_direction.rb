# frozen_string_literal: true

module Nexmail
  module Tickets
    module Types
      class TicketDirection < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :ticket_id, -> { String }, optional: false, nullable: false, api_name: "ticketId"

        field :note, -> { String }, optional: false, nullable: false
      end
    end
  end
end

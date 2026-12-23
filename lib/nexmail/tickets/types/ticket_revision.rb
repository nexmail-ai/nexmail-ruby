# frozen_string_literal: true

module Nexmail
  module Tickets
    module Types
      class TicketRevision < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :ticket_id, -> { String }, optional: false, nullable: false, api_name: "ticketId"

        field :prompt, -> { String }, optional: false, nullable: false
      end
    end
  end
end

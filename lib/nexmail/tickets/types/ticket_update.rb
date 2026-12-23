# frozen_string_literal: true

module Nexmail
  module Tickets
    module Types
      class TicketUpdate < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :ticket_id, -> { String }, optional: false, nullable: false, api_name: "ticketId"

        field :send_date, -> { String }, optional: false, nullable: false, api_name: "sendDate"

        field :send_time, -> { String }, optional: true, nullable: false, api_name: "sendTime"

        field :confirm_rush, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "confirmRush"

        field :move_at_platform, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "moveAtPlatform"
      end
    end
  end
end

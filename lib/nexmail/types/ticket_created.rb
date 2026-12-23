# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketCreated < Internal::Types::Model
      field :ticket_id, -> { String }, optional: false, nullable: false, api_name: "ticketId"

      field :type, -> { Nexmail::Types::TicketCreatedType }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::TicketCreatedStatus }, optional: false, nullable: false

      field :template_id, -> { String }, optional: true, nullable: true, api_name: "templateId"

      field :due_at, -> { String }, optional: true, nullable: true, api_name: "dueAt"
    end
  end
end

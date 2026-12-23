# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module WebhookTicketEventType
      extend Nexmail::Internal::Types::Enum

      TICKET_STARTED = "ticket.started"
      TICKET_PUBLISHED = "ticket.published"
      TICKET_REVISED = "ticket.revised"
      TICKET_REVISION_OPENED = "ticket.revision_opened"
      TICKET_APPROVED = "ticket.approved"
      TICKET_DELIVERED = "ticket.delivered"
      TICKET_SCHEDULED = "ticket.scheduled"
      TICKET_SENT = "ticket.sent"
      TICKET_BLOCKED = "ticket.blocked"
      TICKET_UNBLOCKED = "ticket.unblocked"
      TICKET_CANCELLED = "ticket.cancelled"
      TICKET_MISSED = "ticket.missed"
      TICKET_STATUS_CHANGED = "ticket.status_changed"
    end
  end
end

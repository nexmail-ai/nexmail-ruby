# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Webhooks
    module Types
      module UpdateWebhookEnabledEventsItem
        extend Nexmail::Internal::Types::Enum

        BRAND_EXTRACTION_COMPLETED = "brand.extraction.completed"
        BRAND_EXTRACTION_FAILED = "brand.extraction.failed"
        EMAIL_GENERATED = "email.generated"
        EMAIL_GENERATION_FAILED = "email.generation.failed"
        EMAIL_UPDATED = "email.updated"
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
        MESSAGE_SENT = "message.sent"
        MESSAGE_DELIVERED = "message.delivered"
        MESSAGE_BOUNCED = "message.bounced"
        MESSAGE_COMPLAINED = "message.complained"
        MESSAGE_OPENED = "message.opened"
        MESSAGE_CLICKED = "message.clicked"
        MESSAGE_FAILED = "message.failed"
        PING = "ping"
      end
    end
  end
end

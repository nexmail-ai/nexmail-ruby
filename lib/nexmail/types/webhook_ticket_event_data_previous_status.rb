# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module WebhookTicketEventDataPreviousStatus
      extend Nexmail::Internal::Types::Enum

      QUEUED = "queued"
      IN_PRODUCTION = "in_production"
      IN_REVIEW = "in_review"
      SCHEDULED = "scheduled"
      DELIVERED = "delivered"
      SENT = "sent"
      MISSED = "missed"
      CANCELLED = "cancelled"
    end
  end
end

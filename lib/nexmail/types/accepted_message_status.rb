# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module AcceptedMessageStatus
      extend Nexmail::Internal::Types::Enum

      QUEUED = "queued"
      SENT = "sent"
      DELIVERED = "delivered"
      BOUNCED = "bounced"
      COMPLAINED = "complained"
      FAILED = "failed"
    end
  end
end

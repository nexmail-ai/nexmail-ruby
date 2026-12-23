# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module WebhookDeliveryStatus
      extend Nexmail::Internal::Types::Enum

      PENDING = "pending"
      SUCCEEDED = "succeeded"
      FAILED = "failed"
    end
  end
end

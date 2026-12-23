# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module BulkSubscribeStatus
      extend Nexmail::Internal::Types::Enum

      SUBSCRIBED = "subscribed"
      ALREADY_SUBSCRIBED = "already_subscribed"
      PENDING = "pending"
      FAILED = "failed"
    end
  end
end

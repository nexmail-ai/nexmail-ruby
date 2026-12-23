# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module UnsubscribeStatus
      extend Nexmail::Internal::Types::Enum

      UNSUBSCRIBED = "unsubscribed"
      NOT_SUBSCRIBED = "not_subscribed"
    end
  end
end

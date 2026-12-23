# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module ProfileUnsubscribeStatus
      extend Nexmail::Internal::Types::Enum

      UNSUBSCRIBED = "unsubscribed"
      ALREADY_UNSUBSCRIBED = "already_unsubscribed"
    end
  end
end

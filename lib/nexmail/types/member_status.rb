# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module MemberStatus
      extend Nexmail::Internal::Types::Enum

      SUBSCRIBED = "subscribed"
      UNSUBSCRIBED = "unsubscribed"
      PENDING = "pending"
    end
  end
end

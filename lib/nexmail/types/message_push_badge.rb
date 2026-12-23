# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    # The number on your app's icon: one to show (0 removes it), or increment for one more than it has now.
    class MessagePushBadge < Internal::Types::Model
      extend Nexmail::Internal::Types::Union

      member -> { Integer }

      member -> { Nexmail::Types::MessagePushBadgeOne }
    end
  end
end

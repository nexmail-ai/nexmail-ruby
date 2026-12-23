# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    # One person, or a list of up to 1,000. Each gets a message of their own and never sees the others; someone named
    # twice gets one.
    class SendMessageTo < Internal::Types::Model
      extend Nexmail::Internal::Types::Union

      member -> { Nexmail::Types::MessageTo }

      member -> { Internal::Types::Array[Nexmail::Types::MessageTo] }
    end
  end
end

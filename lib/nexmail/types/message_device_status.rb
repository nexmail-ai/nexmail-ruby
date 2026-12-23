# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module MessageDeviceStatus
      extend Nexmail::Internal::Types::Enum

      SENT = "sent"
      FAILED = "failed"
    end
  end
end

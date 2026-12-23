# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SendingDomainSendingState
      extend Nexmail::Internal::Types::Enum

      ACTIVE = "active"
      PAUSED = "paused"
      AUTO_PAUSED = "auto_paused"
    end
  end
end

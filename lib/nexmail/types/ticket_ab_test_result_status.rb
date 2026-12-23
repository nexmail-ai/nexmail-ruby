# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TicketAbTestResultStatus
      extend Nexmail::Internal::Types::Enum

      PENDING = "pending"
      DECIDED = "decided"
      INCONCLUSIVE = "inconclusive"
    end
  end
end

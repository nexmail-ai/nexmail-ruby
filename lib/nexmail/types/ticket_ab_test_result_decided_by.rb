# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TicketAbTestResultDecidedBy
      extend Nexmail::Internal::Types::Enum

      Z_TEST = "z-test"
      REVENUE_LIFT = "revenue-lift"
      INCONCLUSIVE_TIMEOUT = "inconclusive-timeout"
      ESP_REPORTED = "esp-reported"
    end
  end
end

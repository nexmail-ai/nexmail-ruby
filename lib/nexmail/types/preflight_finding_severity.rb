# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module PreflightFindingSeverity
      extend Nexmail::Internal::Types::Enum

      BLOCKER = "blocker"
      WARNING = "warning"
      INFO = "info"
    end
  end
end

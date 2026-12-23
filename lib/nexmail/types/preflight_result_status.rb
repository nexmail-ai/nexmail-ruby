# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module PreflightResultStatus
      extend Nexmail::Internal::Types::Enum

      PASS = "pass"
      WARNINGS = "warnings"
      BLOCKED = "blocked"
    end
  end
end

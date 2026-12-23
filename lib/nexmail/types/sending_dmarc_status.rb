# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SendingDmarcStatus
      extend Nexmail::Internal::Types::Enum

      FOUND = "found"
      INHERITED = "inherited"
      MISSING = "missing"
      NOT_CHECKED = "not_checked"
    end
  end
end

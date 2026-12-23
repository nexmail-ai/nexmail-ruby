# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SuppressStatus
      extend Nexmail::Internal::Types::Enum

      SUPPRESSED = "suppressed"
      ALREADY_SUPPRESSED = "already_suppressed"
    end
  end
end

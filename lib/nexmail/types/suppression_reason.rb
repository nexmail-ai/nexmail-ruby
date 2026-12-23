# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SuppressionReason
      extend Nexmail::Internal::Types::Enum

      HARD_BOUNCE = "hard_bounce"
      COMPLAINT = "complaint"
      UNSUBSCRIBE = "unsubscribe"
      MANUAL = "manual"
      IMPORTED = "imported"
    end
  end
end

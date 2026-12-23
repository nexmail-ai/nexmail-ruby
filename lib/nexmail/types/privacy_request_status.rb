# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module PrivacyRequestStatus
      extend Nexmail::Internal::Types::Enum

      PROCESSING = "processing"
      COMPLETED = "completed"
      FAILED = "failed"
    end
  end
end

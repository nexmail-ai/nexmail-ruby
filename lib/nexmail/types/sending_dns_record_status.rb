# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SendingDNSRecordStatus
      extend Nexmail::Internal::Types::Enum

      VERIFIED = "verified"
      PENDING = "pending"
      FAILED = "failed"
      NOT_CHECKED = "not_checked"
    end
  end
end

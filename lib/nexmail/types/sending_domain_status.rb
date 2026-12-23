# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SendingDomainStatus
      extend Nexmail::Internal::Types::Enum

      PENDING = "pending"
      VERIFIED = "verified"
      FAILED = "failed"
    end
  end
end

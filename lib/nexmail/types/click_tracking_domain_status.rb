# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module ClickTrackingDomainStatus
      extend Nexmail::Internal::Types::Enum

      PENDING_DNS = "pending_dns"
      PENDING_CERT = "pending_cert"
      VERIFYING = "verifying"
      ACTIVE = "active"
      FAILED = "failed"
      REMOVING = "removing"
      REMOVED = "removed"
    end
  end
end

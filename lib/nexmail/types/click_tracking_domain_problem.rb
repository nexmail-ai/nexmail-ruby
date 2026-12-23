# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module ClickTrackingDomainProblem
      extend Nexmail::Internal::Types::Enum

      DNS_MISSING = "dns_missing"
      DNS_PROXIED = "dns_proxied"
      DNS_WRONG_TARGET = "dns_wrong_target"
      CAA_BLOCKS_AMAZON = "caa_blocks_amazon"
      CERTIFICATE_FAILED = "certificate_failed"
      HTTPS_CHECK_FAILED = "https_check_failed"
      HOSTNAME_TAKEN = "hostname_taken"
      EXPIRED = "expired"
      TRACKING_REVERTED = "tracking_reverted"
      SENDING_DOMAIN_CHANGED = "sending_domain_changed"
    end
  end
end

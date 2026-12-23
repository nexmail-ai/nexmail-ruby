# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SendingDNSRecordPurpose
      extend Nexmail::Internal::Types::Enum

      DKIM = "dkim"
      MAIL_FROM = "mail_from"
      DMARC = "dmarc"
    end
  end
end

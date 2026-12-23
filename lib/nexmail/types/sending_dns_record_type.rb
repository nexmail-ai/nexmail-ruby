# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SendingDNSRecordType
      extend Nexmail::Internal::Types::Enum

      CNAME = "CNAME"
      TXT = "TXT"
      MX = "MX"
    end
  end
end

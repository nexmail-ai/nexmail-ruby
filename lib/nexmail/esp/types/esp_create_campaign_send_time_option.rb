# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Esp
    module Types
      module EspCreateCampaignSendTimeOption
        extend Nexmail::Internal::Types::Enum

        SCHEDULED = "scheduled"
        SMART_SEND_TIME = "smart_send_time"
        SEND_NOW = "send_now"
        TIMEZONE_OPTIMIZED = "timezone_optimized"
        THROTTLED = "throttled"
      end
    end
  end
end

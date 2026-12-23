# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Webhooks
    module Types
      module UpdateWebhookStatus
        extend Nexmail::Internal::Types::Enum

        ACTIVE = "active"
        DISABLED = "disabled"
      end
    end
  end
end

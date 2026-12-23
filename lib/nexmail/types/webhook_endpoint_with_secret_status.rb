# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module WebhookEndpointWithSecretStatus
      extend Nexmail::Internal::Types::Enum

      ACTIVE = "active"
      DISABLED = "disabled"
    end
  end
end

# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module UserDevicePermission
      extend Nexmail::Internal::Types::Enum

      NOT_DETERMINED = "not_determined"
      DENIED = "denied"
      PROVISIONAL = "provisional"
      GRANTED = "granted"
    end
  end
end

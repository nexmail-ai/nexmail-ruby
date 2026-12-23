# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module UserDevicePlatform
      extend Nexmail::Internal::Types::Enum

      IOS = "ios"
      ANDROID = "android"
    end
  end
end

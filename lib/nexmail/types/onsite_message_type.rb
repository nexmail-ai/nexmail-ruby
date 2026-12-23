# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module OnsiteMessageType
      extend Nexmail::Internal::Types::Enum

      IDENTIFY = "identify"
      TRACK = "track"
      PAGE = "page"
    end
  end
end

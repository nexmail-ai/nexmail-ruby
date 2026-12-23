# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SendMessageDeliver
      extend Nexmail::Internal::Types::Enum

      ALL = "all"
      FIRST_REACHABLE = "first_reachable"
    end
  end
end

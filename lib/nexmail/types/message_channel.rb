# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module MessageChannel
      extend Nexmail::Internal::Types::Enum

      EMAIL = "email"
      PUSH = "push"
    end
  end
end

# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Templates
    module Types
      module EditTemplateOnUnresolved
        extend Nexmail::Internal::Types::Enum

        BEST_EFFORT = "best_effort"
        ASK = "ask"
      end
    end
  end
end

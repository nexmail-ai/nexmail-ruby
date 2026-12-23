# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module OnsiteIngestResultDropped
      extend Nexmail::Internal::Types::Enum

      CONSENT = "consent"
      BOT = "bot"
    end
  end
end

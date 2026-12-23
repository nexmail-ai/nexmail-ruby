# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Templates
    module Types
      module GenerateTemplateCreativeMode
        extend Nexmail::Internal::Types::Enum

        TEXT_HEAVY = "text-heavy"
        STRUCTURED = "structured"
        BALANCED = "balanced"
        EXPRESSIVE = "expressive"
      end
    end
  end
end

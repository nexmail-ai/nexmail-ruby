# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Knowledge
    module Types
      module ListKnowledgeRequestType
        extend Nexmail::Internal::Types::Enum

        FACT = "fact"
        RULE = "rule"
        PREFERENCE = "preference"
        CLAIM = "claim"
        AUDIENCE = "audience"
        VALUE_PROP = "value_prop"
        DONT = "dont"
      end
    end
  end
end

# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Knowledge
    module Types
      module ListKnowledgeRequestStatus
        extend Nexmail::Internal::Types::Enum

        PROPOSED = "proposed"
        ACTIVE = "active"
        REJECTED = "rejected"
        STALE = "stale"
        SUPERSEDED = "superseded"
      end
    end
  end
end

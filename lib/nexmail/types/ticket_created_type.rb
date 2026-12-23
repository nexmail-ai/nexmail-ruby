# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TicketCreatedType
      extend Nexmail::Internal::Types::Enum

      EMAIL = "email"
      SECTION = "section"
      CONCEPT_PACK = "concept_pack"
    end
  end
end

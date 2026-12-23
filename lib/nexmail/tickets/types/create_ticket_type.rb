# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Tickets
    module Types
      module CreateTicketType
        extend Nexmail::Internal::Types::Enum

        EMAIL = "email"
        SECTION = "section"
      end
    end
  end
end

# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Tickets
    module Types
      module CreateTicketSectionCategory
        extend Nexmail::Internal::Types::Enum

        FOOTER = "footer"
        HEADER = "header"
      end
    end
  end
end

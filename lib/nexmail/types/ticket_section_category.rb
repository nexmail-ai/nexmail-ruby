# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TicketSectionCategory
      extend Nexmail::Internal::Types::Enum

      FOOTER = "footer"
      HEADER = "header"
    end
  end
end

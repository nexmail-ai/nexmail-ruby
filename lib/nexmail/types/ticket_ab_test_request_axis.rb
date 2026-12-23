# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TicketAbTestRequestAxis
      extend Nexmail::Internal::Types::Enum

      SUBJECT_LINE = "subject_line"
      HERO = "hero"
      FULL_DESIGN = "full_design"
    end
  end
end

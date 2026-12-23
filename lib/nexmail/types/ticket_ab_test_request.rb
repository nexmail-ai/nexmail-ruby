# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketAbTestRequest < Internal::Types::Model
      field :axis, -> { Nexmail::Types::TicketAbTestRequestAxis }, optional: true, nullable: false

      field :instructions, -> { String }, optional: true, nullable: false
    end
  end
end

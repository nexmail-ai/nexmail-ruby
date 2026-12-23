# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Ticket }, optional: false, nullable: false
    end
  end
end

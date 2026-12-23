# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketCreatedResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::TicketCreated }, optional: false, nullable: false
    end
  end
end

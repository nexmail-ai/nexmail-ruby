# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketList < Internal::Types::Model
      field :data, -> { Internal::Types::Array[Nexmail::Types::Ticket] }, optional: false, nullable: false

      field :total, -> { Float }, optional: false, nullable: false

      field :has_more, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "hasMore"
    end
  end
end

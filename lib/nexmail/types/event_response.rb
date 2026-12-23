# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EventResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::EventResult }, optional: false, nullable: false
    end
  end
end

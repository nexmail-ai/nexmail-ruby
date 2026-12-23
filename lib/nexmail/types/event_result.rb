# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EventResult < Internal::Types::Model
      field :accepted, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :event_id, -> { String }, optional: false, nullable: false, api_name: "eventId"
    end
  end
end

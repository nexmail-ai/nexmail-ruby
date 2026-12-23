# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class AcceptedSend < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :messages, -> { Internal::Types::Array[Nexmail::Types::AcceptedMessage] }, optional: false, nullable: false
    end
  end
end

# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class AcceptedSends < Internal::Types::Model
      field :sends, -> { Internal::Types::Array[Nexmail::Types::AcceptedSend] }, optional: false, nullable: false
    end
  end
end

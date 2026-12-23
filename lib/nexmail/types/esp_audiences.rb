# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspAudiences < Internal::Types::Model
      field :lists, -> { Internal::Types::Array[Nexmail::Types::EspAudience] }, optional: false, nullable: false

      field :segments, -> { Internal::Types::Array[Nexmail::Types::EspAudience] }, optional: false, nullable: false
    end
  end
end

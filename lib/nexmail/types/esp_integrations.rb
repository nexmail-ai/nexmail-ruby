# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspIntegrations < Internal::Types::Model
      field :connected, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :providers, -> { Internal::Types::Array[Nexmail::Types::EspProvider] }, optional: false, nullable: false
    end
  end
end

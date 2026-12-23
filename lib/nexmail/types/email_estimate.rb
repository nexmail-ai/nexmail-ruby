# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EmailEstimate < Internal::Types::Model
      field :reachable, -> { Float }, optional: false, nullable: false

      field :unreachable, -> { Internal::Types::Hash[String, Integer] }, optional: false, nullable: false
    end
  end
end

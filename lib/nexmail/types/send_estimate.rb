# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendEstimate < Internal::Types::Model
      field :people, -> { Float }, optional: false, nullable: false

      field :reachable, -> { Float }, optional: false, nullable: false

      field :channels, -> { Nexmail::Types::EstimateChannels }, optional: false, nullable: false
    end
  end
end

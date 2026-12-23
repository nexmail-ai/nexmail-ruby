# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspAddOmnichannelPathResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::AddOmnichannelPathResponse }, optional: false, nullable: false
    end
  end
end

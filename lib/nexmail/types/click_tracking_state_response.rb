# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ClickTrackingStateResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ClickTrackingState }, optional: false, nullable: false
    end
  end
end

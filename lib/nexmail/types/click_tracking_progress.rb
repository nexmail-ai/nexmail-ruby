# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ClickTrackingProgress < Internal::Types::Model
      field :dns, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :certificate, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :https, -> { Internal::Types::Boolean }, optional: false, nullable: false
    end
  end
end

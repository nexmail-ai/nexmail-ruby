# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspIntegrationsResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::EspIntegrations }, optional: false, nullable: false
    end
  end
end

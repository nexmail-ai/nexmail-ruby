# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookEndpointList < Internal::Types::Model
      field :data, -> { Internal::Types::Array[Nexmail::Types::WebhookEndpoint] }, optional: false, nullable: false

      field :total, -> { Float }, optional: false, nullable: false
    end
  end
end

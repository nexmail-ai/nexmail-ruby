# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookEndpointResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::WebhookEndpoint }, optional: false, nullable: false
    end
  end
end

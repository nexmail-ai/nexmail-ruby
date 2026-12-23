# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class WebhookEndpointWithSecretResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::WebhookEndpointWithSecret }, optional: false, nullable: false
    end
  end
end

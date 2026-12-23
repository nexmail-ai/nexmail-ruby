# frozen_string_literal: true

module Nexmail
  module Webhooks
    module Types
      class RotateSecretWebhooksRequest < Internal::Types::Model
        field :webhook_id, -> { String }, optional: false, nullable: false, api_name: "webhookId"
      end
    end
  end
end

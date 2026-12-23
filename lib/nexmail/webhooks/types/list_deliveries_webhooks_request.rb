# frozen_string_literal: true

module Nexmail
  module Webhooks
    module Types
      class ListDeliveriesWebhooksRequest < Internal::Types::Model
        field :webhook_id, -> { String }, optional: false, nullable: false, api_name: "webhookId"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end

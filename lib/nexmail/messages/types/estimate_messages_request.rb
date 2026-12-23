# frozen_string_literal: true

module Nexmail
  module Messages
    module Types
      class EstimateMessagesRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :body, -> { Nexmail::Types::SendMessage }, optional: false, nullable: false
      end
    end
  end
end

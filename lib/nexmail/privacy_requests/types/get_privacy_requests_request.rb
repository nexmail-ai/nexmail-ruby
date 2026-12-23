# frozen_string_literal: true

module Nexmail
  module PrivacyRequests
    module Types
      class GetPrivacyRequestsRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :request_id, -> { String }, optional: false, nullable: false, api_name: "requestId"
      end
    end
  end
end

# frozen_string_literal: true

module Nexmail
  module SendingDomains
    module Types
      class SetupClickTrackingDomain < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :subdomain, -> { String }, optional: true, nullable: false
      end
    end
  end
end

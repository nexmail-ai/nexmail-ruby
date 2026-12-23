# frozen_string_literal: true

module Nexmail
  module SendingDomains
    module Types
      class RecheckClickTrackingDomainSendingDomainsRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"
      end
    end
  end
end

# frozen_string_literal: true

module Nexmail
  module Profiles
    module Types
      class UnsubscribeProfilesRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

        field :body, -> { Nexmail::Types::ProfileConsentChange }, optional: false, nullable: false
      end
    end
  end
end

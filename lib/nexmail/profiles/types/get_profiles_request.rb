# frozen_string_literal: true

module Nexmail
  module Profiles
    module Types
      class GetProfilesRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"
      end
    end
  end
end

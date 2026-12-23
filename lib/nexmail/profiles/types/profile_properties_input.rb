# frozen_string_literal: true

module Nexmail
  module Profiles
    module Types
      class ProfilePropertiesInput < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

        field :properties, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false
      end
    end
  end
end

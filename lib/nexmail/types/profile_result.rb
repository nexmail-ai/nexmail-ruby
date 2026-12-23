# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileResult < Internal::Types::Model
      field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

      field :created, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :ignored_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "ignoredKeys"
    end
  end
end

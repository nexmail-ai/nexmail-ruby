# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SavedUser < Internal::Types::Model
      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

      field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

      field :ignored_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "ignoredKeys"
    end
  end
end

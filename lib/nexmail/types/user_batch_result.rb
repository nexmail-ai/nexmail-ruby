# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UserBatchResult < Internal::Types::Model
      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

      field :profile_id, -> { String }, optional: false, nullable: true, api_name: "profileId"

      field :ignored_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "ignoredKeys"

      field :error, -> { Nexmail::Types::UserProblem }, optional: false, nullable: true
    end
  end
end

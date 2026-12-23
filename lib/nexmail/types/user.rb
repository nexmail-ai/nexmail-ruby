# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class User < Internal::Types::Model
      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

      field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

      field :email, -> { String }, optional: false, nullable: true

      field :devices, -> { Internal::Types::Array[Nexmail::Types::UserDevice] }, optional: false, nullable: false
    end
  end
end

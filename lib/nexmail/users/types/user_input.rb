# frozen_string_literal: true

module Nexmail
  module Users
    module Types
      class UserInput < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"

        field :email, -> { String }, optional: true, nullable: false

        field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

        field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

        field :properties, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false
      end
    end
  end
end

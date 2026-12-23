# frozen_string_literal: true

module Nexmail
  module Profiles
    module Types
      class ProfileInput < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :email, -> { String }, optional: false, nullable: false

        field :external_id, -> { String }, optional: true, nullable: false, api_name: "externalId"

        field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

        field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

        field :properties, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false
      end
    end
  end
end

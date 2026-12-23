# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EventProfile < Internal::Types::Model
      field :email, -> { String }, optional: true, nullable: false

      field :user_id, -> { String }, optional: true, nullable: false, api_name: "userId"

      field :external_id, -> { String }, optional: true, nullable: false, api_name: "externalId"

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"
    end
  end
end

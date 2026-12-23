# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UserBatchItem < Internal::Types::Model
      field :email, -> { String }, optional: true, nullable: false

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

      field :properties, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"
    end
  end
end

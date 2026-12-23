# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ListMember < Internal::Types::Model
      field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

      field :email, -> { String }, optional: false, nullable: true

      field :first_name, -> { String }, optional: false, nullable: true, api_name: "firstName"

      field :last_name, -> { String }, optional: false, nullable: true, api_name: "lastName"

      field :status, -> { Nexmail::Types::MemberStatus }, optional: false, nullable: false

      field :subscribed_at, -> { String }, optional: false, nullable: true, api_name: "subscribedAt"

      field :unsubscribed_at, -> { String }, optional: false, nullable: true, api_name: "unsubscribedAt"

      field :joined_at, -> { String }, optional: false, nullable: false, api_name: "joinedAt"
    end
  end
end

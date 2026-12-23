# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileListMembership < Internal::Types::Model
      field :list_id, -> { String }, optional: false, nullable: false, api_name: "listId"

      field :name, -> { String }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::MemberStatus }, optional: false, nullable: false

      field :subscribed_at, -> { String }, optional: false, nullable: true, api_name: "subscribedAt"

      field :unsubscribed_at, -> { String }, optional: false, nullable: true, api_name: "unsubscribedAt"

      field :opt_in_requested_at, -> { String }, optional: false, nullable: true, api_name: "optInRequestedAt"
    end
  end
end

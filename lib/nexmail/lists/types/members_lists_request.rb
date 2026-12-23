# frozen_string_literal: true

module Nexmail
  module Lists
    module Types
      class MembersListsRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :list_id, -> { String }, optional: false, nullable: false, api_name: "listId"

        field :status, -> { Nexmail::Types::MemberStatus }, optional: true, nullable: false

        field :cursor, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end

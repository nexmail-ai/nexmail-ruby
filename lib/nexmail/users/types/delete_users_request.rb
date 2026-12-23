# frozen_string_literal: true

module Nexmail
  module Users
    module Types
      class DeleteUsersRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :user_id, -> { String }, optional: false, nullable: false, api_name: "userId"
      end
    end
  end
end

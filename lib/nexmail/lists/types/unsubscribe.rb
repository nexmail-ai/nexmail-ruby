# frozen_string_literal: true

module Nexmail
  module Lists
    module Types
      class Unsubscribe < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :list_id, -> { String }, optional: false, nullable: false, api_name: "listId"

        field :email, -> { String }, optional: false, nullable: false
      end
    end
  end
end

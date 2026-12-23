# frozen_string_literal: true

module Nexmail
  module Lists
    module Types
      class Subscribe < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :list_id, -> { String }, optional: false, nullable: false, api_name: "listId"

        field :email, -> { String }, optional: false, nullable: false

        field :external_id, -> { String }, optional: true, nullable: false, api_name: "externalId"

        field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

        field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

        field :consent, -> { Nexmail::Types::Consent }, optional: false, nullable: false
      end
    end
  end
end

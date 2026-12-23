# frozen_string_literal: true

module Nexmail
  module Lists
    module Types
      class BulkSubscribe < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :list_id, -> { String }, optional: false, nullable: false, api_name: "listId"

        field :profiles, -> { Internal::Types::Array[Nexmail::Types::BulkSubscribeProfile] }, optional: false, nullable: false

        field :consent, -> { Nexmail::Types::Consent }, optional: false, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Nexmail
  module Users
    module Types
      class UsersBatchInput < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :users, -> { Internal::Types::Array[Nexmail::Types::UserBatchItem] }, optional: false, nullable: false
      end
    end
  end
end

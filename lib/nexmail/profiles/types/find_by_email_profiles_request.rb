# frozen_string_literal: true

module Nexmail
  module Profiles
    module Types
      class FindByEmailProfilesRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :email, -> { String }, optional: false, nullable: false
      end
    end
  end
end

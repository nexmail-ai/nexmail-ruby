# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BulkSubscribeProfile < Internal::Types::Model
      field :email, -> { String }, optional: false, nullable: false

      field :external_id, -> { String }, optional: true, nullable: false, api_name: "externalId"

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

      field :properties, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :consent, -> { Nexmail::Types::Consent }, optional: true, nullable: false
    end
  end
end

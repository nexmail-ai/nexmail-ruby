# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BulkSubscribeResultItem < Internal::Types::Model
      field :index, -> { Float }, optional: false, nullable: false

      field :email, -> { String }, optional: false, nullable: false

      field :profile_id, -> { String }, optional: false, nullable: true, api_name: "profileId"

      field :status, -> { Nexmail::Types::BulkSubscribeStatus }, optional: false, nullable: false

      field :confirmation_sent, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "confirmationSent"

      field :suppressed, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :suppression_reason, -> { String }, optional: false, nullable: true, api_name: "suppressionReason"

      field :ignored_keys, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "ignoredKeys"

      field :error, -> { Nexmail::Types::BulkSubscribeError }, optional: false, nullable: true
    end
  end
end

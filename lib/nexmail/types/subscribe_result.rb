# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SubscribeResult < Internal::Types::Model
      field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

      field :status, -> { Nexmail::Types::SubscribeStatus }, optional: false, nullable: false

      field :confirmation_sent, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "confirmationSent"

      field :suppressed, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :suppression_reason, -> { String }, optional: false, nullable: true, api_name: "suppressionReason"
    end
  end
end

# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandSender < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: true

      field :from_name, -> { String }, optional: false, nullable: false, api_name: "fromName"

      field :from_email, -> { String }, optional: false, nullable: false, api_name: "fromEmail"

      field :reply_to, -> { String }, optional: false, nullable: true, api_name: "replyTo"

      field :is_default, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isDefault"

      field :last_used_at, -> { String }, optional: false, nullable: true, api_name: "lastUsedAt"
    end
  end
end

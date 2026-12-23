# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OnsiteMessage < Internal::Types::Model
      field :type, -> { Nexmail::Types::OnsiteMessageType }, optional: false, nullable: false

      field :anonymous_id, -> { String }, optional: false, nullable: false, api_name: "anonymousId"

      field :message_id, -> { String }, optional: false, nullable: false, api_name: "messageId"

      field :event, -> { String }, optional: true, nullable: false

      field :properties, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :traits, -> { Nexmail::Types::OnsiteTraits }, optional: true, nullable: false

      field :token, -> { String }, optional: true, nullable: false

      field :via, -> { Nexmail::Types::OnsiteMessageVia }, optional: true, nullable: false

      field :time, -> { String }, optional: true, nullable: false

      field :value, -> { Float }, optional: true, nullable: false

      field :backfill, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end

# frozen_string_literal: true

module Nexmail
  module Events
    module Types
      class Event < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :metric, -> { String }, optional: false, nullable: false

        field :profile, -> { Nexmail::Types::EventProfile }, optional: false, nullable: false

        field :properties, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

        field :value, -> { Float }, optional: true, nullable: false

        field :time, -> { String }, optional: true, nullable: false

        field :unique_id, -> { String }, optional: true, nullable: false, api_name: "uniqueId"
      end
    end
  end
end

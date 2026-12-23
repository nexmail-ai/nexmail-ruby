# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspProvider < Internal::Types::Model
      field :provider, -> { String }, optional: false, nullable: false

      field :display_name, -> { String }, optional: false, nullable: false, api_name: "displayName"

      field :capabilities, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false
    end
  end
end

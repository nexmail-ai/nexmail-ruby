# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UserDevice < Internal::Types::Model
      field :platform, -> { Nexmail::Types::UserDevicePlatform }, optional: false, nullable: false

      field :device_model, -> { String }, optional: false, nullable: true, api_name: "deviceModel"

      field :os_version, -> { String }, optional: false, nullable: true, api_name: "osVersion"

      field :app_version, -> { String }, optional: false, nullable: true, api_name: "appVersion"

      field :permission, -> { Nexmail::Types::UserDevicePermission }, optional: false, nullable: false

      field :reachable, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :last_seen_at, -> { String }, optional: false, nullable: false, api_name: "lastSeenAt"
    end
  end
end
